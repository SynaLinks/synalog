// License Apache 2.0: (c) 2025-2026 Yoan Sallami (Synalinks Team)

//! Parser for assertion statements.
//!
//! A statement is a first-order formula with arithmetic and sums, written in
//! the syntax of a Lean proposition:
//!
//! ```text
//! ∀ x y z, Ancestor x y → Ancestor y z → Ancestor x z
//! ∀ e, ∑ h, Posterior h e = 1
//! ```
//!
//! Operator precedence follows Lean and Mathlib, so a statement means here what
//! it means there: application binds tightest, then `* /`, `+ -`, comparisons,
//! `¬`, `∧`, `∨`, `→` and `↔`. A quantifier's body extends as far as it can; a
//! sum's body stops before `+` and comparisons, as Mathlib's `∑ x, f x` does.
//!
//! Every symbol has an ASCII spelling (`forall`, `exists`, `exists!`, `sum`,
//! `not`, `/\`, `\/`, `->`, `<->`, `!=`, `<=`, `>=`), and Lean's `Bool`
//! operators `&&`, `||` and `!` are read as `∧`, `∨` and `¬`.
//!
//! What Lean writes on top of `∀ ∃ ¬ ∧ ∨ → ↔` is written back into it here:
//! `∃! x, p` (exactly one), `∄ x, p`, binder predicates (`∀ x > 0, p`,
//! `∃ x ∈ s, p`), membership (`x ∈ P` is `P x`, `(x, y) ∈ R` is `R x y`,
//! `x ∈ {a, b}` is `x = a ∨ x = b`). Values may use `% ^`, `|x|`, `⌊x⌋`,
//! `⌈x⌉`, `√x`, `max`, `min`, `Real.exp`, `Real.log` and `if c then a else b`;
//! `↑` and type ascriptions (`(x : ℝ)`) are accepted and ignored.

/// A parsed statement. Formulas and terms share one tree: which one a node is
/// follows from where it stands, and is decided by the translator.
#[derive(Debug, Clone, PartialEq)]
pub enum Expr {
    Forall(Vec<String>, Box<Expr>),
    Exists(Vec<String>, Box<Expr>),
    /// `∑ vars, body`.
    Sum(Vec<String>, Box<Expr>),
    Not(Box<Expr>),
    Neg(Box<Expr>),
    Binary(BinOp, Box<Expr>, Box<Expr>),
    /// A name applied to arguments: `Ancestor x y`. A bare name has none.
    App(String, Vec<Expr>),
    /// A variable. The parser never produces it: the translator resolves bare
    /// names into variables once it knows what is bound.
    Var(String),
    Num(String),
    Str(String),
    /// `true`, `false`, and the propositions `True`, `False`.
    Bool(bool),
    /// `if c then a else b`: a value, or a formula.
    Ite(Box<Expr>, Box<Expr>, Box<Expr>),
    /// A built-in function applied to its arguments: `|x|`, `max a b`, `√x`.
    Call(Func, Vec<Expr>),
    /// The summand of a bounded sum, `value` where `condition` holds:
    /// `∑ x ∈ s, f x` is `∑ x, Where(x ∈ s, f x)`.
    Where(Box<Expr>, Box<Expr>),
}

/// The functions a value may apply, as Lean and Mathlib name them.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Func {
    Abs,
    Floor,
    Ceil,
    Sqrt,
    Exp,
    Log,
    Max,
    Min,
}

impl Func {
    /// The function `name` applies, with its number of arguments.
    pub fn named(name: &str) -> Option<(Func, usize)> {
        Some(match name {
            "abs" | "Int.natAbs" => (Func::Abs, 1),
            "floor" | "Int.floor" => (Func::Floor, 1),
            "ceil" | "Int.ceil" => (Func::Ceil, 1),
            "sqrt" | "Real.sqrt" => (Func::Sqrt, 1),
            "exp" | "Real.exp" => (Func::Exp, 1),
            "log" | "Real.log" => (Func::Log, 1),
            "max" => (Func::Max, 2),
            "min" => (Func::Min, 2),
            _ => return None,
        })
    }

    /// Its Synalog function.
    pub fn synalog(self) -> &'static str {
        match self {
            Func::Abs => "Abs",
            Func::Floor => "Floor",
            Func::Ceil => "Ceil",
            Func::Sqrt => "Sqrt",
            Func::Exp => "Exp",
            Func::Log => "Log",
            Func::Max => "Greatest",
            Func::Min => "Least",
        }
    }

    /// As a statement writes it, for messages.
    pub fn lean(self) -> &'static str {
        match self {
            Func::Abs => "|·|",
            Func::Floor => "⌊·⌋",
            Func::Ceil => "⌈·⌉",
            Func::Sqrt => "√",
            Func::Exp => "Real.exp",
            Func::Log => "Real.log",
            Func::Max => "max",
            Func::Min => "min",
        }
    }
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum BinOp {
    Iff,
    Implies,
    Or,
    And,
    Eq,
    Ne,
    Lt,
    Le,
    Gt,
    Ge,
    Add,
    Sub,
    Mul,
    Div,
    /// `%`, the remainder.
    Mod,
    /// `^`, the power.
    Pow,
}

impl BinOp {
    pub fn is_comparison(self) -> bool {
        matches!(self, BinOp::Eq | BinOp::Ne | BinOp::Lt | BinOp::Le | BinOp::Gt | BinOp::Ge)
    }

    pub fn is_arithmetic(self) -> bool {
        matches!(self, BinOp::Add | BinOp::Sub | BinOp::Mul | BinOp::Div | BinOp::Mod | BinOp::Pow)
    }

