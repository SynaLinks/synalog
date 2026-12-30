// License Apache 2.0: (c) 2025-2026 Yoan Sallami (Synalinks Team)

//! Translation of an assertion statement into the rules that look for its
//! counterexamples.
//!
//! A statement `∀ x̄, F` holds on a database when no assignment of `x̄`
//! falsifies `F`. The translation builds the predicate of those assignments:
//! it negates `F`, pushes the negation down to the atoms, and writes each
//! alternative of the result as one rule. The assertion holds when that predicate
//! is empty, and each of its rows is a counterexample.
//!
//! ```text
//! ∀ x y z, Ancestor x y → Ancestor y z → Ancestor x z
//!
//! Assert_Ancestor_transitive(x: x, y: y, z: z) distinct :-
//!   Ancestor(x: x, y: y), Ancestor(x: y, y: z), ~Ancestor(x: x, y: z);
//! ```
//!
//! ## Reading a statement against named columns
//!
//! Statements are positional, Synalog predicates are not: the arguments of
//! `Ancestor x y` are the columns of `Ancestor` in the order its first rule
//! declares them. A predicate applied to all its columns is a relation; applied
//! to all but the last, it is a function returning that last column
//! (`Posterior h e` is the `p` of `Posterior(h:, e:, p:)`).
//!
//! ## What cannot be translated
//!
//! Counterexamples are searched in the database, so every variable must be
//! bound by a predicate: `∀ x, x > 0` ranges over nothing and is refused.
//! An equation between functions is checked where both sides are defined.

use std::collections::{HashMap, HashSet};

use super::parse::{BinOp, Expr, Func};

/// Columns of every predicate a statement may refer to, in declaration order.
pub type Schema = HashMap<String, Vec<String>>;

/// Equality between computed numbers is checked up to this distance.
const TOLERANCE: &str = "0.000000001";

/// More alternatives than this and the statement is refused.
const MAX_ALTERNATIVES: usize = 64;

/// The rules that find the counterexamples of a statement.
#[derive(Debug, Clone, PartialEq)]
pub struct Translation {
    /// The predicate holding the counterexamples.
    pub predicate: String,
    /// Its columns: the universally quantified variables of the statement.
    pub columns: Vec<String>,
    /// Synalog source of `predicate` and its helpers.
    pub rules: String,
}

/// Why a statement has no translation.
#[derive(Debug, Clone, PartialEq)]
pub enum TranslateError {
    /// It refers to predicates that are not defined (yet).
    Missing(Vec<String>),
    /// It contradicts the program: wrong number of arguments, a formula used
    /// as a value, ...
    Invalid(String),
    /// It is well-formed but outside what can be checked on a database.
    Unsupported(String),
}

type Result<T> = std::result::Result<T, TranslateError>;

fn invalid<T>(message: impl Into<String>) -> Result<T> {
    Err(TranslateError::Invalid(message.into()))
}

fn unsupported<T>(message: impl Into<String>) -> Result<T> {
    Err(TranslateError::Unsupported(message.into()))
}

/// A formula with negations pushed down to the literals.
#[derive(Debug, Clone)]
enum Nnf {
    And(Vec<Nnf>),
    Or(Vec<Nnf>),
    Lit(Lit),
}

#[derive(Debug, Clone)]
enum Lit {
    Atom { pred: String, args: Vec<Expr>, positive: bool },
    Cmp { op: BinOp, left: Expr, right: Expr },
    /// Nothing satisfies `inner`. `params` are its variables bound outside.
    NotExists { inner: Box<Nnf>, params: Vec<String> },
}

/// Translate `statement` into the rules of its counterexamples. `prefix` names
/// the counterexample predicate and prefixes its helpers.
pub fn translate(statement: &Expr, schema: &Schema, prefix: &str) -> Result<Translation> {
    // Checked first: no rule added later can make this statement checkable.
    if let Some((quantifier, var)) = unused_quantified(statement) {
        return Err(TranslateError::Invalid(format!(
            "variable '{var}' is quantified by '{quantifier}' but never used in the statement, \
             so it has no values to check; remove it from '{quantifier}', or use it where it was \
             meant to appear (often a second predicate application that repeats the first one's \
             variables instead)"
        )));
    }
    let missing: Vec<String> = predicates(statement).into_iter().filter(|p| !schema.contains_key(p)).collect();
    if !missing.is_empty() {
        return Err(TranslateError::Missing(missing));
    }

    let mut resolver = Resolver::default();
    // The leading universal quantifiers name the counterexample's columns.
    let mut body = statement;
    let mut columns = Vec::new();
    while let Expr::Forall(vars, inner) = body {
        for var in vars {
            let name = variable_name(var);
            resolver.scope.push((var.clone(), name.clone()));
            columns.push(name);
        }
        body = inner;
    }
    let body = resolver.resolve(body)?;
    // Unbound lowercase names are universally quantified too.
    columns.extend(resolver.implicit);

    // A universal variable that no premise names has nothing to take its values
    // from: the counterexamples hold the conclusion negated, and no rule added
    // later changes that. Often meant as "some value" (∃ after →). Said in place
    // of the bare "not bound" below, never over a more precise error (a wrong
    // number of arguments) found while emitting.
    let mut premises = Vec::new();
    let mut conclusion = &body;
    while let Expr::Binary(BinOp::Implies, premise, rest) = conclusion {
        premises.push(premise.as_ref());
        conclusion = rest;
    }
    let named: Vec<String> = premises.iter().flat_map(|p| free_vars(p)).collect();
    let only_after: Vec<&str> = if premises.is_empty() {
        Vec::new()
    } else {
        columns.iter().filter(|c| !named.contains(c)).map(String::as_str).collect()
    };
    let conclusion_only = (!only_after.is_empty()).then(|| {
        TranslateError::Invalid(format!(
            "'{}' appear{} only after '→', where nothing gives {} values to check: a name \
             not bound before '→' means 'for every value'. To say 'some value', write \
             '∃ {},' right after '→' (e.g. '… → ∃ {}, …')",
            only_after.join("', '"),
            if only_after.len() == 1 { "s" } else { "" },
            if only_after.len() == 1 { "it" } else { "them" },
            only_after.join(" "),
            only_after.join(" "),
        ))
    });

    let violation = nnf(&body, true);
    let mut emitter = Emitter {
        schema,
        prefix,
        helpers: 0,
        fresh: 0,
        rules: Vec::new(),
    };
    let head: Vec<String> = if columns.is_empty() {
        vec!["violated: 1".to_string()]
    } else {
        columns.iter().map(|c| format!("{}: {}", c, c)).collect()
    };
    let mut rules = Vec::new();
    for conjunct in dnf(&violation)? {
        let body = match emitter.conjunct(&conjunct, &columns) {
            Err(TranslateError::Unsupported(_)) if conclusion_only.is_some() => {
                return Err(conclusion_only.unwrap());
            }
            body => body?,
        };
        if body.is_empty() {
            return unsupported("the statement is false whatever the data: state something rows can satisfy");
        }
        rules.push(format!("{}({}) distinct :- {};", prefix, head.join(", "), body.join(", ")));
    }
    if rules.is_empty() {
        return unsupported("the statement is true whatever the data, so it checks nothing: state something rows can break");
    }
    emitter.rules.extend(rules);

    Ok(Translation {
        predicate: prefix.to_string(),
        columns: if columns.is_empty() { vec!["violated".to_string()] } else { columns },
        rules: emitter.rules.join("\n"),
    })
}

