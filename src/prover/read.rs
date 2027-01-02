// License Apache 2.0: (c) 2025-2026 Yoan Sallami (Synalinks Team)

//! What a proof can follow of a program: rules that read tables and
//! predicates, compare values, compute with integers, negate and aggregate.
//! Read from the compiler's own rule structures, after the predicates it
//! inlines, so the formula says what the query does.
//!
//! Every value belongs to a class, the values it is compared, joined or
//! gathered with, and a class has a [`Kind`]. A class that holds columns of
//! tables makes the proof assume something of them ([`Program::assuming`]).

use std::collections::{BTreeMap, BTreeSet, HashMap};

use super::step::OneStep;
use super::Dialect;
use crate::compiler::numbers::{numbers_of, Number, Numbers};
use crate::compiler::universe::SynalogProgram;
use crate::parser::{Json, JsonObject};

/// What the values of a class are.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Kind {
    /// Only compared with each other.
    Any,
    /// Compared with a number, never computed with: maybe decimals.
    Number,
    /// Computed with, so integers: what floats give depends on rounding.
    Integer,
    Text,
    Bool,
}

pub type Class = usize;

#[derive(Debug)]
pub enum Term {
    Var(String),
    Null,
    Number(String, Class),
    Text(String, Class),
    Truth(Box<Cond>),
    /// `+`, `-` or `*`, of integers.
    Arithmetic(char, Box<Term>, Box<Term>),
    /// `ToInt64` of a value of a class.
    ToInteger(Box<Term>, Class),
    If(Box<Cond>, Box<Term>, Box<Term>),
}

