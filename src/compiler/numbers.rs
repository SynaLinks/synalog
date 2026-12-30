// License Apache 2.0: (c) 2025-2026 Yoan Sallami (Synalinks Team)

//! Which numbers a value holds. Type inference knows a number; the engines
//! tell whole ones from floats, and two of them differ on floats: a NaN is
//! not equal to itself on Trino and ClickHouse, where it is on the others,
//! which take it for the greatest number. What is not known is `None`.

use std::collections::HashMap;
use std::ops::{Deref, DerefMut};

use super::expr_translate::{call_of, is_whole_number_literal};
use super::type_inference::Type;
use crate::parser::{DeclaredType, Json};

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Number {
    Int,
    /// Exact, with a fraction.
    Decimal,
    /// Floats that are never a NaN: those written out, and quotients.
    Finite,
    /// Floats, a NaN maybe among them.
    Float,
}

impl Number {
    /// That of a declared column, or of a list's elements.
    pub fn declared(of: &DeclaredType) -> Option<Self> {
        match of {
            DeclaredType::Int => Some(Self::Int),
            DeclaredType::Decimal(..) => Some(Self::Decimal),
            DeclaredType::Float => Some(Self::Float),
            DeclaredType::Required(of) | DeclaredType::List(of) => Self::declared(of),
            _ => None,
        }
    }

    /// Of a value that is one of the two.
    fn with(self, other: Self) -> Self {
        match (self, other) {
            (Self::Float, _) | (_, Self::Float) => Self::Float,
            (Self::Finite, _) | (_, Self::Finite) => Self::Finite,
            (Self::Int, Self::Int) => Self::Int,
            _ => Self::Decimal,
        }
    }

    /// Whether SQL holds it in a float.
    pub fn in_float(self) -> bool {
        matches!(self, Self::Finite | Self::Float)
    }

    /// Those of values that must all be known.
    pub fn of_all(numbers: impl IntoIterator<Item = Option<Self>>) -> Option<Self> {
        numbers.into_iter().reduce(|a, b| Some(a?.with(b?))).flatten()
    }
}

/// What is known of a rule's variables: their types, and which numbers those
/// that are numbers, or lists of them, hold.
#[derive(Debug, Clone, Default)]
pub struct VariableTypes {
    types: HashMap<String, Type>,
    pub numbers: HashMap<String, Number>,
}

impl Deref for VariableTypes {
    type Target = HashMap<String, Type>;
    fn deref(&self) -> &Self::Target {
        &self.types
    }
}

impl DerefMut for VariableTypes {
    fn deref_mut(&mut self) -> &mut Self::Target {
        &mut self.types
    }
}

/// Which numbers a predicate's column holds.
pub type Columns<'a> = &'a dyn Fn(&str, &str) -> Option<Number>;

