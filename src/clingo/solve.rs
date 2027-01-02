// License Apache 2.0: (c) 2025-2026 Yoan Sallami (Synalinks Team)

//! Clingo, on its C interface.

use std::ffi::{c_char, c_void, CStr, CString};
use std::ptr;
use std::time::Instant;

use clingox_sys::*;

use super::render::PREFIX;
use super::{Fact, Limits};

/// The models of a program written by [`super::render`], in the order they
/// are found: with a `shouldbe` rule each is better than the one before.
pub fn solve(program: &str, limits: &Limits) -> Result<Vec<Vec<Fact>>, String> {
    let program = CString::new(program).map_err(|_| "Clingo cannot read a text holding a NUL character: remove it")?;
    // One more than the limit, to tell reaching it from passing it.
    let asked = limits.models.map_or(0, |n| n.saturating_add(1));
    let clock = Box::new(Clock { started: Instant::now(), seconds: limits.seconds });
    let mut s = Solver { control: ptr::null_mut(), handle: ptr::null_mut(), said: Box::default() };
    let models = CString::new(format!("--models={asked}")).expect("no NUL");
    // A predicate without a row is no mistake, and Clingo stops counting its
    // messages at some number of them.
    let (options, base) = ([models.as_ptr(), c"-Wno-atom-undefined".as_ptr()], CString::from(c"base"));
    // SAFETY: every pointer outlives the call it is given to, Clingo copies
    // what it keeps, and `s` closes what was opened, also on an early return.
    unsafe {
        let said: *mut Said = &mut *s.said;
        let created = clingo_control_new(options.as_ptr(), options.len(), Some(note), said.cast(), 20, &mut s.control);
        s.checked(created)?;
        s.checked(clingo_control_add(s.control, base.as_ptr(), ptr::null(), 0, program.as_ptr()))?;
        let part = clingo_part_t { name: base.as_ptr(), params: ptr::null(), size: 0 };
        let watched = clingo_ground_program_observer { rule: Some(in_time), weight_rule: Some(weight_in_time), ..std::mem::zeroed() };
        let watching = (&*clock as *const Clock).cast_mut().cast();
        s.checked(clingo_control_register_observer(s.control, &watched, false, watching))?;
        let grounded = clingo_control_ground(s.control, &part, 1, None, ptr::null_mut());
        if !grounded && clock.left() == Some(0.0) {
            return Err(format!(
                "Clingo did not finish within {} seconds, listing the rows the rules may give: bound a recursion that \
                 has no end ('n < 100'), give it fewer facts, or raise time_limit",
                limits.seconds.unwrap_or_default(),
            ));
        }
        s.checked(grounded)?;
        if let Some(undefined) = s.said.undefined.first() {
            return Err(format!(
                "Clingo could not compute a value, and would leave its rows out: {undefined}; it computes with whole \
                 numbers, and divides by none that is 0: leave those rows out in a rule outside"
            ));
        }
        let mode = clingo_solve_mode_async | clingo_solve_mode_yield;
        let solving = clingo_control_solve(s.control, mode, ptr::null(), 0, None, ptr::null_mut(), &mut s.handle);
        s.checked(solving)?;
        let mut found = Vec::new();
        loop {
            // A negative wait has no end.
            let left = clock.left().unwrap_or(-1.0);
            let mut ready = false;
            clingo_solve_handle_wait(s.handle, left, &mut ready);
            if !ready {
                return Err(format!(
                    "Clingo did not finish within {} seconds ({} models found): add 'cantbe' rules that exclude more, \
                     give it fewer facts, or raise time_limit",
                    limits.seconds.unwrap_or_default(),
                    found.len()
                ));
            }
            let mut model = ptr::null();
            s.checked(clingo_solve_handle_model(s.handle, &mut model))?;
            if model.is_null() {
                let mut result = 0;
                s.checked(clingo_solve_handle_get(s.handle, &mut result))?;
                return Ok(found);
            }
            if limits.models.is_some_and(|n| found.len() >= n as usize) {
                return Err(format!(
                    "Clingo found more than {} models: add 'cantbe' rules that exclude more, or raise models_limit",
                    found.len()
                ));
            }
            found.push(s.facts(model)?);
            s.checked(clingo_solve_handle_resume(s.handle))?;
        }
    }
}