#[derive(Debug)]
pub enum Cond {
    /// The operator, the class compared.
    Compare(&'static str, Class, Term, Term),
    IsNull(Term),
    Bool(bool),
    /// A boolean value, as a condition.
    Holds(Term),
    And(Box<Cond>, Box<Cond>),
    Or(Box<Cond>, Box<Cond>),
    Not(Box<Cond>),
    /// `~(...)`: the rule has no row.
    Nothing(Box<Rule>),
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Aggregate {
    Sum,
    Min,
    Max,
    /// Of the distinct values.
    Count,
}

#[derive(Debug, Default)]
pub struct Rule {
    /// The predicates read: the variable of each column.
    pub reads: Vec<(String, Vec<(String, String)>)>,
    /// `x in [...]`: a variable and the values it takes.
    pub lists: Vec<(String, Vec<Term>)>,
    pub conditions: Vec<Cond>,
    pub columns: Vec<(String, Term)>,
    pub aggregates: Vec<(String, Aggregate, Term)>,
    /// Rows with the same columns are one row.
    pub grouped: bool,
}

/// The rules an assertion's counterexamples depend on.
#[derive(Default)]
pub struct Program {
    pub dialect: Dialect,
    pub rules: BTreeMap<String, Vec<Rule>>,
    /// The tables read, whose rows are unknown, with the columns read.
    pub tables: BTreeMap<String, BTreeSet<String>>,
    /// Those among them that hold the rows of a step of a recursion, which
    /// its rules give and no database stores.
    pub unknown: BTreeSet<String>,
    columns: HashMap<(String, String), Class>,
    parents: Vec<Class>,
    kinds: Vec<Kind>,
    /// The classes some of whose values are computed, not a column as it is:
    /// a computed text loses its column's collation.
    computed: BTreeSet<Class>,
    /// The classes some of whose values are compared, or the greatest of them
    /// taken, as an engine does: the compiler did not know which numbers they
    /// are, and wrote nothing for a NaN.
    numbers_unknown: BTreeSet<Class>,
    /// The classes some of whose values are compared: their type and their
    /// collation then matter. Those only grouped by are not compared with
    /// anything the statement says.
    compared: BTreeSet<Class>,
    /// The tables' columns declared without a null.
    pub required: BTreeSet<(String, String)>,
}

/// What a proof takes for granted of columns of tables.
#[derive(Debug, Clone, PartialEq)]
pub struct Assumed {
    pub said: String,
    /// What the columns hold: "integer", "number", "text", "boolean" or, of
    /// values only compared, "value"; "required" of one declared without a null.
    pub kind: &'static str,
    /// Tables and columns, all of one type.
    pub columns: Vec<(String, String)>,
}

type Result<T> = std::result::Result<T, String>;

impl Program {
    pub fn class_of(&self, mut class: Class) -> Class {
        while self.parents[class] != class {
            class = self.parents[class];
        }
        class
    }

    pub fn kind(&self, class: Class) -> Kind {
        self.kinds[self.class_of(class)]
    }

    pub fn column(&self, predicate: &str, column: &str) -> Option<Class> {
        self.columns.get(&(predicate.to_string(), column.to_string())).copied()
    }

    /// What the columns of the tables must hold for the formula to describe
    /// the queries: engines convert values of different types to compare
    /// them, each in its own way.
    pub fn assuming(&self) -> Vec<Assumed> {
        let mut held: BTreeMap<Class, Vec<(String, String)>> = BTreeMap::new();
        for (table, columns) in self.tables.iter().filter(|(table, _)| !self.unknown.contains(*table)) {
            for column in columns {
                if let Some(class) = self.column(table, column) {
                    held.entry(self.class_of(class)).or_default().push((table.clone(), column.clone()));
                }
            }
        }
        let mut assuming: Vec<Assumed> = held
            .into_iter()
            .filter_map(|(class, columns)| {
                let (verb, one_type) = if columns.len() == 1 { ("holds", "") } else { ("hold", " of one type") };
                // A NaN matters to a comparison alone.
                let has = |classes: &BTreeSet<Class>| classes.iter().any(|c| self.class_of(*c) == class);
                let apart = self.dialect.nan_apart
                    && matches!(self.kinds[class], Kind::Any | Kind::Number)
                    && has(&self.numbers_unknown);
                let what = match self.kinds[class] {
                    Kind::Any if columns.len() > 1 => "values of one type and collation".to_string(),
                    Kind::Any if has(&self.computed) || has(&self.compared) => "values without a collation".to_string(),
                    Kind::Any => return None,
                    Kind::Number => format!("numbers{one_type}"),
                    Kind::Integer => "64-bit integers".to_string(),
                    Kind::Text => "text without a collation".to_string(),
                    Kind::Bool => "booleans".to_string(),
                };
                let what = if apart { format!("{what}, no floats") } else { what };
                let names: Vec<String> = columns.iter().map(|(table, column)| format!("{table}.{column}")).collect();
                let said = format!("{} {verb} {what}", names.join(" and "));
                Some(Assumed { said, kind: self.kinds[class].name(), columns })
            })
            .collect();
        assuming.extend(self.required.iter().map(|(table, column)| Assumed {
            said: format!("{table}.{column} is never null"),
            kind: "required",
            columns: vec![(table.clone(), column.clone())],
        }));
        assuming.sort_by(|a, b| a.said.cmp(&b.said));
        assuming
    }

    fn fresh(&mut self, kind: Kind) -> Class {
        self.parents.push(self.parents.len());
        self.kinds.push(kind);
        self.parents.len() - 1
    }

    fn column_class(&mut self, predicate: &str, column: &str) -> Class {
        if let Some(class) = self.column(predicate, column) {
            return class;
        }
        let class = self.fresh(Kind::Any);
        self.columns.insert((predicate.to_string(), column.to_string()), class);
        class
    }

    fn unify(&mut self, a: Class, b: Class) -> Result<()> {
        let (a, b) = (self.class_of(a), self.class_of(b));
        let kind = match (self.kinds[a], self.kinds[b]) {
            (x, y) if x == y => x,
            (Kind::Any, x) | (x, Kind::Any) => x,
            (Kind::Number, Kind::Integer) | (Kind::Integer, Kind::Number) => Kind::Integer,
            (x, y) => {
                return Err(format!(
                    "a {} is compared with a {}, which engines do each in their own way: convert one of them",
                    x.name(),
                    y.name()
                ))
            }
        };
        self.parents[b] = a;
        self.kinds[a] = kind;
        Ok(())
    }

    fn require(&mut self, class: Class, kind: Kind) -> Result<()> {
        let of_kind = self.fresh(kind);
        self.unify(class, of_kind)
    }
}

impl Kind {
    fn name(self) -> &'static str {
        match self {
            Kind::Any => "value",
            Kind::Number => "number",
            Kind::Integer => "integer",
            Kind::Text => "text",
            Kind::Bool => "boolean",
        }
    }
}

/// Read `predicates` and everything they depend on, or say what of it a proof
/// cannot follow. No predicate may be recursive: `program` then has a `step`
/// of the recursions of `written`.
pub fn read(program: &SynalogProgram, step: Option<(&OneStep, &SynalogProgram)>, predicates: &[&str]) -> Result<Program> {
    let unknown = step.map(|(step, _)| step.tables.keys().cloned().collect()).unwrap_or_default();
    let read = Program { dialect: Dialect::of(program.engine()), unknown, ..Program::default() };
    let mut reader = Reader { program, step, read };
    for predicate in predicates {
        reader.predicate(predicate)?;
    }
    Ok(reader.read)
}

/// The variables in scope.
#[derive(Default, Clone)]
struct Scope {
    classes: HashMap<String, Class>,
    /// Which numbers they are, as the compiler knows it.
    numbers: HashMap<String, Numbers>,
}

struct Reader<'a> {
    program: &'a SynalogProgram,
    step: Option<(&'a OneStep, &'a SynalogProgram)>,
    read: Program,
}

