// License Apache 2.0: (c) 2025-2026 Yoan Sallami (Synalinks Team)

//! Where a value may hold a null: itself, the elements of a list, the fields
//! of a record. BigQuery returns and stores no list that holds one, and an
//! empty list for a null one, so those that may are written another way there
//! (`Dialect::held`). What is not known may be null.

use std::collections::{BTreeMap, HashMap};

use super::expr_translate::call_of;
use super::numbers::{body_variables, combine_value, Source};
use crate::parser::Json;

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Nulls {
    /// Whether the value itself may be null.
    pub itself: bool,
    /// Whether it may be a null list: a column of the database is none, even
    /// one that may be null, as the database that tells them apart stores none.
    pub null_list: bool,
    within: Within,
}

/// Where nulls may be in what a value holds.
#[derive(Debug, Clone, PartialEq, Eq)]
enum Within {
    Nowhere,
    Anywhere,
    /// Of a column the database stores: in a record, but in no list.
    Stored,
    List(Box<Nulls>),
    Record(BTreeMap<String, Nulls>),
}

impl Nulls {
    pub const NEVER: Nulls = Nulls { itself: false, null_list: false, within: Within::Nowhere };
    pub const ANYWHERE: Nulls = Nulls { itself: true, null_list: true, within: Within::Anywhere };

    /// Those of a column of a table of the database.
    pub fn stored(required: bool) -> Self {
        Nulls { itself: !required, null_list: false, within: Within::Stored }
    }

    fn list(element: Nulls) -> Self {
        Nulls { within: Within::List(Box::new(element)), ..Self::NEVER }
    }

    pub fn or_null(self) -> Self {
        Nulls { itself: true, null_list: true, ..self }
    }

    /// A value not null, which holds what this one does.
    fn not_null(self) -> Self {
        Nulls { itself: false, null_list: false, ..self }
    }

    /// Null as well where one of `others` is.
    fn or_null_with(self, others: impl IntoIterator<Item = Nulls>) -> Self {
        if others.into_iter().any(|n| n.itself) { self.or_null() } else { self }
    }

    /// Those of the elements of a list.
    pub fn element(&self) -> Self {
        match &self.within {
            Within::Nowhere | Within::Stored => Nulls { within: self.within.clone(), ..Self::NEVER },
            Within::List(element) => (**element).clone(),
            Within::Anywhere | Within::Record(_) => Self::ANYWHERE,
        }
    }

    /// Those of a field of a record.
    pub fn field(&self, name: &str) -> Self {
        match &self.within {
            Within::Nowhere => Self::NEVER,
            Within::Stored => Self::stored(false),
            Within::Record(fields) => fields.get(name).cloned().unwrap_or(Self::ANYWHERE),
            Within::Anywhere | Within::List(_) => Self::ANYWHERE,
        }
    }

    /// Of a value that is one of the two.
    pub fn or(&self, other: &Self) -> Self {
        let within = match (&self.within, &other.within) {
            (Within::Anywhere, _) | (_, Within::Anywhere) => Within::Anywhere,
            (a, b) if a == b => a.clone(),
            (Within::Nowhere, known) | (known, Within::Nowhere) => known.clone(),
            (Within::List(_), Within::Record(_)) | (Within::Record(_), Within::List(_)) => Within::Anywhere,
            (Within::List(_), _) | (_, Within::List(_)) => Within::List(Box::new(self.element().or(&other.element()))),
            (Within::Record(fields), _) | (_, Within::Record(fields)) => {
                Within::Record(fields.keys().map(|name| (name.clone(), self.field(name).or(&other.field(name)))).collect())
            }
            _ => Within::Anywhere,
        };
        Nulls { itself: self.itself || other.itself, null_list: self.null_list || other.null_list, within }
    }

    pub fn of_any(all: impl IntoIterator<Item = Nulls>) -> Self {
        all.into_iter().fold(Self::NEVER, |a, b| a.or(&b))
    }
}

/// Where a predicate's column may hold a null.
pub type Columns<'a> = &'a dyn Fn(&str, &str) -> Nulls;

/// The expressions that `conditions`, all true, say are not null.
fn not_null<'a>(conditions: impl IntoIterator<Item = &'a Json>) -> impl Iterator<Item = &'a Json> {
    conditions.into_iter().filter_map(call_of).flat_map(|(name, mut arguments)| {
        arguments.truncate(match name {
            // A comparison with a null is not true.
            "<" | "<=" | ">" | ">=" => 2,
            "is not" if arguments.get(1).is_some_and(|e| super::numbers::is_null(e)) => 1,
            _ => 0,
        });
        arguments
    })
}

/// Take as not null the variables that `conditions` say are not.
pub fn narrow<'a>(variables: &mut HashMap<String, Nulls>, conditions: impl IntoIterator<Item = &'a Json>) {
    for variable in not_null(conditions).filter_map(|e| e.as_object().get("variable")) {
        if let Some(nulls) = variables.get_mut(&variable.as_object()["var_name"].as_var_name()) {
            *nulls = nulls.clone().not_null();
        }
    }
}

/// `nulls`, those of `expr`, where `conditions` hold.
pub fn narrowed<'a>(nulls: Nulls, expr: &Json, conditions: impl IntoIterator<Item = &'a Json>) -> Nulls {
    if not_null(conditions).any(|e| e == expr) { nulls.not_null() } else { nulls }
}