/// Which numbers `expr` holds, a list standing for its elements.
pub fn number_of(expr: &Json, variables: &HashMap<String, Number>, columns: Columns) -> Option<Number> {
    let object = expr.is_object().then(|| expr.as_object())?;
    if let Some(literal) = object.get("literal").map(|l| l.as_object()) {
        if literal.contains_key("the_number") {
            return Some(if is_whole_number_literal(expr) { Number::Int } else { Number::Finite });
        }
        let elements = literal.get("the_list")?.as_object().get("element")?.as_array();
        return Number::of_all(elements.iter().filter(|e| !is_null(e)).map(|e| number_of(e, variables, columns)));
    }
    if let Some(variable) = object.get("variable") {
        return variables.get(&variable.as_object()["var_name"].as_var_name()).copied();
    }
    if let Some(implication) = object.get("implication").map(|i| i.as_object()) {
        let branches = implication["if_then"].as_array().iter().map(|b| &b.as_object()["consequence"]);
        let values = branches.chain(implication.get("otherwise")).filter(|e| !is_null(e));
        return Number::of_all(values.map(|e| number_of(e, variables, columns)));
    }
    if let Some(aggregation) = object.get("aggregation") {
        return number_of(aggregation.as_object().get("expression")?, variables, columns);
    }
    if let Some(combine) = object.get("combine") {
        let mut variables = variables.clone();
        for (variable, source) in body_variables(combine) {
            let number = match source {
                Source::Element(list) => number_of(list, &variables, columns),
                Source::Value(value) => number_of(value, &variables, columns),
                Source::Column(predicate, column) => columns(predicate, &column),
            };
            match number {
                Some(number) => variables.insert(variable, number),
                None => variables.remove(&variable),
            };
        }
        return number_of(combine_value(combine)?, &variables, columns);
    }
    // A field of a record written out, as a library's `a.arg` is.
    if let Some(subscript) = object.get("subscript") {
        let get = |e: &Json, key: &str| e.is_object().then(|| e.as_object().get(key).cloned()).flatten();
        let field = get(&get(&get(&get(subscript, "subscript")?, "literal")?, "the_symbol")?, "symbol")?;
        let record = get(subscript, "record")?;
        let fields = get(&get(&record, "record").or_else(|| get(&get(&record, "literal")?, "the_record"))?, "field_value")?;
        let value = fields.as_array().iter().map(|f| f.as_object())
            .find(|f| f["field"].is_string() && f["field"].as_str() == field.as_str())?;
        return number_of(value["value"].as_object().get("expression")?, variables, columns);
    }
    let (name, arguments) = call_of(expr)?;
    // Of `key -> value`.
    let part = |i: usize| match call_of(arguments.first()?)? {
        ("->", parts) => number_of(parts.get(i)?, variables, columns),
        _ => None,
    };
    let of_arguments = || Number::of_all(arguments.iter().filter(|e| !is_null(e)).map(|e| number_of(e, variables, columns)));
    // What is computed of whole numbers alone, or of decimals, is as said; of
    // others, floats may pass the largest, and infinity less infinity is a NaN.
    let computed = |of_integers: Number, of_decimals: Number| {
        of_arguments().map(|n| match n {
            Number::Int => of_integers,
            Number::Decimal => of_decimals,
            _ => Number::Float,
        })
    };
    match name {
        "ToInt64" | "Count" | "Size" | "Length" | "Range" => Some(Number::Int),
        "/" => computed(Number::Finite, Number::Decimal),
        "Avg" => computed(Number::Finite, Number::Finite),
        "+" | "-" | "*" | "Agg+" | "Sum" => computed(Number::Int, Number::Decimal),
        "ToFloat64" | "Median" | "Quantile" | "Sqrt" | "Exp" | "Log" | "Sin" | "Cos" | "Tan" | "Asin" | "Acos" | "Atan" | "Atan2" => {
            Some(Number::Float)
        }
        "Abs" | "Sign" | "Floor" | "Ceil" | "Ceiling" | "Trunc" | "Round" | "CumulativeMax" | "CumulativeMin" | "WindowMax" | "WindowMin" | "Min" | "Max" | "List" | "Set" | "Coalesce" | "Ifnull" | "Least"
        | "Greatest" => of_arguments(),
        "ArgMax" | "ArgMin" | "ArgMaxK" | "ArgMinK" => part(0),
        "Array" => part(1),
        // Of a list, or of a value tied to a combine's rows.
        "Element" | "ValueOfUnnested" | "MagicalEntangle" | "Sort" | "Unique" | "Mode" => number_of(arguments.first()?, variables, columns),
        _ => None,
    }
}

/// Where a combine's body takes the value of a variable.
pub(crate) enum Source<'a> {
    Element(&'a Json),
    Value(&'a Json),
    Column(&'a str, String),
}

/// The variables a combine's body gives a value, in its order.
pub(crate) fn body_variables(combine: &Json) -> Vec<(String, Source<'_>)> {
    let conjuncts = combine.as_object().get("body")
        .and_then(|b| b.as_object().get("conjunction"))
        .and_then(|c| c.as_object().get("conjunct"));
    let variable = |e: &Json| Some(e.as_object().get("variable")?.as_object()["var_name"].as_var_name());
    let mut found = Vec::new();
    for conjunct in conjuncts.map(|c| c.as_array().as_slice()).unwrap_or_default() {
        let conjunct = conjunct.as_object();
        if let Some(inclusion) = conjunct.get("inclusion").map(|i| i.as_object()) {
            found.extend(variable(&inclusion["element"]).map(|v| (v, Source::Element(&inclusion["list"]))));
        } else if let Some(unification) = conjunct.get("unification").map(|u| u.as_object()) {
            let value = &unification["right_hand_side"];
            found.extend(variable(&unification["left_hand_side"]).map(|v| (v, Source::Value(value))));
        } else if let Some(predicate) = conjunct.get("predicate").map(|p| p.as_object()) {
            for field in predicate["record"].as_object()["field_value"].as_array().iter().map(|f| f.as_object()) {
                let value = field["value"].as_object().get("expression").and_then(variable);
                let column = if field["field"].is_int() { format!("col{}", field["field"].as_int()) } else { field["field"].as_str().to_string() };
                found.extend(value.map(|v| (v, Source::Column(predicate["predicate_name"].as_str(), column))));
            }
        }
    }
    found
}

/// What a combine aggregates (`Max(x)` of `Max{x :- ...}`).
pub(crate) fn combine_value(combine: &Json) -> Option<&Json> {
    combine.as_object().get("head")?.as_object()["record"].as_object()["field_value"].as_array().first()?
        .as_object()["value"].as_object().get("aggregation")?.as_object().get("expression")
}

pub(crate) fn is_null(expr: &Json) -> bool {
    expr.as_object().get("literal").is_some_and(|l| l.as_object().contains_key("the_null"))
}
