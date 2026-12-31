# Test: A field of a record declared with other fields, a key. (from tests/programs/types/a_record_with_other_fields.l)
# Table: people(id: Int, address: {city: Str, zip: Int}) = [(1, {"city": "Lyon", "zip": 69001}), (2, {"city": "Paris", "zip": 75011}), (3, {"city": "Lyon", "zip": 69007})]

People(id:, address:) :- people(id:, address:), id ~ Int, address ~ {city: Str, ...};
@OrderBy(Lyon, "id");
Lyon(id:) :- People(id:, address:), address.city == "Lyon";
@OrderBy(City, "city");
City(city:, n? += 1) distinct :- People(address:), city == address.city;