/// True if `name` is written like a predicate (initial uppercase letter).
fn is_predicate_name(name: &str) -> bool {
    name.chars().next().is_some_and(|c| c.is_uppercase())
}

/// A statement variable as a Synalog variable: lowercase initial, ASCII.
fn variable_name(var: &str) -> String {
    let mut name = String::new();
    for c in var.chars() {
        match c {
            '\'' => name.push_str("_p"),
            c if c.is_ascii_alphanumeric() || c == '_' => name.push(c),
            c => name.push_str(&format!("_u{:x}", c as u32)),
        }
    }
    // Synalog variables start lowercase, and `x_` is reserved to the compiler.
    if !name.chars().next().is_some_and(|c| c.is_ascii_lowercase()) || name.starts_with("x_") {
        name.insert_str(0, "v_");
    }
    name
}

/// A variable bound inside the statement, renamed so that it shadows nothing:
/// `x` becomes `q1__x`. The number comes first, so the name never starts with
/// the reserved `x_`.
fn bound_name(var: &str, n: usize) -> String {
    format!("q{}__{}", n, variable_name(var))
}

/// A variable as the statement wrote it, for messages.
fn display(var: &str) -> &str {
    var.rsplit("__").next().unwrap_or(var)
}

/// The predicates `statement` names, in order of appearance. Names bound by
/// a quantifier are variables whatever their case.
pub fn predicates(statement: &Expr) -> Vec<String> {
    fn walk(expr: &Expr, bound: &mut Vec<String>, found: &mut Vec<String>) {
        match expr {
            Expr::Forall(vars, body) | Expr::Exists(vars, body) | Expr::Sum(vars, body) => {
                bound.extend(vars.iter().cloned());
                walk(body, bound, found);
                bound.truncate(bound.len() - vars.len());
            }
            Expr::Not(inner) | Expr::Neg(inner) => walk(inner, bound, found),
            Expr::Binary(_, left, right) => {
                walk(left, bound, found);
                walk(right, bound, found);
            }
            Expr::Where(left, right) => {
                walk(left, bound, found);
                walk(right, bound, found);
            }
            Expr::Ite(c, a, b) => {
                walk(c, bound, found);
                walk(a, bound, found);
                walk(b, bound, found);
            }
            Expr::App(name, args) => {
                // `Real.exp x` is a function, not a predicate.
                let function = !args.is_empty() && Func::named(name).is_some();
                if is_predicate_name(name) && !function && !bound.contains(name) && !found.contains(name) {
                    found.push(name.clone());
                }
                for arg in args {
                    walk(arg, bound, found);
                }
            }
            Expr::Call(_, args) => args.iter().for_each(|a| walk(a, bound, found)),
            Expr::Var(_) | Expr::Num(_) | Expr::Str(_) | Expr::Bool(_) => {}
        }
    }
    let mut found = Vec::new();
    walk(statement, &mut Vec::new(), &mut found);
    found
}

/// Turns bare names into variables and gives every bound variable a name of
/// its own, so that later passes never have to track scopes.
#[derive(Default)]
struct Resolver {
    /// Statement name -> Synalog variable, innermost last.
    scope: Vec<(String, String)>,
    /// Unbound lowercase names, in order of appearance.
    implicit: Vec<String>,
    renamed: usize,
}

impl Resolver {
    fn resolve(&mut self, expr: &Expr) -> Result<Expr> {
        Ok(match expr {
            Expr::Forall(vars, body) => {
                let (vars, body) = self.bind(vars, body)?;
                Expr::Forall(vars, Box::new(body))
            }
            Expr::Exists(vars, body) => {
                let (vars, body) = self.bind(vars, body)?;
                Expr::Exists(vars, Box::new(body))
            }
            Expr::Sum(vars, body) => {
                let (vars, body) = self.bind(vars, body)?;
                Expr::Sum(vars, Box::new(body))
            }
            Expr::Not(inner) => Expr::Not(Box::new(self.resolve(inner)?)),
            Expr::Neg(inner) => Expr::Neg(Box::new(self.resolve(inner)?)),
            Expr::Binary(op, left, right) => {
                Expr::Binary(*op, Box::new(self.resolve(left)?), Box::new(self.resolve(right)?))
            }
            Expr::Where(condition, value) => {
                Expr::Where(Box::new(self.resolve(condition)?), Box::new(self.resolve(value)?))
            }
            Expr::Ite(c, a, b) => Expr::Ite(
                Box::new(self.resolve(c)?),
                Box::new(self.resolve(a)?),
                Box::new(self.resolve(b)?),
            ),
            Expr::Call(func, args) => {
                Expr::Call(*func, args.iter().map(|a| self.resolve(a)).collect::<Result<_>>()?)
            }
            Expr::App(name, args) => {
                let bound = self.scope.iter().rev().find(|(n, _)| n == name).map(|(_, v)| v.clone());
                if let Some(var) = bound {
                    if !args.is_empty() {
                        return invalid(format!(
                            "'{}' is a variable and cannot be applied: apply a predicate to it ('P {}')",
                            name, name
                        ));
                    }
                    return Ok(Expr::Var(var));
                }
                if !args.is_empty() {
                    if let Some((func, arity)) = Func::named(name) {
                        if args.len() != arity {
                            return invalid(format!(
                                "'{}' takes {} argument{}, not {}: write '{} {}'",
                                name,
                                arity,
                                if arity == 1 { "" } else { "s" },
                                args.len(),
                                name,
                                if arity == 1 { "a" } else { "a b" },
                            ));
                        }
                        let args = args.iter().map(|a| self.resolve(a)).collect::<Result<_>>()?;
                        return Ok(Expr::Call(func, args));
                    }
                }
                if !is_predicate_name(name) {
                    if !args.is_empty() {
                        return invalid(format!(
                            "'{}' is not a predicate: a raw table has no declared columns, \
                             wrap it in a predicate to state an assertion about it",
                            name
                        ));
                    }
                    let var = variable_name(name);
                    if !self.implicit.contains(&var) {
                        self.implicit.push(var.clone());
                    }
                    return Ok(Expr::Var(var));
                }
                let args = args.iter().map(|a| self.resolve(a)).collect::<Result<_>>()?;
                Expr::App(name.clone(), args)
            }
            Expr::Var(_) | Expr::Num(_) | Expr::Str(_) | Expr::Bool(_) => expr.clone(),
        })
    }