impl Reader<'_> {
    fn predicate(&mut self, name: &str) -> Result<()> {
        if self.read.rules.contains_key(name) {
            return Ok(());
        }
        if self.program.annotations.limit_of(name).is_some() {
            return Err(format!(
                "which rows @Limit({name}) keeps is not followed: state the property of a predicate without it"
            ));
        }
        self.read.rules.insert(name.to_string(), Vec::new());
        for rule in self.program.get_predicate_rules(name) {
            let rule = self.rule(&rule, &Scope::default(), Some(name))?;
            self.read.rules.get_mut(name).unwrap().push(rule);
        }
        Ok(())
    }

    /// Read one rule of `predicate`, or what a negation holds, `outer` then
    /// giving the variables of the rule around it.
    fn rule(&mut self, rule: &Json, outer: &Scope, predicate: Option<&str>) -> Result<Rule> {
        let program = self.program;
        let vocabulary = outer.classes.keys().map(|v| (v.clone(), String::new())).collect();
        let mut s = program
            .rule_structure(rule, predicate.is_none().then_some(&vocabulary), None, predicate.is_none())
            .map_err(|e| e.to_string())?;
        *program.allocator.borrow_mut() = std::mem::take(&mut s.allocator);

        let mut read = Rule { grouped: !s.distinct_vars.is_empty(), ..Rule::default() };
        let mut scope = outer.clone();
        for (alias, source) in &s.tables {
            let mut columns = Vec::new();
            for ((table, column), var) in &s.vars_map {
                if table != alias {
                    continue;
                }
                if column == "*" {
                    return Err(format!(
                        "a rule reads the rest of a row of '{source}' ('..'): name the columns it needs instead"
                    ));
                }
                scope.classes.insert(var.clone(), self.read.column_class(source, column));
                if let Some(number) = self.column_numbers(source, column) {
                    scope.numbers.insert(var.clone(), number);
                }
                columns.push((column.clone(), var.clone()));
            }
            if program.defined_predicates().contains(source) {
                self.predicate(source)?;
            } else {
                self.read
                    .tables
                    .entry(source.clone())
                    .or_default()
                    .extend(columns.iter().map(|(column, _)| column.clone()));
                let named = columns.iter().map(|(column, _)| (source.clone(), column.clone()));
                self.read.required.extend(named.filter(|column| program.required_columns.contains(column)));
                // What a step holds is what the rules give: of the same types.
                if let Some(given) = self.step.and_then(|(step, _)| step.tables.get(source)) {
                    self.predicate(given)?;
                    for (column, _) in &columns {
                        let (held, given) = (self.read.column_class(source, column), self.read.column_class(given, column));
                        self.read.unify(held, given)?;
                    }
                }
            }
            read.reads.push((source.clone(), columns));
        }
        for (element, list) in &s.unnestings {
            let items = literal(list).and_then(|l| l.get("the_list")).and_then(|l| l.as_object().get("element"));
            let Some(items) = items else {
                return Err("a rule reads the elements of a list it computes: only a list written out, \
                            'x in [1, 2]', is followed; read the values from a predicate instead"
                    .to_string());
            };
            let class = self.read.fresh(Kind::Any);
            let whole = self.numbers_of(list, &scope) == Some(Numbers::Of(Number::Int));
            let mut values = Vec::new();
            for item in items.as_array() {
                // MySQL reads a list's numbers as floats, but whole ones alone.
                let number = literal(item).and_then(|l| l.get("the_number")).map(|n| n.as_object()["number"].as_str());
                if !whole && number.is_some_and(|n| n.parse::<i64>().is_ok_and(|n| n.abs() > super::encode::EXACT_IN_DOUBLE)) {
                    return Err("a list holds a whole number that a float does not keep: compare with it instead".to_string());
                }
                let (value, item_class) = self.term(item, &scope)?;
                self.read.unify(class, item_class)?;
                values.push(value);
            }
            scope.classes.insert(element.clone(), class);
            if let Some(number) = self.numbers_of(list, &scope) {
                scope.numbers.insert(element.clone(), number);
            }
            read.lists.push((element.clone(), values));
        }
        for constraint in &s.constraints {
            read.conditions.push(self.condition(constraint, &scope)?);
        }
        // What a negation gives is whether it has a row.
        let Some(predicate) = predicate else { return Ok(read) };
        for (column, expression) in &s.select {
            let class = self.read.column_class(predicate, column);
            if s.aggregated_fields.contains(column) {
                let (aggregate, value, value_class) = self.aggregate(expression, &scope)?;
                self.read.unify(class, value_class)?;
                read.aggregates.push((column.clone(), aggregate, value));
            } else {
                let (value, value_class) = self.term(expression, &scope)?;
                self.read.unify(class, value_class)?;
                read.columns.push((column.clone(), value));
            }
        }
        if !read.aggregates.is_empty() && read.columns.is_empty() && self.step.is_some_and(|(step, _)| step.tables.values().any(|p| p == predicate)) {
            // Its first step has no row where it reads the recursion, or one.
            return Err(format!(
                "'{predicate}' is recursive and aggregates all its rows into one, which a proof does not follow: \
                 give it a key, or aggregate in a predicate outside the recursion"
            ));
        }
        if !read.aggregates.is_empty() && read.grouped == read.columns.is_empty() {
            return Err(format!(
                "'{predicate}' aggregates rows its key already tells apart: remove 'distinct' or its aggregates"
            ));
        }
        Ok(read)
    }

    /// An aggregate, the value it takes of each row, and its result's class.
    fn aggregate(&mut self, expression: &Json, scope: &Scope) -> Result<(Aggregate, Term, Class)> {
        if let Some((name, arguments)) = call(expression) {
            let aggregate = match name {
                "Agg+" | "Sum" => Some(Aggregate::Sum),
                "Min" => Some(Aggregate::Min),
                "Max" => Some(Aggregate::Max),
                "Count" => Some(Aggregate::Count),
                _ => None,
            };
            if let (Some(aggregate), [argument]) = (aggregate, arguments.as_slice()) {
                let (value, class) = self.term(argument, scope)?;
                if aggregate == Aggregate::Sum {
                    self.read.require(class, Kind::Integer)?;
                }
                if aggregate == Aggregate::Count {
                    return Ok((aggregate, value, self.read.fresh(Kind::Integer)));
                }
                self.read.computed.insert(class);
                if self.numbers_of(argument, &scope).is_none() {
                    self.read.numbers_unknown.insert(class);
                }
                return Ok((aggregate, value, class));
            }
        }
        Err(format!(
            "{} is not followed: only the aggregates '+=', 'Sum=', 'Min=', 'Max=' and 'Count=' are; \
             state the property of the rows it aggregates",
            written(expression)
        ))
    }

    /// As the compiler knows them: of a recursion, in the program it compiles.
    fn column_numbers(&self, predicate: &str, column: &str) -> Option<Numbers> {
        match self.step {
            Some((step, written)) => written.column_numbers(step.written(predicate), column),
            None => self.program.column_numbers(predicate, column),
        }
    }

    fn numbers_of(&self, e: &Json, scope: &Scope) -> Option<Numbers> {
        numbers_of(e, &scope.numbers, &|predicate, column| self.column_numbers(predicate, column))
    }

    fn term(&mut self, e: &Json, scope: &Scope) -> Result<(Term, Class)> {
        if let Some(var) = e.as_object().get("variable") {
            let name = var.as_object()["var_name"].as_var_name();
            if let Some(class) = scope.classes.get(&name) {
                return Ok((Term::Var(name), *class));
            }
        }
        if let Some(literal) = literal(e) {
            if let Some(number) = literal.get("the_number") {
                let number = number.as_object()["number"].as_str();
                if number.parse::<i64>().is_err() {
                    return Err(format!(
                        "the number {number} is not a 64-bit integer, and only comparisons with one are followed: \
                         compute in integers (cents, not euros)"
                    ));
                }
                return Ok(self.number(number));
            }
            if let Some(text) = literal.get("the_string") {
                let class = self.read.fresh(Kind::Text);
                return Ok((Term::Text(text.as_object()["the_string"].as_str().to_string(), class), class));
            }
            if literal.contains_key("the_null") {
                return Ok((Term::Null, self.read.fresh(Kind::Any)));
            }
        }
        if let Some(implication) = e.as_object().get("implication") {
            let implication = implication.as_object();
            let (mut value, class) = self.term(&implication["otherwise"], scope)?;
            self.read.computed.insert(class);
            for branch in implication["if_then"].as_array().iter().rev() {
                let branch = branch.as_object();
                let condition = self.condition(&branch["condition"], scope)?;
                let (then, then_class) = self.term(&branch["consequence"], scope)?;
                self.read.unify(class, then_class)?;
                value = Term::If(Box::new(condition), Box::new(then), Box::new(value));
            }
            return Ok((value, class));
        }
        if let Some((name, arguments)) = call(e) {
            match (name, arguments.as_slice()) {
                ("ValueOfUnnested", [value]) | ("MagicalEntangle", [value, _]) => return self.term(value, scope),
                ("+" | "-" | "*", [left, right]) => {
                    let (left, class) = self.integer(left, scope)?;
                    let (right, right_class) = self.integer(right, scope)?;
                    self.read.unify(class, right_class)?;
                    let operator = name.chars().next().unwrap();
                    return Ok((Term::Arithmetic(operator, Box::new(left), Box::new(right)), class));
                }
                ("-", [value]) => {
                    let (value, class) = self.integer(value, scope)?;
                    let zero = Term::Number("0".to_string(), class);
                    return Ok((Term::Arithmetic('-', Box::new(zero), Box::new(value)), class));
                }
                ("ToInt64", [value]) => {
                    let (value, class) = self.term(value, scope)?;
                    return Ok((Term::ToInteger(Box::new(value), class), self.read.fresh(Kind::Integer)));
                }
                ("Abs", [value]) => {
                    let (inner, class) = self.integer(value, scope)?;
                    let (again, _) = self.integer(value, scope)?;
                    let (tested, _) = self.integer(value, scope)?;
                    let zero = || Term::Number("0".to_string(), class);
                    let negative = Cond::Compare("<", class, tested, zero());
                    let opposite = Term::Arithmetic('-', Box::new(zero()), Box::new(again));
                    return Ok((Term::If(Box::new(negative), Box::new(opposite), Box::new(inner)), class));
                }
                ("Ifnull", [value, otherwise]) => {
                    let (tested, class) = self.term(value, scope)?;
                    let (value, _) = self.term(value, scope)?;
                    let (otherwise, otherwise_class) = self.term(otherwise, scope)?;
                    self.read.unify(class, otherwise_class)?;
                    self.read.computed.insert(class);
                    let null = Box::new(Cond::IsNull(tested));
                    return Ok((Term::If(null, Box::new(otherwise), Box::new(value)), class));
                }
                _ => {}
            }
        }
        // A condition as a value (`big: x > 10`).
        let condition = self.condition_of_values(e, scope)?.ok_or_else(|| {
            format!(
                "{} is not followed: only comparisons and integer arithmetic (+, -, *) are; \
                 state the property of the rows before it, or compute it in a table",
                written(e)
            )
        })?;
        Ok((Term::Truth(Box::new(condition)), self.read.fresh(Kind::Bool)))
    }

    fn number(&mut self, number: &str) -> (Term, Class) {
        let class = self.read.fresh(Kind::Number);
        (Term::Number(number.to_string(), class), class)
    }

    /// A side of a comparison: a value, or any number written out.
    fn side(&mut self, e: &Json, scope: &Scope) -> Result<(Term, Class)> {
        match literal(e).and_then(|l| l.get("the_number")) {
            Some(number) => Ok(self.number(number.as_object()["number"].as_str())),
            None => self.term(e, scope),
        }
    }

    fn integer(&mut self, e: &Json, scope: &Scope) -> Result<(Term, Class)> {
        let (term, class) = self.term(e, scope)?;
        self.read.require(class, Kind::Integer)?;
        Ok((term, class))
    }

    fn condition(&mut self, e: &Json, scope: &Scope) -> Result<Cond> {
        if let Some(condition) = self.condition_of_values(e, scope)? {
            return Ok(condition);
        }
        let (value, class) = self.term(e, scope)?;
        self.read.require(class, Kind::Bool)?;
        Ok(Cond::Holds(value))
    }

    /// `e` as a condition, or None when it is not written as one.
    fn condition_of_values(&mut self, e: &Json, scope: &Scope) -> Result<Option<Cond>> {
        if let Some(truth) = literal(e).and_then(|l| l.get("the_bool")) {
            let truth = truth.as_object().get("the_bool").unwrap_or(truth);
            return Ok(Some(Cond::Bool(truth.as_str() == "true")));
        }
        let Some((name, arguments)) = call(e) else { return Ok(None) };
        Ok(Some(match (name, arguments.as_slice()) {
            ("IsNull", [value]) => match value.as_object().get("combine") {
                Some(negated) if is_negation(negated) => Cond::Nothing(Box::new(self.rule(negated, scope, None)?)),
                Some(_) => return Ok(None),
                None => Cond::IsNull(self.term(value, scope)?.0),
            },
            ("is", [value, null]) if is_null(null) => Cond::IsNull(self.term(value, scope)?.0),
            ("is not", [value, null]) if is_null(null) => {
                Cond::Not(Box::new(Cond::IsNull(self.term(value, scope)?.0)))
            }
            ("!", [value]) => Cond::Not(Box::new(self.condition(value, scope)?)),
            ("Constraint", [value]) => self.condition(value, scope)?,
            ("&&", [left, right]) => {
                Cond::And(Box::new(self.condition(left, scope)?), Box::new(self.condition(right, scope)?))
            }
            ("||", [left, right]) => {
                Cond::Or(Box::new(self.condition(left, scope)?), Box::new(self.condition(right, scope)?))
            }
            (operator, [left, right]) => {
                let Some(operator) = ["==", "!=", "<", "<=", ">", ">="].into_iter().find(|o| *o == operator) else {
                    return Ok(None);
                };
                // As the compiler does (`compared_with_nan`).
                let numbers = [left, right].map(|e| self.numbers_of(e, &scope));
                let known = numbers.iter().all(Option::is_some) || numbers.contains(&Some(Numbers::Of(Number::Float)));
                let (left, class) = self.side(left, scope)?;
                let (right, right_class) = self.side(right, scope)?;
                self.read.unify(class, right_class)?;
                self.read.compared.insert(class);
                if !known {
                    self.read.numbers_unknown.insert(class);
                }
                Cond::Compare(operator, class, left, right)
            }
            _ => return Ok(None),
        }))
    }
}

