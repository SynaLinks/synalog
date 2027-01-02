// License Apache 2.0: (c) 2025-2026 Yoan Sallami (Synalinks Team)

//! The types a program declares: `x ~ Num`, as in Logica, and those only a
//! table's column has (`Int`, `Float`, `Decimal(12, 2)`, `Time`,
//! `Required(...)`).

use std::fmt;

use super::span::SpanString;
use super::traverse::{split, split_in_two, strip, ParseResult, ParsingException};

#[derive(Debug, Clone, PartialEq, Eq)]
pub enum DeclaredType {
    Num,
    Str,
    Bool,
    Int,
    Float,
    /// Digits in all, and those after the point.
    Decimal(u32, u32),
    Time,
    /// Never null.
    Required(Box<DeclaredType>),
    List(Box<DeclaredType>),
    /// Its fields, and whether it has others (`{a: Num, ...}`).
    Record(Vec<(String, DeclaredType)>, bool),
}

use DeclaredType::*;

impl DeclaredType {
    /// The digits of a decimal, in all and after the point.
    pub fn digits(&self) -> Option<(u32, u32)> {
        match self {
            Decimal(digits, places) => Some((*digits, *places)),
            Required(of) => of.digits(),
            _ => None,
        }
    }
}

impl DeclaredType {
    pub fn parse(s: &SpanString) -> ParseResult<DeclaredType> {
        let s = strip(s);
        let text = s.view();
        let inside = |open: usize| s.slice(open, s.len() - 1);
        if text.starts_with('[') && text.ends_with(']') {
            return Ok(List(Box::new(Self::parse(&inside(1))?)));
        }
        if text.starts_with('{') && text.ends_with('}') {
            let mut fields = Vec::new();
            let mut written = split(&inside(1), ",")?;
            let has_others = written.last().is_some_and(|last| strip(last).view() == "...");
            if has_others {
                written.pop();
            }
            for field in written {
                let (name, of) = split_in_two(&field, ":")?;
                fields.push((name.view().to_string(), Self::parse(&of)?));
            }
            return Ok(Record(fields, has_others));
        }
        if text.starts_with("Required(") && text.ends_with(')') {
            return Ok(Required(Box::new(Self::parse(&inside("Required(".len()))?)));
        }
        if text.starts_with("Decimal") {
            let digits = text.strip_prefix("Decimal(").and_then(|t| t.strip_suffix(')')).and_then(|t| t.split_once(','));
            let digits = digits.and_then(|(all, after)| Some((all.trim().parse().ok()?, after.trim().parse().ok()?)));
            return match digits {
                Some((all, after)) if all > 0 && after <= all => Ok(Decimal(all, after)),
                _ => Err(ParsingException::new(
                    "A Decimal has its number of digits, then how many of them are after the point: \
                     'Decimal(12, 2)' goes up to 9999999999.99.",
                    s,
                )),
            };
        }
        let meant = match text {
            "Num" => return Ok(Num),
            "Str" => return Ok(Str),
            "Bool" => return Ok(Bool),
            "Int" => return Ok(Int),
            "Float" => return Ok(Float),
            "Time" => return Ok(Time),
            _ => match text.to_lowercase().as_str() {
                "num" | "number" | "numeric" => Some("Num"),
                "str" | "string" | "text" | "varchar" => Some("Str"),
                "bool" | "boolean" => Some("Bool"),
                "int" | "integer" | "bigint" | "int64" => Some("Int"),
                "float" | "double" | "real" | "float64" => Some("Float"),
                "time" | "date" | "datetime" | "timestamp" => Some("Time"),
                _ => None,
            },
        };
        let meant = meant.map(|name| format!(" Did you mean '{name}'?")).unwrap_or_default();
        Err(ParsingException::new(
            format!(
                "'{text}' is not a type.{meant} The types are Num, Str, Bool, a list '[Str]' and a record \
                 '{{a: Num}}' ('{{a: Num, ...}}' when it has other fields); a table's column also has Int, Float, 'Decimal(12, 2)', Time, and 'Required(Int)' \
                 when it is never null."
            ),
            s,
        ))
    }

    /// The type a rule holds, checked when it was parsed.
    pub fn of(typing: &super::Json) -> DeclaredType {
        let text = typing.as_object()["type"].as_str();
        Self::parse(&SpanString::new(text.to_string())).expect("a type the parser wrote")
    }

    /// Whether only a table's column can have it: a database says it of its
    /// columns, and inference finds no more than `Num` of a computed value.
    pub fn only_of_a_column(&self) -> bool {
        match self {
            Num | Str | Bool => false,
            Int | Float | Decimal(..) | Time | Required(_) => true,
            List(of) => of.only_of_a_column(),
            Record(fields, _) => fields.iter().any(|(_, of)| of.only_of_a_column()),
        }
    }
}

impl fmt::Display for DeclaredType {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        match self {
            Decimal(all, after) => write!(f, "Decimal({all}, {after})"),
            Required(of) => write!(f, "Required({of})"),
            List(of) => write!(f, "[{of}]"),
            Record(fields, has_others) => {
                let mut fields: Vec<String> = fields.iter().map(|(name, of)| format!("{name}: {of}")).collect();
                fields.extend(has_others.then(|| "...".to_string()));
                write!(f, "{{{}}}", fields.join(", "))
            }
            Num | Str | Bool | Int | Float | Time => write!(f, "{self:?}"),
        }
    }
}