    fn bind(&mut self, vars: &[String], body: &Expr) -> Result<(Vec<String>, Expr)> {
        let mut names = Vec::new();
        for var in vars {
            self.renamed += 1;
            let name = bound_name(var, self.renamed);
            self.scope.push((var.clone(), name.clone()));
            names.push(name);
        }
        let body = self.resolve(body);
        self.scope.truncate(self.scope.len() - vars.len());
        Ok((names, body?))
    }
}

/// Variables occurring free in a resolved expression, in order of appearance.
fn free_vars(expr: &Expr) -> Vec<String> {
    fn walk(expr: &Expr, bound: &mut Vec<String>, out: &mut Vec<String>) {
        match expr {
            Expr::Forall(vars, body) | Expr::Exists(vars, body) | Expr::Sum(vars, body) => {
                bound.extend(vars.iter().cloned());
                walk(body, bound, out);
                bound.truncate(bound.len() - vars.len());
            }
            Expr::Not(inner) | Expr::Neg(inner) => walk(inner, bound, out),
            Expr::Binary(_, left, right) => {
                walk(left, bound, out);
                walk(right, bound, out);
            }
            Expr::Where(left, right) => {
                walk(left, bound, out);
                walk(right, bound, out);
            }
            Expr::Ite(c, a, b) => {
                walk(c, bound, out);
                walk(a, bound, out);
                walk(b, bound, out);
            }
            Expr::App(_, args) | Expr::Call(_, args) => args.iter().for_each(|a| walk(a, bound, out)),
            Expr::Var(name) => {
                if !bound.contains(name) && !out.contains(name) {
                    out.push(name.clone());
                }
            }
            Expr::Num(_) | Expr::Str(_) | Expr::Bool(_) => {}
        }
    }
    let mut out = Vec::new();
    walk(expr, &mut Vec::new(), &mut out);
    out
}

/// The first variable a `∀`, `∃` or `∑` introduces that its body never names,
/// with that quantifier. The parser leaves variables as names (`App`).
fn unused_quantified(expr: &Expr) -> Option<(&'static str, &str)> {
    fn names(expr: &Expr, var: &str) -> bool {
        match expr {
            Expr::Forall(vars, body) | Expr::Exists(vars, body) | Expr::Sum(vars, body) => {
                !vars.iter().any(|v| v == var) && names(body, var)
            }
            Expr::Not(inner) | Expr::Neg(inner) => names(inner, var),
            Expr::Binary(_, left, right) | Expr::Where(left, right) => names(left, var) || names(right, var),
            Expr::Ite(c, a, b) => names(c, var) || names(a, var) || names(b, var),
            // Applied (`e x`) still names it: that misuse has its own, clearer error.
            Expr::App(name, args) => name == var || args.iter().any(|a| names(a, var)),
            Expr::Call(_, args) => args.iter().any(|a| names(a, var)),
            Expr::Var(name) => name == var,
            Expr::Num(_) | Expr::Str(_) | Expr::Bool(_) => false,
        }
    }
    match expr {
        Expr::Forall(vars, body) | Expr::Exists(vars, body) | Expr::Sum(vars, body) => {
            let quantifier = match expr {
                Expr::Forall(..) => "∀",
                Expr::Exists(..) => "∃",
                _ => "∑",
            };
            vars.iter()
                .find(|v| !names(body, v))
                .map(|v| (quantifier, v.as_str()))
                .or_else(|| unused_quantified(body))
        }
        Expr::Not(inner) | Expr::Neg(inner) => unused_quantified(inner),
        Expr::Binary(_, left, right) | Expr::Where(left, right) => {
            unused_quantified(left).or_else(|| unused_quantified(right))
        }
        Expr::Ite(c, a, b) => unused_quantified(c).or_else(|| unused_quantified(a)).or_else(|| unused_quantified(b)),
        Expr::App(_, args) | Expr::Call(_, args) => args.iter().find_map(unused_quantified),
        Expr::Var(_) | Expr::Num(_) | Expr::Str(_) | Expr::Bool(_) => None,
    }
}

/// Negation normal form of `expr`, or of its negation when `negate`.
fn nnf(expr: &Expr, negate: bool) -> Nnf {
    match expr {
        Expr::Not(inner) => nnf(inner, !negate),
        Expr::Binary(BinOp::And, left, right) => {
            let parts = vec![nnf(left, negate), nnf(right, negate)];
            if negate { Nnf::Or(parts) } else { Nnf::And(parts) }
        }
        Expr::Binary(BinOp::Or, left, right) => {
            let parts = vec![nnf(left, negate), nnf(right, negate)];
            if negate { Nnf::And(parts) } else { Nnf::Or(parts) }
        }
        Expr::Binary(BinOp::Implies, left, right) => {
            let parts = vec![nnf(left, !negate), nnf(right, negate)];
            if negate { Nnf::And(parts) } else { Nnf::Or(parts) }
        }
        Expr::Binary(BinOp::Iff, left, right) => {
            let forward = Expr::Binary(BinOp::Implies, left.clone(), right.clone());
            let backward = Expr::Binary(BinOp::Implies, right.clone(), left.clone());
            nnf(&Expr::Binary(BinOp::And, Box::new(forward), Box::new(backward)), negate)
        }
        // A proposition `if c then p else q` is `(c → p) ∧ (¬c → q)`.
        Expr::Ite(c, then, otherwise) => {
            let when = Expr::Binary(BinOp::Implies, c.clone(), then.clone());
            let unless = Expr::Binary(BinOp::Implies, Box::new(Expr::Not(c.clone())), otherwise.clone());
            nnf(&Expr::Binary(BinOp::And, Box::new(when), Box::new(unless)), negate)
        }
        // A `Bool` stands for a proposition as Lean coerces it: `b = true`.
        Expr::Bool(_) | Expr::Var(_) => Nnf::Lit(Lit::Cmp {
            op: if negate { BinOp::Ne } else { BinOp::Eq },
            left: expr.clone(),
            right: Expr::Bool(true),
        }),
        Expr::Binary(op, left, right) if op.is_comparison() => {
            let op = if negate { negated(*op) } else { *op };
            Nnf::Lit(Lit::Cmp { op, left: (**left).clone(), right: (**right).clone() })
        }
        // `∃ x̄, F` true: its variables are just more variables of the rule.
        // `∃ x̄, F` false: nothing satisfies `F`.
        Expr::Exists(_, body) if !negate => nnf(body, false),
        Expr::Exists(_, body) => Nnf::Lit(Lit::NotExists {
            inner: Box::new(nnf(body, false)),
            params: free_vars(expr),
        }),
        // `∀ x̄, F` false: some `x̄` falsifies `F`. True: none does.
        Expr::Forall(_, body) if negate => nnf(body, true),
        Expr::Forall(_, body) => Nnf::Lit(Lit::NotExists {
            inner: Box::new(nnf(body, true)),
            params: free_vars(expr),
        }),
        Expr::App(pred, args) => Nnf::Lit(Lit::Atom {
            pred: pred.clone(),
            args: args.clone(),
            positive: !negate,
        }),
        // Not a formula: reported when the literal is written out.
        other => Nnf::Lit(Lit::Cmp { op: BinOp::Add, left: other.clone(), right: other.clone() }),
    }
}