    /// Left and right binding powers.
    fn binding_power(self) -> (u8, u8) {
        match self {
            BinOp::Iff => (20, 21),
            // `→`, `∨`, `∧` associate to the right.
            BinOp::Implies => (25, 25),
            BinOp::Or => (30, 30),
            BinOp::And => (35, 35),
            BinOp::Eq | BinOp::Ne | BinOp::Lt | BinOp::Le | BinOp::Gt | BinOp::Ge => (50, 51),
            BinOp::Add | BinOp::Sub => (65, 66),
            BinOp::Mul | BinOp::Div | BinOp::Mod => (70, 71),
            // `^` associates to the right, and binds tighter than unary minus:
            // `-x ^ 2` is `-(x ^ 2)`, as in Lean.
            BinOp::Pow => (75, 75),
        }
    }
}

/// Binding power of `¬`'s operand: it reaches over comparisons, not over `∧`.
const NOT_POWER: u8 = 40;
/// Binding power of a sum's body: it reaches over `*` and `/`, not over `+`.
const SUM_POWER: u8 = 67;
/// Binding power of unary minus.
const NEG_POWER: u8 = 75;
/// Binding power of comparisons and `∈`; what a binder predicate (`∀ x > b,`)
/// or `∈` compares with is parsed above it: a value, not a formula.
const COMPARISON_POWER: u8 = 50;

/// A statement that does not parse.
#[derive(Debug, Clone, PartialEq)]
pub struct SyntaxError {
    pub message: String,
    /// Character offset in the statement.
    pub offset: usize,
}

impl std::fmt::Display for SyntaxError {
    fn fmt(&self, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        write!(f, "{} (at character {})", self.message, self.offset + 1)
    }
}

#[derive(Debug, Clone, PartialEq)]
enum Token {
    Ident(String),
    Num(String),
    Str(String),
    Forall,
    Exists,
    /// `∃!`, exactly one.
    ExistsUnique,
    /// `∄`, none.
    NotExists,
    Sum,
    /// `∏`, refused: Synalog has no product aggregate.
    Prod,
    Not,
    Op(BinOp),
    LParen,
    RParen,
    LBrace,
    RBrace,
    Comma,
    Colon,
    In,
    NotIn,
    /// `|`, around an absolute value.
    Bar,
    LFloor,
    RFloor,
    LCeil,
    RCeil,
    Sqrt,
    /// `↑`, a coercion: ignored.
    Up,
    If,
    Then,
    Else,
}

impl Token {
    fn describe(&self) -> String {
        match self {
            Token::Ident(s) => format!("'{}'", s),
            Token::Num(s) => format!("'{}'", s),
            Token::Str(s) => format!("\"{}\"", s),
            Token::Forall => "'∀'".into(),
            Token::Exists => "'∃'".into(),
            Token::ExistsUnique => "'∃!'".into(),
            Token::NotExists => "'∄'".into(),
            Token::Sum => "'∑'".into(),
            Token::Prod => "'∏'".into(),
            Token::Not => "'¬'".into(),
            Token::Op(_) => "an operator".into(),
            Token::LParen => "'('".into(),
            Token::RParen => "')'".into(),
            Token::LBrace => "'{'".into(),
            Token::RBrace => "'}'".into(),
            Token::Comma => "','".into(),
            Token::Colon => "':'".into(),
            Token::In => "'∈'".into(),
            Token::NotIn => "'∉'".into(),
            Token::Bar => "'|'".into(),
            Token::LFloor => "'⌊'".into(),
            Token::RFloor => "'⌋'".into(),
            Token::LCeil => "'⌈'".into(),
            Token::RCeil => "'⌉'".into(),
            Token::Sqrt => "'√'".into(),
            Token::Up => "'↑'".into(),
            Token::If => "'if'".into(),
            Token::Then => "'then'".into(),
            Token::Else => "'else'".into(),
        }
    }
}

/// Symbols, longest first so that `<->` wins over `<` and `->` over `-`.
const SYMBOLS: &[(&str, Token)] = &[
    ("<->", Token::Op(BinOp::Iff)),
    ("↔", Token::Op(BinOp::Iff)),
    ("->", Token::Op(BinOp::Implies)),
    ("→", Token::Op(BinOp::Implies)),
    ("/\\", Token::Op(BinOp::And)),
    ("∧", Token::Op(BinOp::And)),
    ("\\/", Token::Op(BinOp::Or)),
    ("∨", Token::Op(BinOp::Or)),
    ("&&", Token::Op(BinOp::And)),
    ("||", Token::Op(BinOp::Or)),
    ("!=", Token::Op(BinOp::Ne)),
    ("≠", Token::Op(BinOp::Ne)),
    ("<=", Token::Op(BinOp::Le)),
    ("≤", Token::Op(BinOp::Le)),
    (">=", Token::Op(BinOp::Ge)),
    ("≥", Token::Op(BinOp::Ge)),
    ("==", Token::Op(BinOp::Eq)),
    ("=", Token::Op(BinOp::Eq)),
    ("<", Token::Op(BinOp::Lt)),
    (">", Token::Op(BinOp::Gt)),
    ("+", Token::Op(BinOp::Add)),
    ("-", Token::Op(BinOp::Sub)),
    ("*", Token::Op(BinOp::Mul)),
    ("/", Token::Op(BinOp::Div)),
    ("%", Token::Op(BinOp::Mod)),
    ("^", Token::Op(BinOp::Pow)),
    ("∀", Token::Forall),
    ("∃!", Token::ExistsUnique),
    ("∃", Token::Exists),
    ("∄", Token::NotExists),
    ("∑", Token::Sum),
    ("Σ", Token::Sum),
    ("∏", Token::Prod),
    ("¬", Token::Not),
    ("!", Token::Not),
    ("∈", Token::In),
    ("∉", Token::NotIn),
    ("|", Token::Bar),
    ("⌊", Token::LFloor),
    ("⌋", Token::RFloor),
    ("⌈", Token::LCeil),
    ("⌉", Token::RCeil),
    ("√", Token::Sqrt),
    ("↑", Token::Up),
    ("{", Token::LBrace),
    ("}", Token::RBrace),
    ("(", Token::LParen),
    (")", Token::RParen),
    (",", Token::Comma),
    (":", Token::Colon),
];

