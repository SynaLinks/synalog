// License Apache 2.0: (c) 2025-2026 Yoan Sallami (Synalinks Team)

//! Where a value may hold a null: itself, the elements of a list, the fields
//! of a record.
//!
//! BigQuery returns and stores no list that holds a null, and an empty list
//! for a null one: the compiler writes those that may another way. So to say
//! that a value holds no null where it may is a query that fails, or a null
//! list that is lost.
//!
//! [`holds`] says which values a [`Nulls`] allows. Verus proves that each
//! operation here allows every value it may be asked of: [`Nulls::or`] those
//! of both, [`Nulls::element`] and [`Nulls::field`] the parts of each,
//! [`Nulls::list`] and [`Nulls::record`] what is made of parts,
//! [`Nulls::or_null`] the nulls, [`Nulls::not_null`] the others,
//! [`Nulls::coalesce`] the first that is not null, and [`Nulls::stored`] what a
//! database stores. [`lemma_no_null_in_a_list`] is what the compiler relies on.

use vstd::prelude::*;

verus! {

#[derive(Debug, PartialEq, Eq)]
pub struct Nulls {
    /// Whether the value itself may be null.
    pub itself: bool,
    /// Whether it may be a null list: a column of the database is none, even
    /// one that may be null, as the database that tells them apart stores none.
    pub null_list: bool,
    pub within: Within,
}

/// Where nulls may be in what a value holds.
#[derive(Debug, PartialEq, Eq)]
pub enum Within {
    Nowhere,
    Anywhere,
    /// Of a column the database stores: in a record, but in no list.
    Stored,
    List(Box<Nulls>),
    Record(Box<Fields>),
}

/// The fields of a record, by name: the first of a name is its own.
#[derive(Debug, PartialEq, Eq)]
pub enum Fields {
    Nil,
    Cons(String, Nulls, Box<Fields>),
}

/// The values a [`Nulls`] tells apart.
pub enum Value {
    /// A null, of any type but a list.
    Null,
    NullList,
    Scalar,
    List(Seq<Value>),
    Record(Seq<(Seq<char>, Value)>),
}

pub open spec fn is_null(value: Value) -> bool {
    value is Null || value is NullList
}

pub open spec fn lookup(fields: Fields, name: Seq<char>) -> Option<Nulls>
    decreases fields,
{
    match fields {
        Fields::Nil => None,
        Fields::Cons(own, nulls, rest) => if own@ == name { Some(nulls) } else { lookup(*rest, name) },
    }
}

pub open spec fn never() -> Nulls {
    Nulls { itself: false, null_list: false, within: Within::Nowhere }
}

pub open spec fn anywhere() -> Nulls {
    Nulls { itself: true, null_list: true, within: Within::Anywhere }
}

pub open spec fn element_of(nulls: Nulls) -> Nulls {
    match nulls.within {
        Within::Nowhere => never(),
        Within::Stored => Nulls { itself: false, null_list: false, within: Within::Stored },
        Within::List(element) => *element,
        Within::Anywhere | Within::Record(_) => anywhere(),
    }
}

pub open spec fn field_of(nulls: Nulls, name: Seq<char>) -> Nulls {
    match nulls.within {
        Within::Nowhere => never(),
        Within::Stored => Nulls { itself: true, null_list: false, within: Within::Stored },
        Within::Record(fields) => match lookup(*fields, name) {
            Some(own) => own,
            None => anywhere(),
        },
        Within::Anywhere | Within::List(_) => anywhere(),
    }
}

/// Whether a value of which `nulls` is said may be `value`.
pub open spec fn holds(nulls: Nulls, value: Value) -> bool
    decreases value,
{
    match value {
        Value::Null => nulls.itself,
        Value::NullList => nulls.itself && nulls.null_list,
        Value::Scalar => true,
        Value::List(elements) =>
            forall|i: int| 0 <= i < elements.len() ==> holds(element_of(nulls), #[trigger] elements[i]),
        Value::Record(fields) =>
            forall|i: int| 0 <= i < fields.len() ==> holds(field_of(nulls, (#[trigger] fields[i]).0), fields[i].1),
    }
}

/// Every value `less` allows, `more` does.
pub open spec fn covers(more: Nulls, less: Nulls) -> bool {
    forall|value: Value| #[trigger] holds(less, value) ==> holds(more, value)
}

/// What a database that stores no null list, nor a null in a list, stores.
pub open spec fn storable(value: Value) -> bool
    decreases value,
{
    match value {
        Value::Null | Value::Scalar => true,
        Value::NullList => false,
        Value::List(elements) =>
            forall|i: int| 0 <= i < elements.len() ==> !is_null(elements[i]) && storable(#[trigger] elements[i]),
        Value::Record(fields) =>
            forall|i: int| 0 <= i < fields.len() ==> storable((#[trigger] fields[i]).1),
    }
}

/// `more` allows what `less` does when its parts do.
proof fn lemma_covers(more: Nulls, less: Nulls)
    requires
        less.itself ==> more.itself,
        less.null_list ==> more.null_list,
        covers(element_of(more), element_of(less)),
        forall|name: Seq<char>| covers(#[trigger] field_of(more, name), field_of(less, name)),
    ensures
        covers(more, less),
{
    assert forall|value: Value| #[trigger] holds(less, value) implies holds(more, value) by {
        match value {
            Value::List(elements) => {
                assert forall|i: int| 0 <= i < elements.len() implies holds(element_of(more), #[trigger] elements[i]) by {
                    assert(holds(element_of(less), elements[i]));
                }
            },
            Value::Record(fields) => {
                assert forall|i: int| 0 <= i < fields.len() implies holds(
                    field_of(more, (#[trigger] fields[i]).0),
                    fields[i].1,
                ) by {
                    assert(holds(field_of(less, fields[i].0), fields[i].1));
                    assert(covers(field_of(more, fields[i].0), field_of(less, fields[i].0)));
                }
            },
            _ => {},
        }
    }
}

/// Anywhere is anything.
pub proof fn lemma_anywhere(value: Value)
    ensures
        holds(anywhere(), value),
    decreases value,
{
    match value {
        Value::List(elements) => {
            assert forall|i: int| 0 <= i < elements.len() implies holds(anywhere(), #[trigger] elements[i]) by {
                lemma_anywhere(elements[i]);
            }
        },
        Value::Record(fields) => {
            assert forall|i: int| 0 <= i < fields.len() implies holds(anywhere(), (#[trigger] fields[i]).1) by {
                lemma_anywhere(fields[i].1);
            }
        },
        _ => {},
    }
}

/// What holds no null is allowed by all.
proof fn lemma_never(more: Nulls, value: Value)
    requires
        holds(never(), value),
    ensures
        holds(more, value),
    decreases value,
{
    match value {
        Value::List(elements) => {
            assert forall|i: int| 0 <= i < elements.len() implies holds(element_of(more), #[trigger] elements[i]) by {
                lemma_never(element_of(more), elements[i]);
            }
        },
        Value::Record(fields) => {
            assert forall|i: int| 0 <= i < fields.len() implies holds(
                field_of(more, (#[trigger] fields[i]).0),
                fields[i].1,
            ) by {
                lemma_never(field_of(more, fields[i].0), fields[i].1);
            }
        },
        _ => {},
    }
}

/// What the compiler relies on: a list whose elements are said not to be null
/// holds no null, and a value said not to be a null list is none.
pub proof fn lemma_no_null_in_a_list(nulls: Nulls, value: Value)
    requires
        holds(nulls, value),
    ensures
        !nulls.itself ==> !is_null(value),
        !nulls.null_list ==> !(value is NullList),
        value matches Value::List(elements) ==> !element_of(nulls).itself ==> forall|i: int|
            0 <= i < elements.len() ==> !is_null(#[trigger] elements[i]),
{
    if let Value::List(elements) = value {
        assert forall|i: int| 0 <= i < elements.len() && !element_of(nulls).itself implies !is_null(
            #[trigger] elements[i],
        ) by {
            assert(holds(element_of(nulls), elements[i]));
        }
    }
}

/// A column of the database, a null only where it is not required.
pub proof fn lemma_stored(nulls: Nulls, value: Value)
    requires
        storable(value),
        nulls.within is Stored,
        is_null(value) ==> nulls.itself,
    ensures
        holds(nulls, value),
    decreases value,
{
    match value {
        Value::List(elements) => {
            assert forall|i: int| 0 <= i < elements.len() implies holds(element_of(nulls), #[trigger] elements[i]) by {
                lemma_stored(element_of(nulls), elements[i]);
            }
        },
        Value::Record(fields) => {
            assert forall|i: int| 0 <= i < fields.len() implies holds(
                field_of(nulls, (#[trigger] fields[i]).0),
                fields[i].1,
            ) by {
                lemma_stored(field_of(nulls, fields[i].0), fields[i].1);
            }
        },
        _ => {},
    }
}

pub open spec fn size(nulls: Nulls) -> nat
    decreases nulls,
{
    match nulls.within {
        Within::List(element) => 1 + size(*element),
        Within::Record(fields) => 1 + size_of_fields(*fields),
        _ => 0,
    }
}

pub open spec fn size_of_fields(fields: Fields) -> nat
    decreases fields,
{
    match fields {
        Fields::Nil => 0,
        Fields::Cons(_, nulls, rest) => 1 + size(nulls) + size_of_fields(*rest),
    }
}

proof fn lemma_size_of_a_field(fields: Fields, name: Seq<char>)
    ensures
        lookup(fields, name) matches Some(nulls) ==> size(nulls) < size_of_fields(fields),
    decreases fields,
{
    if let Fields::Cons(own, _, rest) = fields {
        if own@ != name {
            lemma_size_of_a_field(*rest, name);
        }
    }
}

/// The value of `Coalesce(...)`: the first that is not null, else the last.
pub open spec fn coalesced(values: Seq<Value>) -> Value
    decreases values.len(),
{
    if values.len() <= 1 {
        values[0]
    } else if is_null(values[0]) {
        coalesced(values.drop_first())
    } else {
        values[0]
    }
}

/// Values of one type: their nulls are all null lists, or none is.
pub open spec fn of_one_type(values: Seq<Value>) -> bool {
    forall|i: int, j: int|
        0 <= i < values.len() && 0 <= j < values.len() && is_null(#[trigger] values[i]) && is_null(
            #[trigger] values[j],
        ) ==> (values[i] is NullList <==> values[j] is NullList)
}

pub open spec fn each_holds(all: Seq<Nulls>, values: Seq<Value>) -> bool {
    all.len() == values.len() && forall|i: int| 0 <= i < all.len() ==> holds(#[trigger] all[i], values[i])
}

/// `coalesced` is one of the values, a null only when all are.
proof fn lemma_coalesced(values: Seq<Value>) -> (at: int)
    requires
        values.len() > 0,
    ensures
        0 <= at < values.len(),
        coalesced(values) == values[at],
        is_null(values[at]) ==> forall|i: int| 0 <= i < values.len() ==> is_null(#[trigger] values[i]),
    decreases values.len(),
{
    if values.len() > 1 && is_null(values[0]) {
        let rest = values.drop_first();
        let at = lemma_coalesced(rest);
        if is_null(rest[at]) {
            assert forall|i: int| 0 <= i < values.len() implies is_null(#[trigger] values[i]) by {
                if i > 0 {
                    assert(rest[i - 1] == values[i]);
                }
            }
        }
        at + 1
    } else {
        0
    }
}

/// Of a value that is not null, what it holds says all.
proof fn lemma_same_within(more: Nulls, less: Nulls, value: Value)
    requires
        more.within == less.within,
        is_null(value) ==> (less.itself ==> more.itself) && (less.null_list ==> more.null_list),
        holds(less, value),
    ensures
        holds(more, value),
{
    match value {
        Value::List(elements) => {
            assert forall|i: int| 0 <= i < elements.len() implies holds(element_of(more), #[trigger] elements[i]) by {
                assert(holds(element_of(less), elements[i]));
            }
        },
        Value::Record(fields) => {
            assert forall|i: int| 0 <= i < fields.len() implies holds(
                field_of(more, (#[trigger] fields[i]).0),
                fields[i].1,
            ) by {
                assert(holds(field_of(less, fields[i].0), fields[i].1));
            }
        },
        _ => {},
    }
}

/// Whether `both` has the field `name` when `fields` has, and it allows what
/// either says of it.
pub open spec fn joined(both: Fields, fields: Fields, other: Nulls, name: Seq<char>) -> bool {
    match (lookup(both, name), lookup(fields, name)) {
        (Some(nulls), Some(own)) => covers(nulls, own) && covers(nulls, field_of(other, name)),
        (None, None) => true,
        _ => false,
    }
}

/// `both` allows what `one` of the two does: nothing is known of its parts,
/// it holds no null, or its parts are allowed.
proof fn lemma_or(both: Nulls, one: Nulls)
    requires
        one.itself ==> both.itself,
        one.null_list ==> both.null_list,
        one.within is Nowhere || both.within == one.within || {
            &&& both.within is Anywhere || both.within is Record || covers(element_of(both), element_of(one))
            &&& forall|name: Seq<char>|
                field_of(both, name) == anywhere() || covers(#[trigger] field_of(both, name), field_of(one, name))
        },
    ensures
        covers(both, one),
{
    assert(covers(element_of(both), element_of(one))) by {
        if one.within is Nowhere {
            assert forall|value: Value| #[trigger] holds(element_of(one), value) implies holds(element_of(both), value) by {
                lemma_never(element_of(both), value);
            }
        } else if both.within is Anywhere || both.within is Record {
            assert forall|value: Value| #[trigger] holds(element_of(one), value) implies holds(element_of(both), value) by {
                lemma_anywhere(value);
            }
        }
    }
    assert forall|name: Seq<char>| covers(#[trigger] field_of(both, name), field_of(one, name)) by {
        assert forall|value: Value| #[trigger] holds(field_of(one, name), value) implies holds(
            field_of(both, name),
            value,
        ) by {
            if one.within is Nowhere {
                lemma_never(field_of(both, name), value);
            } else if field_of(both, name) == anywhere() {
                lemma_anywhere(value);
            }
        }
    }
    lemma_covers(both, one);
}

impl Fields {
    fn copy(&self) -> (same: Self)
        ensures
            same == *self,
        decreases self,
    {
        match self {
            Fields::Nil => Fields::Nil,
            Fields::Cons(name, nulls, rest) => Fields::Cons(name.clone(), nulls.copy(), Box::new(rest.copy())),
        }
    }

    /// Each with what `other` says of the field.
    fn or(&self, other: &Nulls) -> (both: Self)
        ensures
            forall|name: Seq<char>| #[trigger] joined(both, *self, *other, name),
        decreases size_of_fields(*self) + size(*other), 1nat,
    {
        match self {
            Fields::Nil => Fields::Nil,
            Fields::Cons(name, nulls, rest) => {
                let of_other = other.field(name.as_str());
                proof {
                    if other.within is Record {
                        lemma_size_of_a_field(*other.within->Record_0, name@);
                    }
                }
                let first = nulls.or(&of_other);
                let others = rest.or(other);
                let both = Fields::Cons(name.clone(), first, Box::new(others));
                proof {
                    assert forall|field: Seq<char>| #[trigger] joined(both, *self, *other, field) by {
                        if field != name@ {
                            assert(joined(others, **rest, *other, field));
                        }
                    }
                }
                both
            },
        }
    }

    fn get(&self, name: &str) -> (found: Option<&Nulls>)
        ensures
            match found {
                Some(nulls) => lookup(*self, name@) == Some(*nulls),
                None => lookup(*self, name@) is None,
            },
        decreases self,
    {
        match self {
            Fields::Nil => None,
            Fields::Cons(own, nulls, rest) => if own.as_str() == name { Some(nulls) } else { rest.get(name) },
        }
    }
}

impl Nulls {
    pub const NEVER: Nulls = Nulls { itself: false, null_list: false, within: Within::Nowhere };

    pub const ANYWHERE: Nulls = Nulls { itself: true, null_list: true, within: Within::Anywhere };

    pub fn copy(&self) -> (same: Self)
        ensures
            same == *self,
        decreases self,
    {
        let within = match &self.within {
            Within::Nowhere => Within::Nowhere,
            Within::Anywhere => Within::Anywhere,
            Within::Stored => Within::Stored,
            Within::List(element) => Within::List(Box::new(element.copy())),
            Within::Record(fields) => Within::Record(Box::new(fields.copy())),
        };
        Nulls { itself: self.itself, null_list: self.null_list, within }
    }

    /// Those of a column of a table of the database.
    pub fn stored(required: bool) -> (nulls: Self)
        ensures
            forall|value: Value| storable(value) && (required ==> !is_null(value)) ==> #[trigger] holds(nulls, value),
    {
        let nulls = Nulls { itself: !required, null_list: false, within: Within::Stored };
        proof {
            assert forall|value: Value| storable(value) && (required ==> !is_null(value)) implies #[trigger] holds(
                nulls,
                value,
            ) by {
                lemma_stored(nulls, value);
            }
        }
        nulls
    }

    /// Those of a list, not null, of the elements of which `element` is said.
    pub fn list(element: Nulls) -> (nulls: Self)
        ensures
            !nulls.itself,
            element_of(nulls) == element,
            forall|elements: Seq<Value>|
                (forall|i: int| 0 <= i < elements.len() ==> holds(element, #[trigger] elements[i])) ==> #[trigger] holds(
                    nulls,
                    Value::List(elements),
                ),
    {
        Nulls { itself: false, null_list: false, within: Within::List(Box::new(element)) }
    }

    /// Those of a record, not null, of such fields.
    pub fn record(fields: Fields) -> (nulls: Self)
        ensures
            !nulls.itself,
            forall|name: Seq<char>| lookup(fields, name) matches Some(own) ==> #[trigger] field_of(nulls, name) == own,
            forall|values: Seq<(Seq<char>, Value)>|
                (forall|i: int|
                    0 <= i < values.len() ==> (lookup(fields, (#[trigger] values[i]).0) matches Some(own)
                        ==> holds(own, values[i].1))) ==> #[trigger] holds(nulls, Value::Record(values)),
    {
        let nulls = Nulls { itself: false, null_list: false, within: Within::Record(Box::new(fields)) };
        proof {
            assert forall|values: Seq<(Seq<char>, Value)>|
                (forall|i: int|
                    0 <= i < values.len() ==> (lookup(fields, (#[trigger] values[i]).0) matches Some(own)
                        ==> holds(own, values[i].1))) implies #[trigger] holds(nulls, Value::Record(values)) by {
                assert forall|i: int| 0 <= i < values.len() implies holds(
                    field_of(nulls, (#[trigger] values[i]).0),
                    values[i].1,
                ) by {
                    lemma_anywhere(values[i].1);
                }
            }
        }
        nulls
    }

    /// Those of a value that may be null as well.
    pub fn or_null(self) -> (nulls: Self)
        ensures
            covers(nulls, self),
            holds(nulls, Value::Null),
            holds(nulls, Value::NullList),
    {
        let nulls = Nulls { itself: true, null_list: true, within: self.within };
        proof {
            assert forall|value: Value| #[trigger] holds(self, value) implies holds(nulls, value) by {
                lemma_same_within(nulls, self, value);
            }
        }
        nulls
    }

    /// Those of the value where it is not null.
    pub fn not_null(self) -> (nulls: Self)
        ensures
            !nulls.itself,
            forall|value: Value| #[trigger] holds(self, value) && !is_null(value) ==> holds(nulls, value),
    {
        let nulls = Nulls { itself: false, null_list: false, within: self.within };
        proof {
            assert forall|value: Value| #[trigger] holds(self, value) && !is_null(value) implies holds(nulls, value) by {
                lemma_same_within(nulls, self, value);
            }
        }
        nulls
    }

    /// Those of a value that is null where one of `others` is.
    pub fn or_null_with(self, others: &Vec<Nulls>) -> (nulls: Self)
        ensures
            covers(nulls, self),
            forall|values: Seq<Value>, i: int|
                #![trigger each_holds(others@, values), values[i]]
                each_holds(others@, values) && 0 <= i < values.len() && is_null(values[i]) ==> holds(
                    nulls,
                    Value::Null,
                ) && holds(nulls, Value::NullList),
    {
        let mut i = 0;
        while i < others.len()
            invariant
                0 <= i <= others.len(),
                forall|k: int| 0 <= k < i ==> !(#[trigger] others@[k]).itself,
            decreases others.len() - i,
        {
            if others[i].itself {
                return self.or_null();
            }
            i += 1;
        }
        proof {
            assert forall|values: Seq<Value>, i: int|
                #![trigger each_holds(others@, values), values[i]]
                each_holds(others@, values) && 0 <= i < values.len() implies !is_null(values[i]) by {
                assert(holds(others@[i], values[i]));
            }
        }
        self
    }

    /// Those of the elements of a list.
    pub fn element(&self) -> (nulls: Self)
        ensures
            nulls == element_of(*self),
    {
        match &self.within {
            Within::Nowhere => Self::NEVER,
            Within::Stored => Nulls { itself: false, null_list: false, within: Within::Stored },
            Within::List(element) => element.copy(),
            Within::Anywhere | Within::Record(_) => Self::ANYWHERE,
        }
    }

    /// Those of a field of a record.
    pub fn field(&self, name: &str) -> (nulls: Self)
        ensures
            nulls == field_of(*self, name@),
    {
        match &self.within {
            Within::Nowhere => Self::NEVER,
            Within::Stored => Nulls { itself: true, null_list: false, within: Within::Stored },
            Within::Record(fields) => match fields.get(name) {
                Some(own) => own.copy(),
                None => Self::ANYWHERE,
            },
            Within::Anywhere | Within::List(_) => Self::ANYWHERE,
        }
    }

    /// Of a value that is one of the two.
    pub fn or(&self, other: &Self) -> (both: Self)
        ensures
            covers(both, *self),
            covers(both, *other),
        decreases size(*self) + size(*other), 0nat,
    {
        let within = match (&self.within, &other.within) {
            (Within::Anywhere, _) | (_, Within::Anywhere) => Within::Anywhere,
            (Within::Nowhere, _) => other.copy().within,
            (_, Within::Nowhere) => self.copy().within,
            (Within::Stored, Within::Stored) => Within::Stored,
            (Within::List(_), Within::Record(_)) | (Within::Record(_), Within::List(_)) => Within::Anywhere,
            (Within::List(element), _) => Within::List(Box::new(element.or(&other.element()))),
            (_, Within::List(element)) => Within::List(Box::new(element.or(&self.element()))),
            (Within::Record(fields), _) => Within::Record(Box::new(fields.or(other))),
            (_, Within::Record(fields)) => Within::Record(Box::new(fields.or(self))),
        };
        let both = Nulls { itself: self.itself || other.itself, null_list: self.null_list || other.null_list, within };
        proof {
            if both.within is Record {
                let (fields, of) = if self.within is Record { (*self.within->Record_0, *other) } else { (*other.within->Record_0, *self) };
                if !(self.within is Nowhere || other.within is Nowhere) {
                    assert forall|name: Seq<char>| field_of(both, name) == anywhere() || (covers(
                        #[trigger] field_of(both, name),
                        field_of(*self, name),
                    ) && covers(field_of(both, name), field_of(*other, name))) by {
                        assert(joined(*both.within->Record_0, fields, of, name));
                    }
                }
            }
            lemma_or(both, *self);
            lemma_or(both, *other);
        }
        both
    }

    /// Of a value that is one of `all`.
    pub fn of_any(all: &Vec<Nulls>) -> (nulls: Self)
        ensures
            forall|i: int| 0 <= i < all.len() ==> covers(nulls, #[trigger] all@[i]),
    {
        let mut nulls = Self::NEVER;
        let mut i = 0;
        while i < all.len()
            invariant
                0 <= i <= all.len(),
                forall|k: int| 0 <= k < i ==> covers(nulls, #[trigger] all@[k]),
            decreases all.len() - i,
        {
            nulls = nulls.or(&all[i]);
            i += 1;
        }
        nulls
    }

    /// Those of the first of `all`, of one type, that is not null.
    pub fn coalesce(all: &Vec<Nulls>) -> (nulls: Self)
        ensures
            forall|values: Seq<Value>|
                values.len() > 0 && of_one_type(values) && #[trigger] each_holds(all@, values) ==> holds(
                    nulls,
                    coalesced(values),
                ),
    {
        let any = Self::of_any(all);
        let (mut itself, mut null_list) = (true, true);
        let mut i = 0;
        while i < all.len()
            invariant
                0 <= i <= all.len(),
                !itself ==> exists|k: int| 0 <= k < all.len() && !(#[trigger] all@[k]).itself,
                !null_list ==> exists|k: int| 0 <= k < all.len() && !(#[trigger] all@[k]).null_list,
            decreases all.len() - i,
        {
            if !all[i].itself {
                itself = false;
            }
            if !all[i].null_list {
                null_list = false;
            }
            i += 1;
        }
        let nulls = Nulls { itself, null_list, within: any.within };
        proof {
            assert forall|values: Seq<Value>|
                values.len() > 0 && of_one_type(values) && #[trigger] each_holds(all@, values) implies holds(
                nulls,
                coalesced(values),
            ) by {
                let at = lemma_coalesced(values);
                assert(holds(all@[at], values[at]));
                assert(covers(any, all@[at]));
                if is_null(values[at]) {
                    assert forall|k: int| 0 <= k < all.len() implies (#[trigger] all@[k]).itself && (values[at] is NullList
                        ==> all@[k].null_list) by {
                        assert(holds(all@[k], values[k]));
                    }
                } else {
                    lemma_same_within(nulls, any, values[at]);
                }
            }
        }
        nulls
    }
}

} // verus!

impl Clone for Nulls {
    fn clone(&self) -> Self {
        self.copy()
    }
}