fn negated(op: BinOp) -> BinOp {
    match op {
        BinOp::Eq => BinOp::Ne,
        BinOp::Ne => BinOp::Eq,
        BinOp::Lt => BinOp::Ge,
        BinOp::Ge => BinOp::Lt,
        BinOp::Gt => BinOp::Le,
        BinOp::Le => BinOp::Gt,
        other => other,
    }
}

/// The alternatives of a formula, each a conjunction of literals.
fn dnf(formula: &Nnf) -> Result<Vec<Vec<Lit>>> {
    let alternatives = match formula {
        Nnf::Lit(lit) => vec![vec![lit.clone()]],
        Nnf::Or(parts) => {
            let mut all = Vec::new();
            for part in parts {
                all.extend(dnf(part)?);
            }
            all
        }
        Nnf::And(parts) => {
            let mut all: Vec<Vec<Lit>> = vec![Vec::new()];
            for part in parts {
                let mut next = Vec::new();
                for prefix in &all {
                    for alternative in dnf(part)? {
                        let mut joined = prefix.clone();
                        joined.extend(alternative);
                        next.push(joined);
                    }
                }
                if next.len() > MAX_ALTERNATIVES {
                    return unsupported("the statement has too many alternatives: split it into several assertions");
                }
                all = next;
            }
            all
        }
    };
    if alternatives.len() > MAX_ALTERNATIVES {
        return unsupported("the statement has too many alternatives: split it into several assertions");
    }
    Ok(alternatives)
}

/// A function (a predicate applied to all its columns but the last) and a
/// column that `var` is an argument of in `lit`, at any depth: a function is
/// partial, so `var` ranges over where it is defined. A relation gives no such
/// range: `∀ y, Parent x y` is about every `y`, not those of `Parent`.
fn domain_of(lit: &Lit, var: &str, schema: &Schema) -> Option<(String, String)> {
    fn in_expr(expr: &Expr, var: &str, schema: &Schema) -> Option<(String, String)> {
        match expr {
            Expr::App(pred, args) => {
                let columns = schema.get(pred)?;
                let as_function = args.len() + 1 == columns.len();
                args.iter()
                    .position(|a| as_function && matches!(a, Expr::Var(v) if v == var))
                    .and_then(|i| columns.get(i).map(|c| (pred.clone(), c.clone())))
                    .or_else(|| args.iter().find_map(|a| in_expr(a, var, schema)))
            }
            Expr::Binary(_, left, right) | Expr::Where(left, right) => {
                in_expr(left, var, schema).or_else(|| in_expr(right, var, schema))
            }
            Expr::Ite(c, a, b) => in_expr(c, var, schema)
                .or_else(|| in_expr(a, var, schema))
                .or_else(|| in_expr(b, var, schema)),
            Expr::Call(_, args) => args.iter().find_map(|a| in_expr(a, var, schema)),
            Expr::Not(inner) | Expr::Neg(inner) => in_expr(inner, var, schema),
            Expr::Forall(vars, body) | Expr::Exists(vars, body) | Expr::Sum(vars, body) => {
                if vars.iter().any(|v| v == var) { None } else { in_expr(body, var, schema) }
            }
            Expr::Var(_) | Expr::Num(_) | Expr::Str(_) | Expr::Bool(_) => None,
        }
    }
    fn in_nnf(nnf: &Nnf, var: &str, schema: &Schema) -> Option<(String, String)> {
        match nnf {
            Nnf::And(parts) | Nnf::Or(parts) => parts.iter().find_map(|p| in_nnf(p, var, schema)),
            Nnf::Lit(lit) => domain_of(lit, var, schema),
        }
    }
    match lit {
        Lit::Atom { args, .. } => args.iter().find_map(|a| in_expr(a, var, schema)),
        Lit::Cmp { left, right, .. } => in_expr(left, var, schema).or_else(|| in_expr(right, var, schema)),
        Lit::NotExists { inner, .. } => in_nnf(inner, var, schema),
    }
}

/// Writes rules. One conjunction of literals becomes one rule body.
struct Emitter<'a> {
    schema: &'a Schema,
    prefix: &'a str,
    helpers: usize,
    fresh: usize,
    /// Helper rules, in dependency order.
    rules: Vec<String>,
}

/// The body of a rule under construction.
#[derive(Default)]
struct Body {
    /// Positive atoms, which bind variables.
    atoms: Vec<String>,
    /// Comparisons and negations, which only filter.
    filters: Vec<String>,
    /// Variables bound by a positive atom.
    bound: HashSet<String>,
    /// Variables used by a filter, which must end up bound.
    used: Vec<String>,
    /// `v = t` with `v` a variable: `v` gets its value from `t` once the
    /// variables of `t` are bound, as `v == t` does in a rule.
    equalities: Vec<(String, Vec<String>)>,
}

impl Body {
    /// Bind what the equalities give a value to, until nothing changes.
    fn bind_equalities(&mut self) {
        loop {
            let mut changed = false;
            for (var, deps) in &self.equalities {
                if !self.bound.contains(var) && deps.iter().all(|d| self.bound.contains(d)) {
                    self.bound.insert(var.clone());
                    changed = true;
                }
            }
            if !changed {
                break;
            }
        }
    }
}