fn tokenize(text: &str) -> Result<Vec<(Token, usize)>, SyntaxError> {
    let chars: Vec<char> = text.chars().collect();
    let mut tokens = Vec::new();
    let mut i = 0;
    'next: while i < chars.len() {
        let c = chars[i];
        if c.is_whitespace() {
            i += 1;
            continue;
        }
        for (symbol, token) in SYMBOLS {
            let len = symbol.chars().count();
            if i + len <= chars.len() && chars[i..i + len].iter().copied().eq(symbol.chars()) {
                tokens.push((token.clone(), i));
                i += len;
                continue 'next;
            }
        }
        if c == '"' {
            let start = i;
            i += 1;
            let mut value = String::new();
            loop {
                match chars.get(i) {
                    Some('"') => break,
                    Some(&ch) => value.push(ch),
                    None => {
                        return Err(SyntaxError {
                            message: "unclosed string: close it with '\"'".into(),
                            offset: start,
                        });
                    }
                }
                i += 1;
            }
            i += 1;
            tokens.push((Token::Str(value), start));
        } else if c.is_ascii_digit() {
            let start = i;
            while i < chars.len() && chars[i].is_ascii_digit() {
                i += 1;
            }
            if i + 1 < chars.len() && chars[i] == '.' && chars[i + 1].is_ascii_digit() {
                i += 1;
                while i < chars.len() && chars[i].is_ascii_digit() {
                    i += 1;
                }
            }
            // Scientific notation: `1e-9`, `2.5E3`.
            if i < chars.len() && (chars[i] == 'e' || chars[i] == 'E') {
                let sign = usize::from(matches!(chars.get(i + 1), Some('+' | '-')));
                if chars.get(i + 1 + sign).is_some_and(|c| c.is_ascii_digit()) {
                    i += 1 + sign;
                    while i < chars.len() && chars[i].is_ascii_digit() {
                        i += 1;
                    }
                }
            }
            tokens.push((Token::Num(chars[start..i].iter().collect()), start));
        } else if c.is_alphabetic() || c == '_' {
            let start = i;
            while i < chars.len()
                && (chars[i].is_alphanumeric()
                    || chars[i] == '_'
                    || chars[i] == '\''
                    // A qualified name: `Real.sqrt`.
                    || (chars[i] == '.' && chars.get(i + 1).is_some_and(|c| c.is_alphabetic())))
            {
                i += 1;
            }
            let word: String = chars[start..i].iter().collect();
            let token = match word.as_str() {
                "forall" => Token::Forall,
                "exists" if chars.get(i) == Some(&'!') && chars.get(i + 1) != Some(&'=') => {
                    i += 1;
                    Token::ExistsUnique
                }
                "exists" => Token::Exists,
                "if" => Token::If,
                "then" => Token::Then,
                "else" => Token::Else,
                "sum" => Token::Sum,
                "not" => Token::Not,
                _ => Token::Ident(word),
            };
            tokens.push((token, start));
        } else {
            return Err(SyntaxError {
                message: format!("unexpected character '{}': remove it, or quote it if it belongs to a text", c),
                offset: i,
            });
        }
    }
    Ok(tokens)
}

/// What a complete statement is followed by.
const END: &str = "the end of the statement";

struct Parser {
    tokens: Vec<(Token, usize)>,
    pos: usize,
    /// Offset reported when the statement ends too early.
    end: usize,
}

impl Parser {
    fn peek(&self) -> Option<&Token> {
        self.tokens.get(self.pos).map(|(t, _)| t)
    }

    fn offset(&self) -> usize {
        self.tokens.get(self.pos).map(|(_, o)| *o).unwrap_or(self.end)
    }

    fn error<T>(&self, message: impl Into<String>) -> Result<T, SyntaxError> {
        Err(SyntaxError {
            message: message.into(),
            offset: self.offset(),
        })
    }

    fn unexpected<T>(&self, expected: &str) -> Result<T, SyntaxError> {
        match self.peek() {
            Some(token) if expected == END => self.error(format!(
                "expected {}, found {}: remove what follows, or join it with '∧', '∨' or '→'",
                expected,
                token.describe()
            )),
            Some(token) => {
                self.error(format!("expected {}, found {}: write {} there", expected, token.describe(), expected))
            }
            None => self.error(format!("expected {}, found the end of the statement: add {}", expected, expected)),
        }
    }

    fn expect(&mut self, token: Token, expected: &str) -> Result<(), SyntaxError> {
        if self.peek() != Some(&token) {
            return self.unexpected(expected);
        }
        self.pos += 1;
        Ok(())
    }

    fn expr(&mut self, min_power: u8) -> Result<Expr, SyntaxError> {
        let mut left = self.prefix()?;
        loop {
            match self.peek() {
                Some(Token::Op(op)) => {
                    let op = *op;
                    let (left_power, right_power) = op.binding_power();
                    if left_power < min_power {
                        break;
                    }
                    self.pos += 1;
                    let right = self.expr(right_power)?;
                    left = Expr::Binary(op, Box::new(left), Box::new(right));
                }
                Some(Token::In | Token::NotIn) if COMPARISON_POWER >= min_power => {
                    let negated = self.peek() == Some(&Token::NotIn);
                    self.pos += 1;
                    let set = self.set()?;
                    left = self.membership(vec![left], set, negated)?;
                }
                _ => break,
            }
        }
        Ok(left)
    }