/// Where `expr` may hold a null.
pub fn nulls_of(expr: &Json, variables: &HashMap<String, Nulls>, columns: Columns) -> Nulls {
    if !expr.is_object() {
        return Nulls::ANYWHERE;
    }
    let of = |e: &Json| nulls_of(e, variables, columns);
    let of_record = |record: &Json| Nulls {
        itself: false,
        null_list: false,
        within: Within::Record(record.as_object()["field_value"].as_array().iter().map(|f| f.as_object())
            .filter(|f| f["field"].is_string())
            .map(|f| {
                let value = f["value"].as_object().get("expression");
                (f["field"].as_str().to_string(), value.map_or(Nulls::ANYWHERE, of))
            })
            .collect()),
    };
    let object = expr.as_object();
    if let Some(literal) = object.get("literal").map(|l| l.as_object()) {
        if literal.contains_key("the_null") {
            return Nulls::NEVER.or_null();
        }
        if let Some(record) = literal.get("the_record") {
            return of_record(record);
        }
        let elements = literal.get("the_list").and_then(|l| l.as_object().get("element"));
        return match elements {
            Some(elements) => Nulls::list(Nulls::of_any(elements.as_array().iter().map(of))),
            None => Nulls::NEVER,
        };
    }
    if let Some(record) = object.get("record") {
        return of_record(record);
    }
    if let Some(variable) = object.get("variable") {
        return variables.get(&variable.as_object()["var_name"].as_var_name()).cloned().unwrap_or(Nulls::ANYWHERE);
    }
    if let Some(implication) = object.get("implication").map(|i| i.as_object()) {
        let branches = implication["if_then"].as_array().iter().map(|b| of(&b.as_object()["consequence"]));
        let otherwise = implication.get("otherwise").map_or(Nulls::NEVER.or_null(), of);
        return Nulls::of_any(branches.chain([otherwise]));
    }
    if let Some(aggregation) = object.get("aggregation") {
        return aggregation.as_object().get("expression").map_or(Nulls::ANYWHERE, of);
    }
    if let Some(combine) = object.get("combine") {
        let mut variables = variables.clone();
        for (variable, source) in body_variables(combine) {
            let nulls = match source {
                Source::Element(list) => nulls_of(list, &variables, columns).element(),
                Source::Value(value) => nulls_of(value, &variables, columns),
                Source::Column(predicate, column) => columns(predicate, &column),
            };
            variables.insert(variable, nulls);
        }
        // A condition is written as a predicate there: read it as a call.
        let conditions: Vec<Json> = super::expr_translate::conjuncts_of(combine).into_iter().flatten()
            .filter_map(|c| c.as_object().get("predicate"))
            .map(|p| Json::Object([("call".to_string(), p.clone())].into_iter().collect()))
            .collect();
        narrow(&mut variables, &conditions);
        // Of no row, it is null.
        return combine_value(combine).map_or(Nulls::ANYWHERE, |e| nulls_of(e, &variables, columns).or_null());
    }
    if let Some(subscript) = object.get("subscript").map(|s| s.as_object()) {
        let get = |e: &Json, key: &str| e.is_object().then(|| e.as_object().get(key).cloned()).flatten();
        let field = subscript.get("subscript").and_then(|s| get(&get(&get(s, "literal")?, "the_symbol")?, "symbol"));
        let (Some(field), Some(record)) = (field, subscript.get("record")) else { return Nulls::ANYWHERE };
        let record = of(record);
        let value = record.field(field.as_str());
        return if record.itself { value.or_null() } else { value };
    }
    let Some((name, arguments)) = call_of(expr) else { return Nulls::ANYWHERE };
    let Some(first) = arguments.first() else { return Nulls::ANYWHERE };
    // Of `key -> value`, or of the record the library makes of it.
    let part = |i: usize| match call_of(first) {
        Some(("->", parts)) => parts.get(i).map_or(Nulls::ANYWHERE, |e| of(e)),
        _ => of(first).field(["arg", "value"][i]),
    };
    let of_arguments = || arguments.iter().map(|e| of(e));
    match name {
        "Count" => Nulls::NEVER,
        "List" | "Set" => Nulls::list(of(first)),
        "Array" => Nulls::list(part(1)).or_null(),
        "ArgMaxK" | "ArgMinK" => Nulls::list(part(0)).or_null(),
        "ArgMax" | "ArgMin" => part(0).or_null(),
        "Range" | "Split" => Nulls::list(Nulls::NEVER).or_null_with(of_arguments()),
        "SynalogPicked" | "SynalogHeld" => of(first).or_null(),
        // Of no row an aggregate is null, which its rule or combine tells.
        "Sort" | "Unique" | "Min" | "Max" | "AnyValue" | "ValueOfUnnested" | "MagicalEntangle" => of(first),
        "Element" => of(first).element().or_null(),
        "ArrayConcat" => Nulls::of_any(of_arguments()),
        "Coalesce" => {
            let any = Nulls::of_any(of_arguments());
            Nulls { itself: of_arguments().all(|n| n.itself), null_list: of_arguments().all(|n| n.null_list), ..any }
        }
        // Null of a null alone.
        "+" | "-" | "*" | "++" | "Upper" | "Lower" | "Trim" | "ToString" | "ToInt64" | "ToFloat64" | "Abs" | "Sign"
        | "Floor" | "Ceil" | "Round" | "Length" => Nulls::NEVER.or_null_with(of_arguments()),
        _ => Nulls::ANYWHERE,
    }
}