impl Emitter<'_> {
    fn fresh_var(&mut self) -> String {
        self.fresh += 1;
        format!("s__{}", self.fresh)
    }

    fn helper(&mut self) -> String {
        self.helpers += 1;
        format!("{}_{}", self.prefix, self.helpers)
    }

    fn columns(&self, pred: &str) -> &[String] {
        &self.schema[pred]
    }

    /// Write `lits` as a rule body whose head exposes `head_vars`.
    fn conjunct(&mut self, lits: &[Lit], head_vars: &[String]) -> Result<Vec<String>> {
        self.conjunct_seeded(lits, head_vars, &Body::default())?.map_err(|var| {
            TranslateError::Unsupported(format!(
                "variable '{}' is not bound by a predicate, so it has no values to check: \
                 apply a predicate to it ('P {}')",
                display(&var),
                display(&var)
            ))
        })
    }

    /// Write `lits` as a rule body after the literals of `seed`, or name a
    /// variable the body cannot give a value to.
    fn conjunct_seeded(
        &mut self,
        lits: &[Lit],
        head_vars: &[String],
        seed: &Body,
    ) -> Result<std::result::Result<Vec<String>, String>> {
        let mut body = Body {
            atoms: seed.atoms.clone(),
            filters: seed.filters.clone(),
            bound: seed.bound.clone(),
            used: Vec::new(),
            equalities: seed.equalities.clone(),
        };
        // Positive atoms first: they bind what the other literals use.
        for lit in lits {
            if let Lit::Atom { pred, args, positive: true } = lit {
                let atom = self.relation(pred, args, &mut body)?;
                body.atoms.push(atom);
            }
        }
        for lit in lits {
            match lit {
                Lit::Atom { positive: true, .. } => {}
                Lit::Atom { pred, args, positive: false } => {
                    // Its arguments must be bound outside the negation.
                    let mut inner = Body::default();
                    let atom = self.relation(pred, args, &mut inner)?;
                    body.atoms.append(&mut inner.atoms);
                    body.bound.extend(inner.bound.iter().filter(|v| v.starts_with("s__")).cloned());
                    body.used.extend(args.iter().flat_map(free_vars));
                    body.filters.push(format!("~{}", atom));
                }
                Lit::Cmp { op, left, right } => {
                    if !op.is_comparison() {
                        return invalid(format!("'{}' is a value, not a formula: compare it ('{} > 0')", show(left), show(left)));
                    }
                    let filter = self.comparison(*op, left, right, &mut body)?;
                    body.filters.push(filter);
                }
                Lit::NotExists { inner, params } => {
                    let helper = self.helper();
                    let head = if params.is_empty() {
                        "holds: 1".to_string()
                    } else {
                        params.iter().map(|p| format!("{}: {}", p, p)).collect::<Vec<_>>().join(", ")
                    };
                    // A variable the nested formula shares with this rule but
                    // only compares (`∃ u, P u ∧ u ≠ x`) takes its values from
                    // this rule's literals so far: the helper then ranges over
                    // this rule's rows, which is all its result is joined with.
                    body.bind_equalities();
                    let seed = Body {
                        atoms: body.atoms.clone(),
                        filters: body.filters.clone(),
                        bound: body.bound.clone(),
                        used: Vec::new(),
                        equalities: body.equalities.clone(),
                    };
                    for conjunct in dnf(inner)? {
                        let saved = (self.helpers, self.fresh, self.rules.len());
                        let inner_body = match self.conjunct_seeded(&conjunct, params, &Body::default())? {
                            Ok(inner_body) => inner_body,
                            Err(_) => {
                                (self.helpers, self.fresh) = (saved.0, saved.1);
                                self.rules.truncate(saved.2);
                                match self.conjunct_seeded(&conjunct, params, &seed)? {
                                    Ok(inner_body) => inner_body,
                                    Err(var) => return Ok(Err(var)),
                                }
                            }
                        };
                        if inner_body.is_empty() {
                            return unsupported("a quantifier ranges over no predicate: bound its variable with one ('∃ x, P x ∧ …')");
                        }
                        self.rules.push(format!(
                            "{}({}) distinct :- {};",
                            helper,
                            head,
                            inner_body.join(", ")
                        ));
                    }
                    body.used.extend(params.iter().cloned());
                    body.filters.push(format!("~{}({})", helper, head));
                }
            }
        }

        body.bind_equalities();
        for var in head_vars.iter().chain(body.used.iter()).cloned().collect::<Vec<_>>() {
            if body.bound.contains(&var) {
                continue;
            }
            // A variable that only a nested formula applies a predicate to
            // (`∀ e, ∃ o, Pay o ≥ Pay e`) ranges over where it is defined.
            let Some((pred, column)) = lits.iter().find_map(|l| domain_of(l, &var, self.schema)) else {
                return Ok(Err(var));
            };
            body.atoms.push(format!("{}({}: {})", pred, column, var));
            body.bound.insert(var);
            body.bind_equalities();
        }
        body.atoms.append(&mut body.filters);
        Ok(Ok(body.atoms))
    }

    /// `pred` applied to all its columns.
    fn relation(&mut self, pred: &str, args: &[Expr], body: &mut Body) -> Result<String> {
        let columns = self.columns(pred).to_vec();
        if args.len() != columns.len() {
            return invalid(format!(
                "'{}' has {} column{} ({}) but is applied to {} argument{}: \
                 give it one argument per column, separated by spaces ('{} {}'){}",
                pred,
                columns.len(),
                if columns.len() == 1 { "" } else { "s" },
                columns.join(", "),
                args.len(),
                if args.len() == 1 { "" } else { "s" },
                pred,
                columns.join(" "),
                if args.len() > columns.len() {
                    "; the variable before '∈' is the last one ('y ∈ P x' is 'P x y')"
                } else {
                    ""
                },
            ));
        }
        self.atom(pred, &columns, args, None, body)
    }

    /// Write `pred(col: arg, ...)`, with `value` bound to the column after
    /// the arguments when given.
    fn atom(
        &mut self,
        pred: &str,
        columns: &[String],
        args: &[Expr],
        value: Option<&str>,
        body: &mut Body,
    ) -> Result<String> {
        let mut fields = Vec::new();
        for (column, arg) in columns.iter().zip(args) {
            let term = self.term(arg, body)?;
            if let Expr::Var(var) = arg {
                body.bound.insert(var.clone());
            }
            fields.push(format!("{}: {}", column, term));
        }
        if let Some(value) = value {
            fields.push(format!("{}: {}", columns[args.len()], value));
            body.bound.insert(value.to_string());
        }
        Ok(format!("{}({})", pred, fields.join(", ")))
    }

    /// Write a value. Functions and sums it reads become atoms of `body`.
    fn term(&mut self, expr: &Expr, body: &mut Body) -> Result<String> {
        match expr {
            Expr::Var(name) => Ok(name.clone()),
            Expr::Num(n) => Ok(n.clone()),
            Expr::Str(s) => {
                if s.contains('"') || s.contains('\n') {
                    return unsupported(
                        "string literals cannot hold quotes or line breaks: read the text from a predicate instead",
                    );
                }
                Ok(format!("\"{}\"", s))
            }
            Expr::Bool(b) => Ok(b.to_string()),
            Expr::Neg(inner) => Ok(format!("(-{})", self.term(inner, body)?)),
            Expr::Call(func, args) => {
                let args = args.iter().map(|a| self.term(a, body)).collect::<Result<Vec<_>>>()?;
                Ok(format!("{}({})", func.synalog(), args.join(", ")))
            }
            Expr::Ite(c, then, otherwise) => Ok(format!(
                "(if {} then {} else {})",
                self.condition(c, body)?,
                self.term(then, body)?,
                self.term(otherwise, body)?
            )),
            Expr::Binary(op, left, right) if op.is_arithmetic() => {
                let symbol = match op {
                    BinOp::Add => "+",
                    BinOp::Sub => "-",
                    BinOp::Mul => "*",
                    BinOp::Mod => "%",
                    BinOp::Pow => "^",
                    _ => "/",
                };
                Ok(format!("({} {} {})", self.term(left, body)?, symbol, self.term(right, body)?))
            }
            Expr::App(pred, args) => {
                let columns = self.columns(pred).to_vec();
                if args.len() + 1 != columns.len() {
                    return invalid(format!(
                        "'{}' is used as a value: it must be applied to {} argument{} \
                         (its columns but the last: {}), not {}: write '{}'",
                        pred,
                        columns.len().saturating_sub(1),
                        if columns.len() == 2 { "" } else { "s" },
                        columns.join(", "),
                        args.len(),
                        [&[pred.clone()], &columns[..columns.len().saturating_sub(1)]].concat().join(" "),
                    ));
                }
                let value = self.fresh_var();
                let atom = self.atom(pred, &columns, args, Some(&value), body)?;
                body.atoms.push(atom);
                Ok(value)
            }
            Expr::Sum(vars, summand) => {
                let helper = self.helper();
                let mut inner = Body::default();
                let value = match summand.as_ref() {
                    Expr::Where(condition, value) => {
                        self.guard(condition, &mut inner)?;
                        self.term(value, &mut inner)?
                    }
                    summand => self.term(summand, &mut inner)?,
                };
                if inner.atoms.is_empty() {
                    return unsupported("a sum ranges over no predicate: bound its variable with one ('∑ x ∈ P, …')");
                }
                let groups: Vec<String> =
                    free_vars(summand).into_iter().filter(|v| !vars.contains(v)).collect();
                for var in vars.iter().chain(groups.iter()) {
                    if !inner.bound.contains(var) {
                        return unsupported(format!(
                            "variable '{}' of a sum is not bound by a predicate: apply one to it inside the sum \
                             ('∑ x ∈ P, …')",
                            display(var)
                        ));
                    }
                }
                let mut head: Vec<String> = groups.iter().map(|g| format!("{}: {}", g, g)).collect();
                head.push(format!("total? += {}", value));
                self.rules.push(format!(
                    "{}({}) distinct :- {};",
                    helper,
                    head.join(", "),
                    inner.atoms.join(", ")
                ));
                let total = self.fresh_var();
                let mut fields: Vec<String> = groups.iter().map(|g| format!("{}: {}", g, g)).collect();
                fields.push(format!("total: {}", total));
                body.atoms.push(format!("{}({})", helper, fields.join(", ")));
                body.bound.extend(groups);
                body.bound.insert(total.clone());
                Ok(total)
            }
            Expr::Where(..) => invalid("a binder predicate bounds a sum only: write '∑ x ∈ s, f x'"),
            other => invalid(format!("'{}' is a formula, not a value: state it as a premise ('… → …'), or count its rows ('∑ x ∈ P, 1')",
                show(other)
            )),
        }
    }

    /// Write the condition of a value's `if`: a Synalog boolean expression,
    /// so comparisons and connectives, never a predicate's rows.
    fn condition(&mut self, expr: &Expr, body: &mut Body) -> Result<String> {
        match expr {
            Expr::Binary(op, left, right) if op.is_comparison() => {
                // An equality here tests a value: it gives none to a variable.
                let equalities = body.equalities.len();
                let written = self.comparison(*op, left, right, body)?;
                body.equalities.truncate(equalities);
                Ok(written)
            }
            Expr::Binary(op @ (BinOp::And | BinOp::Or | BinOp::Implies | BinOp::Iff), left, right) => {
                let (l, r) = (self.condition(left, body)?, self.condition(right, body)?);
                Ok(match op {
                    BinOp::And => format!("({} && {})", l, r),
                    BinOp::Or => format!("({} || {})", l, r),
                    BinOp::Implies => format!("(!{} || {})", l, r),
                    _ => format!("({} == {})", l, r),
                })
            }
            Expr::Not(inner) => Ok(format!("!{}", self.condition(inner, body)?)),
            Expr::Bool(_) | Expr::Var(_) => self.term(expr, body),
            _ => unsupported(format!(
                "the condition of an 'if' inside a value compares values; '{}' is not a comparison \
                 (state a predicate's rows as a premise instead: 'P x → …')",
                show(expr)
            )),
        }
    }

    /// Write the condition bounding a sum (`∑ x ∈ s, …`, `∑ x > 0, …`) into
    /// its body: predicates its terms range over, comparisons that filter.
    fn guard(&mut self, condition: &Expr, body: &mut Body) -> Result<()> {
        let alternatives = dnf(&nnf(condition, false))?;
        let [lits] = alternatives.as_slice() else {
            return unsupported("the condition bounding a sum cannot hold '∨': split the sum in two");
        };
        for lit in lits {
            match lit {
                Lit::Atom { pred, args, positive: true } => {
                    let atom = self.relation(pred, args, body)?;
                    body.atoms.push(atom);
                }
                Lit::Atom { pred, args, positive: false } => {
                    let mut inner = Body::default();
                    let atom = self.relation(pred, args, &mut inner)?;
                    body.atoms.append(&mut inner.atoms);
                    body.atoms.push(format!("~{}", atom));
                }
                Lit::Cmp { op, left, right } if op.is_comparison() => {
                    let filter = self.comparison(*op, left, right, body)?;
                    body.atoms.push(filter);
                }
                Lit::Cmp { left, .. } => {
                    return invalid(format!("'{}' is a value, not a formula: compare it ('{} > 0')", show(left), show(left)));
                }
                Lit::NotExists { .. } => {
                    return unsupported("the condition bounding a sum cannot hold a quantifier: define a predicate with it, and sum over that");
                }
            }
        }
        Ok(())
    }

    fn comparison(&mut self, op: BinOp, left: &Expr, right: &Expr, body: &mut Body) -> Result<String> {
        let l = self.term(left, body)?;
        let r = self.term(right, body)?;
        body.used.extend(free_vars(left));
        body.used.extend(free_vars(right));
        // Computed numbers are compared up to a tolerance: a sum of floats
        // that should be 1 is rarely exactly 1.
        let approximate = is_computed(left) || is_computed(right);
        if op == BinOp::Eq && !approximate {
            if let Expr::Var(var) = left {
                body.equalities.push((var.clone(), free_vars(right)));
            }
            if let Expr::Var(var) = right {
                body.equalities.push((var.clone(), free_vars(left)));
            }
        }
        Ok(match op {
            BinOp::Eq if approximate => format!("Abs({} - {}) <= {}", l, r, TOLERANCE),
            BinOp::Ne if approximate => format!("Abs({} - {}) > {}", l, r, TOLERANCE),
            BinOp::Eq => format!("{} == {}", l, r),
            BinOp::Ne => format!("{} != {}", l, r),
            BinOp::Lt => format!("{} < {}", l, r),
            BinOp::Le => format!("{} <= {}", l, r),
            BinOp::Gt => format!("{} > {}", l, r),
            _ => format!("{} >= {}", l, r),
        })
    }
}