    fn prefix(&mut self) -> Result<Expr, SyntaxError> {
        match self.peek() {
            Some(Token::Forall | Token::Exists | Token::ExistsUnique | Token::NotExists | Token::Sum) => {
                self.quantifier()
            }
            Some(Token::Prod) => self.error("'∏' (a product) is not supported, Synalog has no product aggregate: for positive values, write 'Real.exp (∑ x, Real.log (P x))'"),
            Some(Token::Not) => {
                self.pos += 1;
                Ok(Expr::Not(Box::new(self.expr(NOT_POWER)?)))
            }
            Some(Token::Op(BinOp::Sub)) => {
                self.pos += 1;
                Ok(Expr::Neg(Box::new(self.expr(NEG_POWER)?)))
            }
            // A coercion changes no value here.
            Some(Token::Up) => {
                self.pos += 1;
                self.prefix()
            }
            Some(Token::If) => {
                self.pos += 1;
                let condition = self.expr(0)?;
                self.expect(Token::Then, "'then'")?;
                let then = self.expr(0)?;
                self.expect(Token::Else, "'else'")?;
                let otherwise = self.expr(0)?;
                Ok(Expr::Ite(Box::new(condition), Box::new(then), Box::new(otherwise)))
            }
            Some(Token::Bar) => self.enclosed(Token::Bar, "'|'", Func::Abs),
            Some(Token::LFloor) => self.enclosed(Token::RFloor, "'⌋'", Func::Floor),
            Some(Token::LCeil) => self.enclosed(Token::RCeil, "'⌉'", Func::Ceil),
            Some(Token::Sqrt) => {
                self.pos += 1;
                Ok(Expr::Call(Func::Sqrt, vec![self.prefix()?]))
            }
            _ => self.application(),
        }
    }

    /// `|x|`, `⌊x⌋`, `⌈x⌉`.
    fn enclosed(&mut self, close: Token, expected: &str, func: Func) -> Result<Expr, SyntaxError> {
        self.pos += 1;
        let inner = self.expr(0)?;
        self.expect(close, expected)?;
        Ok(Expr::Call(func, vec![inner]))
    }

    /// A quantifier or a sum, its binders and its body. A binder predicate
    /// becomes a premise of `∀` (`∀ x > 0, p` is `∀ x, x > 0 → p`), a
    /// conjunct of `∃`, `∃!` and `∄`, and bounds the summand of `∑`.
    fn quantifier(&mut self) -> Result<Expr, SyntaxError> {
        let token = self.peek().cloned();
        let symbol = match token {
            Some(Token::Forall) => "∀",
            Some(Token::Exists) => "∃",
            Some(Token::ExistsUnique) => "∃!",
            Some(Token::NotExists) => "∄",
            _ => "∑",
        };
        self.pos += 1;
        let (vars, condition) = self.binders(symbol)?;
        let body = if token == Some(Token::Sum) { self.expr(SUM_POWER)? } else { self.expr(0)? };
        Ok(match (token, condition) {
            (Some(Token::Forall), Some(condition)) => Expr::Forall(vars, Box::new(implies(condition, body))),
            (Some(Token::Forall), None) => Expr::Forall(vars, Box::new(body)),
            (Some(Token::Sum), Some(condition)) => {
                Expr::Sum(vars, Box::new(Expr::Where(Box::new(condition), Box::new(body))))
            }
            (Some(Token::Sum), None) => Expr::Sum(vars, Box::new(body)),
            (token, condition) => {
                let body = match condition {
                    Some(condition) => and(condition, body),
                    None => body,
                };
                match token {
                    Some(Token::Exists) => Expr::Exists(vars, Box::new(body)),
                    Some(Token::NotExists) => Expr::Not(Box::new(Expr::Exists(vars, Box::new(body)))),
                    _ => exists_unique(&vars, body),
                }
            }
        })
    }

    /// The variables a quantifier or sum binds, up to its comma, and the
    /// condition of a binder predicate (`∀ x > 0,`, `∃ x ∈ s,`) if there is
    /// one. Type ascriptions (`(x y : α)`, `x : α`) are accepted and ignored.
    fn binders(&mut self, symbol: &str) -> Result<(Vec<String>, Option<Expr>), SyntaxError> {
        let mut vars = Vec::new();
        loop {
            match self.peek() {
                Some(Token::Ident(name)) => {
                    vars.push(name.clone());
                    self.pos += 1;
                }
                Some(Token::LParen) => {
                    self.pos += 1;
                    while let Some(Token::Ident(name)) = self.peek() {
                        vars.push(name.clone());
                        self.pos += 1;
                    }
                    if self.peek() == Some(&Token::Colon) {
                        while !matches!(self.peek(), Some(Token::RParen) | None) {
                            self.pos += 1;
                        }
                    }
                    if self.peek() != Some(&Token::RParen) {
                        return self.unexpected("')'");
                    }
                    self.pos += 1;
                }
                Some(Token::Colon) => {
                    while !matches!(self.peek(), Some(Token::Comma) | None) {
                        self.pos += 1;
                    }
                }
                Some(Token::Op(op)) if op.is_comparison() && !vars.is_empty() => {
                    let op = *op;
                    self.pos += 1;
                    let bound = self.expr(COMPARISON_POWER + 1)?;
                    let condition = vars
                        .iter()
                        .map(|v| Expr::Binary(op, Box::new(name(v)), Box::new(bound.clone())))
                        .reduce(and);
                    self.expect(Token::Comma, "','")?;
                    return Ok((vars, condition));
                }
                Some(Token::In | Token::NotIn) if !vars.is_empty() => {
                    let negated = self.peek() == Some(&Token::NotIn);
                    self.pos += 1;
                    let set = self.set()?;
                    let mut parts = Vec::new();
                    for v in &vars {
                        parts.push(self.membership(vec![name(v)], set.clone(), negated)?);
                    }
                    self.expect(Token::Comma, "','")?;
                    return Ok((vars, parts.into_iter().reduce(and)));
                }
                Some(Token::Comma) => {
                    if vars.is_empty() {
                        return self.error(format!("'{}' binds no variable: name one after it ('{} x, …')", symbol, symbol));
                    }
                    self.pos += 1;
                    return Ok((vars, None));
                }
                _ => return self.unexpected("a variable, a binder predicate ('> 0', '∈ s') or ','"),
            }
        }
    }

