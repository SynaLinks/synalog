//! `..rest` written out: the columns it stands for, where the predicate read
//! is defined by rules (a declared table is). What is left is the rest of a
//! stored table, whose columns only the database knows.

use std::collections::HashMap;

use crate::json_obj;
use crate::parser::{Json, JsonObject};

/// Each `..rest` of the rules as the columns it stands for.
pub fn write_out_rest(rules: &mut [Json]) {
    // A rule's columns are known once those of the predicates it reads are.
    loop {
        let columns = known_columns(rules);
        let mut changed = false;
        for rule in rules.iter_mut() {
            let mut rests = HashMap::new();
            if let Some(body) = rule.as_object_mut().get_mut("body") {
                write_out_calls(body, &columns, &mut rests);
            }
            if !rests.is_empty() {
                write_out_uses(rule, &rests);
                changed = true;
            }
        }
        if !changed {
            return;
        }
    }
}

/// The fields of the predicates whose first rule names them all.
fn known_columns(rules: &[Json]) -> HashMap<String, Vec<Json>> {
    let mut columns = HashMap::new();
    for rule in rules {
        let head = rule.as_object()["head"].as_object();
        let fields = head.get("record").and_then(|r| r.as_object().get("field_value"))
            .map(|fields| fields.as_array().iter().map(|f| f.as_object()["field"].clone()).collect())
            .unwrap_or_default();
        columns.entry(head["predicate_name"].as_str().to_string()).or_insert(fields);
    }
    columns.retain(|_, fields: &mut Vec<Json>| !fields.iter().any(is_rest));
    columns
}

fn is_rest(field: &Json) -> bool {
    field.is_string() && field.as_str() == "*"
}

/// The variable of a `..rest` and the fields named before it.
fn rest_of(field_value: &Json) -> Option<(String, Vec<String>)> {
    let field_value = field_value.as_object();
    if !is_rest(&field_value["field"]) {
        return None;
    }
    let name = variable_of(field_value["value"].as_object().get("expression")?)?;
    let named = field_value.get("except").map(|e| e.as_array().iter().map(|f| f.as_str().to_string()).collect());
    Some((name.to_string(), named.unwrap_or_default()))
}

fn variable_of(expression: &Json) -> Option<&str> {
    if !expression.is_object() {
        return None;
    }
    expression.as_object().get("variable").map(|v| v.as_object()["var_name"].as_str())
}

/// The variable of one field of a rest: no variable a program can write.
fn field_variable(rest: &str, field: &Json) -> Json {
    json_obj!("variable" => json_obj!("var_name" => Json::Str(format!("{rest}.{}", name_of(field)))))
}

fn name_of(field: &Json) -> String {
    if field.is_int() { format!("col{}", field.as_int()) } else { field.as_str().to_string() }
}

fn fields_of(rest: &str, fields: &[Json], named: &[String]) -> Vec<Json> {
    fields.iter()
        .filter(|field| !named.contains(&name_of(field)))
        .map(|field| json_obj!("field" => field.clone(), "value" => json_obj!("expression" => field_variable(rest, field))))
        .collect()
}

/// The calls that read a `..rest`, and in `rests` the fields of each.
fn write_out_calls(json: &mut Json, columns: &HashMap<String, Vec<Json>>, rests: &mut HashMap<String, Vec<Json>>) {
    match json {
        Json::Array(items) => items.iter_mut().for_each(|item| write_out_calls(item, columns, rests)),
        Json::Object(object) => {
            let read = object.get("predicate_name").filter(|name| name.is_string()).and_then(|name| columns.get(name.as_str()));
            if let (Some(fields), Some(Json::Array(given))) =
                (read, object.get_mut("record").and_then(|r| r.as_object_mut().get_mut("field_value")))
            {
                if let Some((rest, named)) = given.last().and_then(rest_of) {
                    given.pop();
                    let others = fields_of(&rest, fields, &named);
                    let all = rests.entry(rest).or_default();
                    for other in &others {
                        let field = &other.as_object()["field"];
                        if !all.contains(field) {
                            all.push(field.clone());
                        }
                    }
                    given.extend(others);
                }
            }
            object.values_mut().for_each(|value| write_out_calls(value, columns, rests));
        }
        _ => {}
    }
}

/// `..rest` in a head, `rest.x` and `rest` itself, of the rests written out.
fn write_out_uses(json: &mut Json, rests: &HashMap<String, Vec<Json>>) {
    match json {
        Json::Array(items) => {
            let last = items.last().filter(|f| f.is_object() && f.as_object().contains_key("field")).and_then(rest_of);
            if let Some((rest, named)) = last.filter(|(rest, _)| rests.contains_key(rest)) {
                items.pop();
                items.extend(fields_of(&rest, &rests[&rest], &named));
            }
            items.iter_mut().for_each(|item| write_out_uses(item, rests));
        }
        Json::Object(object) => {
            let field = object.get("subscript").filter(|s| s.is_object()).and_then(|s| field_read(s.as_object(), rests));
            if let Some(variable) = field {
                object.remove("subscript");
                object.extend(variable.as_object().clone());
            } else if let Some(rest) = variable_of(&Json::Object(object.clone())).filter(|v| rests.contains_key(*v)).map(str::to_string) {
                object.remove("variable");
                object.insert("record".into(), json_obj!("field_value" => Json::Array(fields_of(&rest, &rests[&rest], &[]))));
            } else {
                object.values_mut().for_each(|value| write_out_uses(value, rests));
            }
        }
        _ => {}
    }
}

/// The variable that `rest.x` is.
fn field_read(subscript: &JsonObject, rests: &HashMap<String, Vec<Json>>) -> Option<Json> {
    let rest = variable_of(subscript.get("record")?)?;
    let name = subscript.get("subscript")?.as_object().get("literal")?.as_object().get("the_symbol")?.as_object()["symbol"].as_str();
    let field = rests.get(rest)?.iter().find(|f| name_of(f) == name)?;
    Some(field_variable(rest, field))
}