/// True if `expr` is the result of a computation on numbers.
fn is_computed(expr: &Expr) -> bool {
    match expr {
        Expr::Sum(..) | Expr::Neg(_) => true,
        Expr::Binary(op, ..) => op.is_arithmetic(),
        Expr::Call(Func::Sqrt | Func::Exp | Func::Log, _) => true,
        Expr::Call(_, args) => args.iter().any(is_computed),
        Expr::Ite(_, a, b) => is_computed(a) || is_computed(b),
        Expr::Num(n) => n.contains(['.', 'e', 'E']),
        _ => false,
    }
}

/// A short rendering of an expression for error messages.
fn show(expr: &Expr) -> String {
    match expr {
        Expr::App(name, args) if args.is_empty() => name.clone(),
        Expr::App(name, _) => format!("{} ...", name),
        Expr::Var(name) => display(name).to_string(),
        Expr::Num(n) => n.clone(),
        Expr::Str(s) => format!("\"{}\"", s),
        Expr::Bool(b) => b.to_string(),
        Expr::Call(func, _) => format!("{} ...", func.lean()),
        Expr::Ite(..) => "if ...".into(),
        Expr::Where(..) => "a bounded sum".into(),
        Expr::Forall(..) => "∀ ...".into(),
        Expr::Exists(..) => "∃ ...".into(),
        Expr::Sum(..) => "∑ ...".into(),
        Expr::Not(_) => "¬ ...".into(),
        Expr::Neg(_) => "- ...".into(),
        Expr::Binary(op, ..) if op.is_comparison() => "a comparison".into(),
        Expr::Binary(op, ..) if op.is_arithmetic() => "an arithmetic expression".into(),
        Expr::Binary(..) => "a compound formula".into(),
    }
}