    /// What follows `∈`: a predicate, maybe applied to its first arguments
    /// (`y ∈ P x` is `P x y`), or a set of values `{a, b}`.
    fn set(&mut self) -> Result<Set, SyntaxError> {
        if self.peek() == Some(&Token::LBrace) {
            self.pos += 1;
            let mut items = Vec::new();
            if self.peek() != Some(&Token::RBrace) {
                items.push(self.expr(COMPARISON_POWER + 1)?);
                while self.peek() == Some(&Token::Comma) {
                    self.pos += 1;
                    items.push(self.expr(COMPARISON_POWER + 1)?);
                }
            }
            self.expect(Token::RBrace, "',' or '}'")?;
            return Ok(Set::Items(items));
        }
        let offset = self.offset();
        match self.expr(COMPARISON_POWER + 1)? {
            Expr::App(name, args) => Ok(Set::Predicate(name, args)),
            _ => Err(SyntaxError {
                message: "what follows '∈' is a predicate or a set of values: write 'x ∈ P', 'y ∈ P x' or 'x ∈ {a, b}'"
                    .into(),
                offset,
            }),
        }
    }

    /// `items ∈ set`, or `∉` when `negated`: `x ∈ P` is `P x`, `(x, y) ∈ R`
    /// is `R x y`, `x ∈ {a, b}` is `x = a ∨ x = b`.
    fn membership(&self, items: Vec<Expr>, set: Set, negated: bool) -> Result<Expr, SyntaxError> {
        let formula = match set {
            Set::Predicate(pred, mut args) => {
                args.extend(items);
                Expr::App(pred, args)
            }
            Set::Items(values) => {
                let [item] = items.as_slice() else {
                    return self.error("a tuple belongs to a predicate ('(x, y) ∈ R'), not to a set of values: compare each of its values on its own");
                };
                values
                    .into_iter()
                    .map(|v| Expr::Binary(BinOp::Eq, Box::new(item.clone()), Box::new(v)))
                    .reduce(|a, b| Expr::Binary(BinOp::Or, Box::new(a), Box::new(b)))
                    .unwrap_or(Expr::Bool(false))
            }
        };
        Ok(if negated { Expr::Not(Box::new(formula)) } else { formula })
    }

    fn application(&mut self) -> Result<Expr, SyntaxError> {
        // Only a bare name takes arguments: `(P x y)` is already applied.
        let bare = matches!(self.peek(), Some(Token::Ident(_)));
        let head = self.atom()?;
        let Expr::App(name, _) = &head else {
            return Ok(head);
        };
        if !bare {
            return Ok(head);
        }
        let name = name.clone();
        let mut args = Vec::new();
        while matches!(
            self.peek(),
            Some(Token::Ident(_) | Token::Num(_) | Token::Str(_) | Token::LParen)
        ) {
            args.push(self.atom()?);
        }
        Ok(Expr::App(name, args))
    }

    fn atom(&mut self) -> Result<Expr, SyntaxError> {
        match self.peek().cloned() {
            Some(Token::Ident(name)) => {
                self.pos += 1;
                Ok(match name.as_str() {
                    "True" | "true" => Expr::Bool(true),
                    "False" | "false" => Expr::Bool(false),
                    _ => Expr::App(name, Vec::new()),
                })
            }
            Some(Token::Num(n)) => {
                self.pos += 1;
                Ok(Expr::Num(n))
            }
            Some(Token::Str(s)) => {
                self.pos += 1;
                Ok(Expr::Str(s))
            }
            Some(Token::LParen) => {
                self.pos += 1;
                let inner = self.expr(0)?;
                if self.peek() == Some(&Token::Comma) {
                    // A tuple, `(x, y) ∈ R`; anywhere else, the SQL-style call
                    // `P(x, y)`, never valid here.
                    let offset = self.offset();
                    let mut items = vec![inner];
                    while self.peek() == Some(&Token::Comma) {
                        self.pos += 1;
                        items.push(self.expr(0)?);
                    }
                    self.expect(Token::RParen, "')'")?;
                    if let Some(token @ (Token::In | Token::NotIn)) = self.peek().cloned() {
                        self.pos += 1;
                        let set = self.set()?;
                        return self.membership(items, set, token == Token::NotIn);
                    }
                    return Err(SyntaxError {
                        message: "arguments are separated by spaces, not commas: write 'P x y', not 'P(x, y)'"
                            .into(),
                        offset,
                    });
                }
                if self.peek() == Some(&Token::Colon) {
                    // A type ascription, `(x : ℝ)`: the type is not checked.
                    let mut depth = 0usize;
                    loop {
                        match self.peek() {
                            None => break,
                            Some(Token::RParen) if depth == 0 => break,
                            Some(Token::RParen) => depth -= 1,
                            Some(Token::LParen) => depth += 1,
                            _ => {}
                        }
                        self.pos += 1;
                    }
                }
                self.expect(Token::RParen, "')'")?;
                Ok(inner)
            }
            _ => self.unexpected("a formula"),
        }
    }
}