struct Solver {
    control: *mut clingo_control_t,
    handle: *mut clingo_solve_handle_t,
    /// What Clingo said is wrong with the program.
    said: Box<Said>,
}

#[derive(Default)]
struct Said {
    errors: Vec<String>,
    /// The values it could not compute: it goes on without them.
    undefined: Vec<String>,
}

/// The time a search takes, from its start.
struct Clock {
    started: Instant,
    seconds: Option<f64>,
}

impl Clock {
    /// The seconds left, if there is a limit.
    fn left(&self) -> Option<f64> {
        self.seconds.map(|t| (t - self.started.elapsed().as_secs_f64()).max(0.0))
    }
}

/// Called with each rule Clingo writes out before it searches: false stops it.
// shortcut: a join that gives no row is not stopped before its end; run Clingo
// in a process of its own, and stop that, if such a join takes long.
unsafe extern "C" fn in_time(
    _: bool, _: *const clingo_atom_t, _: usize, _: *const clingo_literal_t, _: usize, clock: *mut c_void,
) -> bool {
    // SAFETY: the clock of the search calling, which only reads it.
    unsafe { &*clock.cast::<Clock>() }.left() != Some(0.0)
}

/// As [`in_time`], for the rules of a total.
unsafe extern "C" fn weight_in_time(
    _: bool, _: *const clingo_atom_t, _: usize, _: clingo_weight_t, _: *const clingo_weighted_literal_t, _: usize,
    clock: *mut c_void,
) -> bool {
    // SAFETY: as above.
    unsafe { &*clock.cast::<Clock>() }.left() != Some(0.0)
}

unsafe extern "C" fn note(code: clingo_warning_t, message: *const c_char, data: *mut c_void) {
    // SAFETY: `data` is the `said` of the solver calling, which nothing else uses meanwhile.
    let said = unsafe { &mut *data.cast::<Said>() };
    let of_code = if code == clingo_warning_runtime_error as clingo_warning_t {
        &mut said.errors
    } else if code == clingo_warning_operation_undefined as clingo_warning_t {
        &mut said.undefined
    } else {
        return;
    };
    // SAFETY: a C string.
    of_code.push(unsafe { text(message) }.split_whitespace().collect::<Vec<_>>().join(" "));
}

/// # Safety
/// `s` is null or a C string.
unsafe fn text(s: *const c_char) -> String {
    if s.is_null() { String::new() } else { unsafe { CStr::from_ptr(s) }.to_string_lossy().into_owned() }
}

impl Solver {
    fn checked(&self, done: bool) -> Result<(), String> {
        if done {
            return Ok(());
        }
        // SAFETY: null or a C string, valid until the next call.
        let error = unsafe { text(clingo_error_message()) };
        Err(format!("Clingo refused the rules: {}", [self.said.errors.as_slice(), &[error]].concat().join("; ")))
    }

    /// # Safety
    /// `model` is the handle's current one.
    unsafe fn facts(&self, model: *const clingo_model_t) -> Result<Vec<Fact>, String> {
        unsafe {
            let atoms = clingo_show_type_atoms;
            let mut size = 0;
            self.checked(clingo_model_symbols_size(model, atoms, &mut size))?;
            let mut symbols = vec![0; size];
            self.checked(clingo_model_symbols(model, atoms, symbols.as_mut_ptr(), size))?;
            symbols.into_iter().map(|s| self.fact(s)).collect()
        }
    }

    /// # Safety
    /// `symbol` is of a model of this solver.
    unsafe fn fact(&self, symbol: clingo_symbol_t) -> Result<Fact, String> {
        unsafe {
            let (mut name, mut args, mut size) = (ptr::null(), ptr::null(), 0);
            self.checked(clingo_symbol_name(symbol, &mut name))?;
            self.checked(clingo_symbol_arguments(symbol, &mut args, &mut size))?;
            let args = (0..size).map(|i| self.value(*args.add(i))).collect::<Result<_, _>>()?;
            let name = text(name);
            Ok(Fact { predicate: name.strip_prefix(PREFIX).unwrap_or(&name).to_string(), args })
        }
    }