#[cfg(test)]
mod tests {
    use super::super::parse::parse;
    use super::*;

    fn schema() -> Schema {
        let mut schema = Schema::new();
        for (pred, columns) in [
            ("Parent", vec!["x", "y"]),
            ("Ancestor", vec!["x", "y"]),
            ("Prior", vec!["h", "p"]),
            ("Joint", vec!["h", "e", "p"]),
            ("Evidence", vec!["e", "p"]),
            ("Posterior", vec!["h", "e", "p"]),
        ] {
            schema.insert(pred.to_string(), columns.into_iter().map(String::from).collect());
        }
        schema
    }

    fn rules(statement: &str) -> String {
        translate(&parse(statement).unwrap(), &schema(), "Assert").unwrap().rules
    }

    fn error(statement: &str) -> TranslateError {
        translate(&parse(statement).unwrap(), &schema(), "Assert").unwrap_err()
    }

    #[test]
    fn a_nested_formula_comparing_an_outer_variable_is_checked() {
        // `x` is only compared inside the ∃: the helper takes it from the
        // outer atom.
        let r = rules("∀ x y, Parent x y → ∃ u v, Parent u v ∧ u ≠ x");
        assert!(r.contains("Assert_1(x: x) distinct :- Parent(x: x, y: y), Parent(x: q1__u, y: q2__v), q1__u != x;"), "{r}");
        // A ∀ inside an ∃.
        let r = rules("∀ x y, Parent x y → ∃ z, Ancestor x z ∧ ∀ w, Ancestor x w → Ancestor z w ∨ z = w");
        assert!(r.contains("~Assert_"), "{r}");
        // A variable only a nested function applies to ranges over where the
        // function is defined.
        let r = rules("∀ h, ∃ e, Prior e ≥ Prior h");
        assert!(r.contains("Prior(h: h)"), "{r}");
        let r = rules("∃ m, ∀ o, Prior o ≤ Prior m");
        assert!(r.contains("Prior(h: q1__m)"), "{r}");
        // A variable only compared still ranges over nothing.
        assert!(matches!(error("∀ x, x > 0"), TranslateError::Unsupported(_)));
        // A variable bound nowhere is still refused.
        assert!(matches!(error("∀ x y, Parent x y → ∃ u, u ≠ x"), TranslateError::Unsupported(_)));
    }

    #[test]
    fn a_quantified_variable_never_used_is_invalid() {
        // The layer case: `m2 mm2` declared, the second atom reuses `m mm`.
        let TranslateError::Invalid(reason) = error("∀ x y1 x2 y2, Parent x y1 ∧ Parent x y2 → y1 = y2") else {
            panic!("expected Invalid");
        };
        assert!(reason.contains("variable 'x2' is quantified by '∀' but never used"), "{reason}");
        assert!(matches!(error("∀ x y, Parent x y → ∃ w, Parent x y"), TranslateError::Invalid(_)));
        // A variable shadowed by an inner quantifier is not a use of the outer one.
        assert!(matches!(error("∀ x y z, Parent x y → ∃ z, Parent y z"), TranslateError::Invalid(_)));
        // Reported before a missing predicate, which would only make it pending.
        assert!(matches!(error("∀ x y, Unknown x"), TranslateError::Invalid(_)));
        // A variable applied as a function is used: its own error reports it.
        assert!(!matches!(error("∀ x e, Parent x (e x)"), TranslateError::Invalid(r) if r.contains("never used")));
        // Every variable used: unchanged.
        rules("∀ x y1 y2, Parent x y1 ∧ Parent x y2 → y1 = y2");
    }

    #[test]
    fn a_universal_variable_only_the_conclusion_names_is_invalid() {
        // The layer case: `p v` undeclared, named only after →.
        let TranslateError::Invalid(reason) = error("∀ x y, Parent x y → Joint x y p ∧ p ≥ 1") else {
            panic!("expected Invalid");
        };
        assert!(reason.contains("'p' appears only after '→'"), "{reason}");
        assert!(reason.contains("'∃ p,'"), "{reason}");
        // Declared by ∀ but named only after →: the same.
        assert!(matches!(error("∀ x y z, Parent x y → Ancestor x z"), TranslateError::Invalid(_)));
        // Named in a premise, even only in a comparison: checkable as before.
        rules("∀ x y z, Parent x y → z = x → Ancestor z y");
        // Said with ∃: checkable.
        rules("∀ x y, Parent x y → ∃ p, Joint x y p ∧ p ≥ 1");
        // No premise at all: unsupported as before, not this error.
        assert!(matches!(error("∀ x, x > 0"), TranslateError::Unsupported(_)));
    }