/// What a value is said to belong to, after `∈`.
#[derive(Clone)]
enum Set {
    Predicate(String, Vec<Expr>),
    Items(Vec<Expr>),
}

fn name(var: &str) -> Expr {
    Expr::App(var.to_string(), Vec::new())
}

fn and(left: Expr, right: Expr) -> Expr {
    Expr::Binary(BinOp::And, Box::new(left), Box::new(right))
}

fn implies(premise: Expr, conclusion: Expr) -> Expr {
    Expr::Binary(BinOp::Implies, Box::new(premise), Box::new(conclusion))
}

/// `∃! x y, p`: Lean's `∃! x, ∃! y, p`, each `∃! x, p` being
/// `∃ x, p ∧ ∀ x', p[x := x'] → x' = x`.
fn exists_unique(vars: &[String], body: Expr) -> Expr {
    vars.iter().rev().fold(body, |body, var| {
        let other = fresh(var, &body);
        let renamed = rename(&body, var, &other);
        let unique = Expr::Forall(
            vec![other.clone()],
            Box::new(implies(renamed, Expr::Binary(BinOp::Eq, Box::new(name(&other)), Box::new(name(var))))),
        );
        Expr::Exists(vec![var.clone()], Box::new(and(body, unique)))
    })
}

/// `var` primed enough times to name nothing `expr` names: the
/// Verus-proved `synalog_verified::notation::fresh_primes` counts the primes,
/// from those of the names that are `var` followed by primes only.
fn fresh(var: &str, expr: &Expr) -> String {
    let mut names = Vec::new();
    names_of(expr, &mut names);
    let taken: Vec<u64> = names
        .iter()
        .filter_map(|name| name.strip_prefix(var))
        .filter(|primes| !primes.is_empty() && primes.chars().all(|c| c == '\''))
        .map(|primes| primes.len() as u64)
        .collect();
    format!("{var}{}", "'".repeat(synalog_verified::notation::fresh_primes(&taken) as usize))
}

/// Every name `expr` binds or uses.
fn names_of<'a>(expr: &'a Expr, out: &mut Vec<&'a str>) {
    match expr {
        Expr::Forall(vars, body) | Expr::Exists(vars, body) | Expr::Sum(vars, body) => {
            out.extend(vars.iter().map(String::as_str));
            names_of(body, out);
        }
        Expr::Not(inner) | Expr::Neg(inner) => names_of(inner, out),
        Expr::Binary(_, left, right) | Expr::Where(left, right) => {
            names_of(left, out);
            names_of(right, out);
        }
        Expr::Ite(c, a, b) => {
            names_of(c, out);
            names_of(a, out);
            names_of(b, out);
        }
        Expr::App(name, args) => {
            out.push(name);
            args.iter().for_each(|a| names_of(a, out));
        }
        Expr::Call(_, args) => args.iter().for_each(|a| names_of(a, out)),
        Expr::Var(name) => out.push(name),
        Expr::Num(_) | Expr::Str(_) | Expr::Bool(_) => {}
    }
}

/// `expr` with its free occurrences of the name `from` renamed `to`.
fn rename(expr: &Expr, from: &str, to: &str) -> Expr {
    let go = |e: &Expr| Box::new(rename(e, from, to));
    match expr {
        Expr::Forall(vars, _) | Expr::Exists(vars, _) | Expr::Sum(vars, _) if vars.iter().any(|v| v == from) => {
            expr.clone()
        }
        Expr::Forall(vars, body) => Expr::Forall(vars.clone(), go(body)),
        Expr::Exists(vars, body) => Expr::Exists(vars.clone(), go(body)),
        Expr::Sum(vars, body) => Expr::Sum(vars.clone(), go(body)),
        Expr::Not(inner) => Expr::Not(go(inner)),
        Expr::Neg(inner) => Expr::Neg(go(inner)),
        Expr::Binary(op, left, right) => Expr::Binary(*op, go(left), go(right)),
        Expr::Where(condition, value) => Expr::Where(go(condition), go(value)),
        Expr::Ite(c, a, b) => Expr::Ite(go(c), go(a), go(b)),
        Expr::App(name, args) if name == from && args.is_empty() => Expr::App(to.to_string(), Vec::new()),
        Expr::App(name, args) => Expr::App(name.clone(), args.iter().map(|a| rename(a, from, to)).collect()),
        Expr::Call(func, args) => Expr::Call(*func, args.iter().map(|a| rename(a, from, to)).collect()),
        Expr::Var(_) | Expr::Num(_) | Expr::Str(_) | Expr::Bool(_) => expr.clone(),
    }
}

/// Parse an assertion statement.
pub fn parse(text: &str) -> Result<Expr, SyntaxError> {
    let tokens = tokenize(text)?;
    let mut parser = Parser {
        tokens,
        pos: 0,
        end: text.chars().count(),
    };
    let expr = parser.expr(0)?;
    if parser.peek().is_some() {
        return parser.unexpected(END);
    }
    Ok(expr)
}

#[cfg(test)]
mod tests {
    use super::*;

    fn name(n: &str) -> Expr {
        Expr::App(n.into(), vec![])
    }

    fn app(n: &str, args: &[&str]) -> Expr {
        Expr::App(n.into(), args.iter().map(|a| name(a)).collect())
    }

