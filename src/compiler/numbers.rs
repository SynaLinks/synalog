// License Apache 2.0: (c) 2025-2026 Yoan Sallami (Synalinks Team)

//! Which numbers a value holds. Type inference knows a number; the engines
//! tell whole ones from floats, and two of them differ on floats: a NaN is
//! not equal to itself on Trino and ClickHouse, where it is on the others,
//! which take it for the greatest number. What is not known is `None`.

use std::collections::{BTreeMap, HashMap};
use std::ops::{Deref, DerefMut};

use super::expr_translate::{call_of, is_whole_number_literal};
use super::type_inference::Type;
use crate::parser::{DeclaredType, Json};

pub use synalog_verified::number::Number;

/// Whether SQL holds it in a float.
pub fn in_float(number: Number) -> bool {
    matches!(number, Number::Finite | Number::Float)
}

/// Which numbers a value holds, a list standing for its elements: a number's,
/// or those of each field of a record.
#[derive(Debug, Clone, PartialEq, Eq)]
pub enum Numbers {
    /// None: a null's, or a list's that holds no other value.
    Nothing,
    Of(Number),
    Fields(BTreeMap<String, Option<Numbers>>),
}

impl Numbers {
    /// Those of a declared column.
    pub fn declared(of: &DeclaredType) -> Option<Self> {
        match of {
            DeclaredType::Int => Some(Self::Of(Number::Int)),
            DeclaredType::Decimal(..) => Some(Self::Of(Number::Decimal)),
            DeclaredType::Float => Some(Self::Of(Number::Float)),
            DeclaredType::Required(of) | DeclaredType::List(of) => Self::declared(of),
            DeclaredType::Record(fields, _) => {
                Some(Self::Fields(fields.iter().map(|(name, of)| (name.clone(), Self::declared(of))).collect()))
            }
            _ => None,
        }
    }

    /// The number, of what is no record.
    pub fn number(&self) -> Option<Number> {
        match self {
            Self::Of(number) => Some(*number),
            Self::Nothing | Self::Fields(_) => None,
        }
    }

    pub fn field(&self, name: &str) -> Option<&Self> {
        match self {
            Self::Nothing | Self::Of(_) => None,
            Self::Fields(fields) => fields.get(name)?.as_ref(),
        }
    }

    /// Whether it holds a number that SQL holds in a float.
    pub fn holds_float(&self) -> bool {
        match self {
            Self::Nothing => false,
            Self::Of(number) => in_float(*number),
            Self::Fields(fields) => fields.values().flatten().any(Self::holds_float),
        }
    }

    /// Of a value that is one of the two.
    fn with(self, other: Self) -> Option<Self> {
        match (self, other) {
            (Self::Nothing, other) | (other, Self::Nothing) => Some(other),
            (Self::Of(a), Self::Of(b)) => Some(Self::Of(a.with(b))),
            (Self::Fields(a), Self::Fields(mut b)) => {
                Some(Self::Fields(a.into_iter().map(|(name, a)| {
                    let b = b.remove(&name).flatten();
                    (name, a.zip(b).and_then(|(a, b)| a.with(b)))
                }).collect()))
            }
            _ => None,
        }
    }

    /// Those of values that must all be known.
    pub fn of_all(numbers: impl IntoIterator<Item = Option<Self>>) -> Option<Self> {
        numbers.into_iter().try_fold(Self::Nothing, |a, b| a.with(b?))
    }
}