    #[test]
    fn test_implication_chain() {
        assert_eq!(
            rules("∀ x y z, Ancestor x y → Ancestor y z → Ancestor x z"),
            "Assert(x: x, y: y, z: z) distinct :- \
             Ancestor(x: x, y: y), Ancestor(x: y, y: z), ~Ancestor(x: x, y: z);"
        );
    }

    #[test]
    fn test_unbound_names_are_universal() {
        assert_eq!(
            rules("Ancestor x y → Ancestor y z → Ancestor x z"),
            rules("∀ x y z, Ancestor x y → Ancestor y z → Ancestor x z"),
        );
    }

    #[test]
    fn test_negated_atom() {
        assert_eq!(rules("∀ x, ¬ Ancestor x x"), "Assert(x: x) distinct :- Ancestor(x: x, y: x);");
    }

    #[test]
    fn test_existential_conclusion_becomes_a_helper() {
        assert_eq!(
            rules("∀ x y, Ancestor x y → ∃ w, Parent x w"),
            "Assert_1(x: x) distinct :- Parent(x: x, y: q1__w);\n\
             Assert(x: x, y: y) distinct :- Ancestor(x: x, y: y), ~Assert_1(x: x);"
        );
    }

    #[test]
    fn test_conjunctive_conclusion_gives_one_rule_per_way_to_fail() {
        assert_eq!(
            rules("∀ h e, 0 ≤ Posterior h e ∧ Posterior h e ≤ 1"),
            "Assert(h: h, e: e) distinct :- Posterior(h: h, e: e, p: s__1), 0 > s__1;\n\
             Assert(h: h, e: e) distinct :- Posterior(h: h, e: e, p: s__2), s__2 > 1;"
        );
    }

    #[test]
    fn test_equation_between_functions() {
        assert_eq!(
            rules("∀ h e, Posterior h e = Joint h e / Evidence e"),
            "Assert(h: h, e: e) distinct :- Posterior(h: h, e: e, p: s__1), \
             Joint(h: h, e: e, p: s__2), Evidence(e: e, p: s__3), \
             Abs(s__1 - (s__2 / s__3)) > 0.000000001;"
        );
    }

    #[test]
    fn test_sum_becomes_an_aggregating_helper() {
        assert_eq!(
            rules("∀ e, ∑ h, Posterior h e = 1"),
            "Assert_1(e: e, total? += s__1) distinct :- Posterior(h: q1__h, e: e, p: s__1);\n\
             Assert(e: e) distinct :- Assert_1(e: e, total: s__2), Abs(s__2 - 1) > 0.000000001;"
        );
    }

    #[test]
    fn test_closed_statement() {
        assert_eq!(
            rules("∃ x, Ancestor x x"),
            "Assert_1(holds: 1) distinct :- Ancestor(x: q1__x, y: q1__x);\n\
             Assert(violated: 1) distinct :- ~Assert_1(holds: 1);"
        );
    }

    #[test]
    fn test_constants() {
        assert_eq!(
            rules("∀ y, Parent \"a\" y → y ≠ \"a\""),
            "Assert(y: y) distinct :- Parent(x: \"a\", y: y), y == \"a\";"
        );
    }

    #[test]
    fn test_predicates() {
        // A bound name is a variable whatever its case; each predicate comes once.
        let statement = parse("∀ X, Ancestor X X → ∃ y, Parent X y ∧ ¬Ancestor y X").unwrap();
        assert_eq!(predicates(&statement), vec!["Ancestor".to_string(), "Parent".to_string()]);
    }

    #[test]
    fn test_missing_predicates() {
        assert_eq!(
            error("∀ x y, Ancestor x y → Descendant y x ∧ Known x"),
            TranslateError::Missing(vec!["Descendant".into(), "Known".into()])
        );
    }

    #[test]
    fn test_wrong_number_of_arguments() {
        let TranslateError::Invalid(message) = error("∀ x, Ancestor x → Parent x x") else {
            panic!("expected an invalid statement");
        };
        assert!(message.contains("'Ancestor' has 2 columns (x, y)"), "{message}");
        assert!(!message.contains("before '∈'"), "{message}");

        // The variable before `∈` is an argument its writer did not count.
        let TranslateError::Invalid(message) = error("∑ z ∈ Ancestor x y, z = 0") else {
            panic!("expected an invalid statement");
        };
        assert!(message.contains("3 arguments") && message.contains("before '∈' is the last one"), "{message}");

        let TranslateError::Invalid(message) = error("∀ h, Posterior h = 1") else {
            panic!("expected an invalid statement");
        };
        assert!(message.contains("used as a value"), "{message}");
    }

    #[test]
    fn test_raw_table_is_refused() {
        let TranslateError::Invalid(message) = error("∀ x y, Ancestor x y → parent x y") else {
            panic!("expected an invalid statement");
        };
        assert!(message.contains("raw table"), "{message}");
    }

    #[test]
    fn test_unbound_variable_is_unsupported() {
        let TranslateError::Unsupported(message) = error("∀ x, x > 0") else {
            panic!("expected an unsupported statement");
        };
        assert!(message.contains("variable 'x' is not bound"), "{message}");

        // `y` ranges over nothing, and only the conclusion names it: a mistake
        // in the statement, reported as such (see
        // `a_universal_variable_only_the_conclusion_names_is_invalid`).
        let TranslateError::Invalid(message) = error("∀ x y, Ancestor x x → Parent x y") else {
            panic!("expected an invalid statement");
        };
        assert!(message.contains("'y' appears only after '→'"), "{message}");
    }

    #[test]
    fn test_no_variable_takes_the_reserved_prefix() {
        let rules = rules("∀ x_1, Parent x_1 x_1 → ∃ x, Ancestor x x_1");
        for word in rules.split(|c: char| !(c.is_alphanumeric() || c == '_')) {
            assert!(!word.starts_with("x_"), "{word} in {rules}");
        }
    }

    #[test]
    fn test_an_equality_binds_an_outer_variable() {
        // p is bound outside the ∃: inside, `a = p` gives it its value.
        assert_eq!(
            rules("∀ p, Ancestor p p → ∃ a b, Parent a b ∧ (a = p ∨ b = p)"),
            "Assert_1(p: p) distinct :- Parent(x: q1__a, y: q2__b), q1__a == p;\n\
             Assert_1(p: p) distinct :- Parent(x: q1__a, y: q2__b), q2__b == p;\n\
             Assert(p: p) distinct :- Ancestor(x: p, y: p), ~Assert_1(p: p);"
        );
    }
}