    fn bin(op: BinOp, l: Expr, r: Expr) -> Expr {
        Expr::Binary(op, Box::new(l), Box::new(r))
    }

    #[test]
    fn a_parenthesized_application_keeps_its_arguments() {
        assert_eq!(parse("(P x y)").unwrap(), app("P", &["x", "y"]));
        assert_eq!(parse("((P x y))").unwrap(), app("P", &["x", "y"]));
        assert_eq!(parse("P (x) (y)").unwrap(), app("P", &["x", "y"]));
    }

    #[test]
    fn test_implication_is_right_associative() {
        let expr = parse("∀ x y z, Ancestor x y → Ancestor y z → Ancestor x z").unwrap();
        let expected = Expr::Forall(
            vec!["x".into(), "y".into(), "z".into()],
            Box::new(bin(
                BinOp::Implies,
                app("Ancestor", &["x", "y"]),
                bin(BinOp::Implies, app("Ancestor", &["y", "z"]), app("Ancestor", &["x", "z"])),
            )),
        );
        assert_eq!(expr, expected);
    }

    #[test]
    fn test_ascii_spelling_is_the_same_statement() {
        let unicode = parse("∀ x, ¬ P x ∧ (Q x ∨ R x) ↔ ∃ y, S x y ∧ x ≠ y").unwrap();
        let ascii = parse("forall x, not P x /\\ (Q x \\/ R x) <-> exists y, S x y /\\ x != y").unwrap();
        assert_eq!(unicode, ascii);
    }

    #[test]
    fn test_and_binds_tighter_than_or_and_implies() {
        let expr = parse("A ∧ B ∨ C → D").unwrap();
        let expected = bin(
            BinOp::Implies,
            bin(BinOp::Or, bin(BinOp::And, name("A"), name("B")), name("C")),
            name("D"),
        );
        assert_eq!(expr, expected);
    }

    #[test]
    fn test_not_reaches_over_a_comparison_only() {
        let expr = parse("¬ x = y ∧ P x").unwrap();
        let expected = bin(
            BinOp::And,
            Expr::Not(Box::new(bin(BinOp::Eq, name("x"), name("y")))),
            app("P", &["x"]),
        );
        assert_eq!(expr, expected);
    }

    #[test]
    fn test_sum_body_stops_before_a_comparison() {
        // As in Mathlib: `∑ h, f h = 1` is `(∑ h, f h) = 1`.
        let expr = parse("∀ e, ∑ h, Posterior h e = 1").unwrap();
        let expected = Expr::Forall(
            vec!["e".into()],
            Box::new(bin(
                BinOp::Eq,
                Expr::Sum(vec!["h".into()], Box::new(app("Posterior", &["h", "e"]))),
                Expr::Num("1".into()),
            )),
        );
        assert_eq!(expr, expected);
    }

    #[test]
    fn test_sum_body_includes_a_product() {
        let expr = parse("sum h, Prior h * Likelihood h e").unwrap();
        let expected = Expr::Sum(
            vec!["h".into()],
            Box::new(bin(BinOp::Mul, app("Prior", &["h"]), app("Likelihood", &["h", "e"]))),
        );
        assert_eq!(expr, expected);
    }

    #[test]
    fn test_arithmetic_precedence() {
        let expr = parse("P h e = J h e / E e + 1").unwrap();
        let expected = bin(
            BinOp::Eq,
            app("P", &["h", "e"]),
            bin(
                BinOp::Add,
                bin(BinOp::Div, app("J", &["h", "e"]), app("E", &["e"])),
                Expr::Num("1".into()),
            ),
        );
        assert_eq!(expr, expected);
    }

    #[test]
    fn test_literals_and_parenthesised_arguments() {
        let expr = parse("Likelihood \"sick\" (x) 0.95").unwrap();
        let expected = Expr::App(
            "Likelihood".into(),
            vec![Expr::Str("sick".into()), name("x"), Expr::Num("0.95".into())],
        );
        assert_eq!(expr, expected);
    }

    #[test]
    fn test_type_ascriptions_are_ignored() {
        let plain = parse("∀ x y, P x y").unwrap();
        assert_eq!(parse("∀ (x y : String), P x y").unwrap(), plain);
        assert_eq!(parse("∀ x y : String, P x y").unwrap(), plain);
        assert_eq!(parse("∀ (x : α) (y : β), P x y").unwrap(), plain);
    }

    #[test]
    fn test_syntax_errors_say_where() {
        let err = parse("∀ x, P x →").unwrap_err();
        assert_eq!(err.offset, 10);
        assert!(err.message.contains("end of the statement"), "{}", err.message);

        let err = parse("∀ x, (P x").unwrap_err();
        assert!(err.message.contains("expected ')'"), "{}", err.message);

        let err = parse("P x ; Q x").unwrap_err();
        assert_eq!(err.offset, 4);

        let err = parse("∀ x y, P(x, y) → Q x").unwrap_err();
        assert_eq!(err.offset, 10);
        assert!(err.message.contains("not 'P(x, y)'"), "{}", err.message);

        let err = parse("P x Q y )").unwrap_err();
        assert!(err.message.contains("end of the statement"), "{}", err.message);

        let err = parse("∏ x, P x = 1").unwrap_err();
        assert!(err.message.contains("no product aggregate"), "{}", err.message);

        let err = parse("∀ x, x ∈ 3").unwrap_err();
        assert!(err.message.contains("follows '∈'"), "{}", err.message);
    }

    fn eq(l: Expr, r: Expr) -> Expr {
        bin(BinOp::Eq, l, r)
    }