    /// # Safety
    /// As [`Self::fact`].
    unsafe fn value(&self, symbol: clingo_symbol_t) -> Result<String, String> {
        unsafe {
            if clingo_symbol_type(symbol) == clingo_symbol_type_string as clingo_symbol_type_t {
                let mut s = ptr::null();
                self.checked(clingo_symbol_string(symbol, &mut s))?;
                return Ok(text(s));
            }
            let mut n = 0;
            self.checked(clingo_symbol_number(symbol, &mut n))?;
            Ok(n.to_string())
        }
    }
}

impl Drop for Solver {
    fn drop(&mut self) {
        // SAFETY: each is null or open, and closed once, the handle first.
        unsafe {
            if !self.handle.is_null() {
                clingo_solve_handle_cancel(self.handle);
                clingo_solve_handle_close(self.handle);
            }
            if !self.control.is_null() {
                clingo_control_free(self.control);
            }
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    const PICK: &str = "p_I(1..3). { p_P(X) } :- p_I(X).";

    #[test]
    fn test_every_model_and_text_values() {
        assert_eq!(solve(PICK, &Limits::default()).unwrap().len(), 8);
        let fact = Fact { predicate: "A".into(), args: vec!["x\"\\\n".into(), "-2".into()] };
        assert_eq!(solve("p_A(\"x\\\"\\\\\\n\",-2).", &Limits::default()).unwrap(), [[fact]]);
        assert!(solve("p_A. :- p_A.", &Limits::default()).unwrap().is_empty());
    }

    #[test]
    fn test_the_last_model_is_the_best() {
        let program = format!("{PICK} p_S(S) :- S = #sum {{ X : p_P(X) }}. #maximize {{ S : p_S(S) }}.");
        let last = solve(&program, &Limits::default()).unwrap().pop().unwrap();
        assert!(last.contains(&Fact { predicate: "S".into(), args: vec!["6".into()] }));
    }

    #[test]
    fn test_limits() {
        let models = |n| solve(PICK, &Limits { models: Some(n), seconds: None });
        assert_eq!(models(8).unwrap().len(), 8);
        assert!(models(7).unwrap_err().contains("more than 7 models"));
        let pigeons = "p(1..12). h(1..11). 1 { i(P,H) : h(H) } 1 :- p(P). :- i(P,H), i(Q,H), P < Q.";
        assert!(solve(pigeons, &Limits { seconds: Some(0.2), ..Limits::default() }).unwrap_err().contains("within 0.2 seconds"));
    }

    #[test]
    fn test_the_time_limit_covers_what_comes_before_the_search() {
        let limits = Limits { seconds: Some(0.2), ..Limits::default() };
        for endless in ["p_N(0). p_N(N+1) :- p_N(N).", "{ p_N(0) }. p_N(N+1) :- p_N(N)."] {
            let started = Instant::now();
            assert!(solve(endless, &limits).unwrap_err().contains("within 0.2 seconds, listing the rows"));
            assert!(started.elapsed().as_secs_f64() < 5.0);
        }
    }

    #[test]
    fn test_a_value_that_cannot_be_computed_is_an_error() {
        // The predicates without a rule come first: they do not use up the messages.
        let missing: String = (0..30).map(|i| format!("p_M{i} :- p_N{i}. ")).collect();
        for source in ["p_Q(0). p_A(X) :- p_Q(Y), X = 1 / Y.", "p_Q(\"a\"). p_A :- p_Q(X), X * 2 > 3.", "p_Q(\"a\"). p_A(S) :- S = #sum { X : p_Q(X) }."] {
            assert!(solve(&format!("{missing}{source}"), &Limits::default()).unwrap_err().contains("could not compute a value"), "{source}");
        }
    }

    #[test]
    fn test_a_refused_program_says_why() {
        assert!(solve("p_A(X).", &Limits::default()).unwrap_err().contains("unsafe"));
    }
}