/// The function `e` calls, with its arguments.
fn call(e: &Json) -> Option<(&str, Vec<&Json>)> {
    let call = e.as_object().get("call")?.as_object();
    let arguments = call["record"].as_object()["field_value"]
        .as_array()
        .iter()
        .map(|argument| argument.as_object()["value"].as_object().get("expression"))
        .collect::<Option<_>>()?;
    Some((call["predicate_name"].as_str(), arguments))
}

fn literal(e: &Json) -> Option<&JsonObject> {
    e.as_object().get("literal").map(|l| l.as_object())
}

fn is_null(e: &Json) -> bool {
    literal(e).is_some_and(|l| l.contains_key("the_null"))
}

/// Whether a combine is what the parser writes for `~(...)`: `Min= 1`, null
/// when the body has no row.
fn is_negation(combine: &Json) -> bool {
    let fields = combine.as_object()["head"].as_object()["record"].as_object()["field_value"].as_array();
    let [field] = fields.as_slice() else { return false };
    let Some(aggregation) = field.as_object()["value"].as_object().get("aggregation") else { return false };
    let Some(("Min", arguments)) = aggregation.as_object().get("expression").and_then(call) else { return false };
    matches!(arguments.as_slice(), [one] if literal(one).is_some_and(|l| l.contains_key("the_number")))
}

/// An expression as its rule wrote it, for messages.
fn written(e: &Json) -> String {
    match e.as_object().get("expression_heritage") {
        Some(text) => format!("'{}'", text.as_str().trim()),
        None => match call(e) {
            Some((name, _)) => format!("'{name}'"),
            None => "a value".to_string(),
        },
    }
}