    #[test]
    fn exists_unique_is_existence_and_uniqueness() {
        // ∃! y, P x y  is  ∃ y, P x y ∧ ∀ y', P x y' → y' = y
        let expected = Expr::Exists(
            vec!["y".into()],
            Box::new(bin(
                BinOp::And,
                app("P", &["x", "y"]),
                Expr::Forall(
                    vec!["y'".into()],
                    Box::new(bin(BinOp::Implies, app("P", &["x", "y'"]), eq(name("y'"), name("y")))),
                ),
            )),
        );
        assert_eq!(parse("∃! y, P x y").unwrap(), expected);
        assert_eq!(parse("exists! y, P x y").unwrap(), expected);
        // The primed name is fresh: `y'` is taken, so `y''`.
        let Expr::Exists(_, body) = parse("∃! y, P y y'").unwrap() else { panic!() };
        assert!(format!("{body:?}").contains("\"y''\""));
        // A variable a nested quantifier rebinds is left alone.
        let Expr::Exists(_, body) = parse("∃! y, P y ∧ ∀ y, Q y").unwrap() else { panic!() };
        assert!(format!("{body:?}").contains("Forall([\"y\"], App(\"Q\", [App(\"y\", [])]))"));
    }

    #[test]
    fn negated_existence_and_binder_predicates() {
        assert_eq!(
            parse("∄ x, P x").unwrap(),
            Expr::Not(Box::new(Expr::Exists(vec!["x".into()], Box::new(app("P", &["x"])))))
        );
        assert_eq!(
            parse("∀ x > 0, P x").unwrap(),
            Expr::Forall(
                vec!["x".into()],
                Box::new(bin(BinOp::Implies, bin(BinOp::Gt, name("x"), Expr::Num("0".into())), app("P", &["x"])))
            )
        );
        assert_eq!(
            parse("∃ x ∈ S, P x").unwrap(),
            Expr::Exists(vec!["x".into()], Box::new(bin(BinOp::And, app("S", &["x"]), app("P", &["x"]))))
        );
        assert_eq!(
            parse("∑ h ∈ S, P h").unwrap(),
            Expr::Sum(vec!["h".into()], Box::new(Expr::Where(Box::new(app("S", &["h"])), Box::new(app("P", &["h"])))))
        );
    }

    #[test]
    fn membership_is_application() {
        assert_eq!(parse("x ∈ P").unwrap(), app("P", &["x"]));
        assert_eq!(parse("y ∈ P x").unwrap(), app("P", &["x", "y"]));
        assert_eq!(parse("(x, y) ∈ R").unwrap(), app("R", &["x", "y"]));
        assert_eq!(parse("x ∉ P").unwrap(), Expr::Not(Box::new(app("P", &["x"]))));
        assert_eq!(
            parse("x ∈ {1, 2}").unwrap(),
            bin(
                BinOp::Or,
                eq(name("x"), Expr::Num("1".into())),
                eq(name("x"), Expr::Num("2".into()))
            )
        );
        assert_eq!(parse("x ∈ {}").unwrap(), Expr::Bool(false));
        // `∈` binds as a comparison: tighter than `∧`.
        assert_eq!(parse("x ∈ P ∧ Q x").unwrap(), bin(BinOp::And, app("P", &["x"]), app("Q", &["x"])));
    }

    #[test]
    fn values_take_leans_notation() {
        let num = |n: &str| Expr::Num(n.into());
        assert_eq!(parse("x % 2").unwrap(), bin(BinOp::Mod, name("x"), num("2")));
        // `^` is right-associative and above unary minus.
        assert_eq!(
            parse("-x ^ 2 ^ 3").unwrap(),
            Expr::Neg(Box::new(bin(BinOp::Pow, name("x"), bin(BinOp::Pow, num("2"), num("3")))))
        );
        assert_eq!(parse("|x - y|").unwrap(), Expr::Call(Func::Abs, vec![bin(BinOp::Sub, name("x"), name("y"))]));
        assert_eq!(parse("⌊x⌋").unwrap(), Expr::Call(Func::Floor, vec![name("x")]));
        assert_eq!(parse("⌈x⌉").unwrap(), Expr::Call(Func::Ceil, vec![name("x")]));
        assert_eq!(parse("√x").unwrap(), Expr::Call(Func::Sqrt, vec![name("x")]));
        // `max a b` and `Real.exp x` stay applications: the translator knows
        // whether the name is a function or a bound variable.
        assert_eq!(parse("max a b").unwrap(), app("max", &["a", "b"]));
        assert_eq!(parse("Real.exp x").unwrap(), app("Real.exp", &["x"]));
        assert_eq!(parse("1e-9").unwrap(), num("1e-9"));
        assert_eq!(parse("2.5E3").unwrap(), num("2.5E3"));
        assert_eq!(
            parse("if x > 0 then x else 0").unwrap(),
            Expr::Ite(Box::new(bin(BinOp::Gt, name("x"), num("0"))), Box::new(name("x")), Box::new(num("0")))
        );
        assert_eq!(parse("True").unwrap(), Expr::Bool(true));
        assert_eq!(parse("false").unwrap(), Expr::Bool(false));
        // Coercions and type ascriptions change nothing.
        assert_eq!(parse("(↑x : ℝ) ≥ 0").unwrap(), bin(BinOp::Ge, name("x"), num("0")));
        // Lean's `Bool` operators.
        assert_eq!(
            parse("!P x && Q x || R x").unwrap(),
            bin(
                BinOp::Or,
                bin(BinOp::And, Expr::Not(Box::new(app("P", &["x"]))), app("Q", &["x"])),
                app("R", &["x"])
            )
        );
    }
}