/// What is known of a rule's variables: their types, and which numbers those
/// that are numbers, or lists of them, hold.
#[derive(Debug, Clone, Default)]
pub struct VariableTypes {
    types: HashMap<String, Type>,
    pub numbers: HashMap<String, Numbers>,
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
pub type Columns<'a> = &'a dyn Fn(&str, &str) -> Option<Numbers>;

/// Which numbers `expr` holds.
pub fn numbers_of(expr: &Json, variables: &HashMap<String, Numbers>, columns: Columns) -> Option<Numbers> {
    let of_record = |record: &Json| {
        Numbers::Fields(record.as_object()["field_value"].as_array().iter().map(|f| f.as_object())
            .filter(|f| f["field"].is_string())
            .map(|f| {
                let value = f["value"].as_object().get("expression");
                (f["field"].as_str().to_string(), value.and_then(|e| numbers_of(e, variables, columns)))
            })
            .collect())
    };
    let object = expr.is_object().then(|| expr.as_object())?;
    if let Some(literal) = object.get("literal").map(|l| l.as_object()) {
        if literal.contains_key("the_null") {
            return Some(Numbers::Nothing);
        }
        if literal.contains_key("the_number") {
            return Some(Numbers::Of(if is_whole_number_literal(expr) { Number::Int } else { Number::Finite }));
        }
        if let Some(record) = literal.get("the_record") {
            return Some(of_record(record));
        }
        let elements = literal.get("the_list")?.as_object().get("element")?.as_array();
        return Numbers::of_all(elements.iter().map(|e| numbers_of(e, variables, columns)));
    }
    if let Some(record) = object.get("record") {
        return Some(of_record(record));
    }
    if let Some(variable) = object.get("variable") {
        return variables.get(&variable.as_object()["var_name"].as_var_name()).cloned();
    }
    if let Some(implication) = object.get("implication").map(|i| i.as_object()) {
        let branches = implication["if_then"].as_array().iter().map(|b| &b.as_object()["consequence"]);
        let values = branches.chain(implication.get("otherwise"));
        return Numbers::of_all(values.map(|e| numbers_of(e, variables, columns)));
    }
    if let Some(aggregation) = object.get("aggregation") {
        return numbers_of(aggregation.as_object().get("expression")?, variables, columns);
    }
    if let Some(combine) = object.get("combine") {
        let mut variables = variables.clone();
        for (variable, source) in body_variables(combine) {
            let number = match source {
                Source::Element(list) => numbers_of(list, &variables, columns),
                Source::Value(value) => numbers_of(value, &variables, columns),
                Source::Column(predicate, column) => columns(predicate, &column),
            };
            match number {
                Some(number) => variables.insert(variable, number),
                None => variables.remove(&variable),
            };
        }
        return numbers_of(combine_value(combine)?, &variables, columns);
    }
    if let Some(subscript) = object.get("subscript").map(|s| s.as_object()) {
        let get = |e: &Json, key: &str| e.is_object().then(|| e.as_object().get(key).cloned()).flatten();
        let field = get(&get(&get(subscript.get("subscript")?, "literal")?, "the_symbol")?, "symbol")?;
        let record = subscript.get("record")?;
        // Of a record written out, as a library's `a.arg` is, that field alone:
        // with the others, records in records would be read over and over.
        if let Some(written) = get(record, "record").or_else(|| get(&get(record, "literal")?, "the_record")) {
            let fields = written.as_object()["field_value"].as_array();
            let value = fields.iter().map(|f| f.as_object())
                .find(|f| f["field"].is_string() && f["field"].as_str() == field.as_str())?;
            return numbers_of(value["value"].as_object().get("expression")?, variables, columns);
        }
        return numbers_of(record, variables, columns)?.field(field.as_str()).cloned();
    }
    let (name, arguments) = call_of(expr)?;
    // Of `key -> value`, or of the record the library makes of it.
    let part = |i: usize| match call_of(arguments.first()?) {
        Some(("->", parts)) => numbers_of(parts.get(i)?, variables, columns),
        _ => numbers_of(arguments.first()?, variables, columns)?.field(["arg", "value"][i]).cloned(),
    };
    let of_arguments = || Numbers::of_all(arguments.iter().map(|e| numbers_of(e, variables, columns)));
    // What is computed of whole numbers alone, or of decimals, is as said; of
    // others, floats may pass the largest, and infinity less infinity is a NaN.
    let computed = |of_integers: Number, of_decimals: Number| {
        of_arguments()?.number().map(|n| Numbers::Of(match n {
            Number::Int => of_integers,
            Number::Decimal => of_decimals,
            _ => Number::Float,
        }))
    };
    match name {
        "ToInt64" | "Div" | "Count" | "Size" | "Length" | "Range" => Some(Numbers::Of(Number::Int)),
        "/" => computed(Number::Finite, Number::Decimal),
        "Avg" => computed(Number::Finite, Number::Finite),
        "+" | "-" | "*" | "Agg+" | "Sum" => computed(Number::Int, Number::Decimal),
        // Of others, what it is depends on the engine.
        "%" => of_arguments().filter(|n| n.number() == Some(Number::Int)),
        "ToFloat64" | "Median" | "Quantile" | "Sqrt" | "Exp" | "Log" | "Sin" | "Cos" | "Tan" | "Asin" | "Acos" | "Atan" | "Atan2" => {
            Some(Numbers::Of(Number::Float))
        }
        "Abs" | "Sign" | "Floor" | "Ceil" | "Ceiling" | "Trunc" | "Round" | "CumulativeMax" | "CumulativeMin" | "WindowMax" | "WindowMin" | "Min" | "Max" | "List" | "Set" | "Coalesce" | "Ifnull" | "Least"
        | "Greatest" | "ArrayConcat" | "AnyValue" | "SomeValue" => of_arguments(),
        "ArgMax" | "ArgMin" | "ArgMaxK" | "ArgMinK" => part(0),
        "Array" => part(1),
        // Of its first argument: a list, a value tied to a combine's rows, or what
        // an aggregate picks from.
        "Element" | "ValueOfUnnested" | "MagicalEntangle" | "Sort" | "Unique" | "Mode" | "Nullif" | "SynalogPicked" | "SynalogHeld" => numbers_of(arguments.first()?, variables, columns),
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
        } else if let Some(predicate) = conjunct.get("predicate").map(|p| p.as_object())
            // A condition (`v < g`) reads its variables, and gives them nothing.
            .filter(|p| !crate::compiler::rule_translate::built_in_function_names().contains(p["predicate_name"].as_str()))
        {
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
