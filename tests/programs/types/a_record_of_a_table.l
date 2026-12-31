# A column declared a record: its fields are read, compared and counted.
# Expect: valid
# Expect: rows Lyon = [(1,), (3,)]
# Expect: rows City = [("Lyon", 2), ("Paris", 1)]
# Table: people(id: Int, address: {city: Str, zip: Int}) = [(1, {"city": "Lyon", "zip": 69001}), (2, {"city": "Paris", "zip": 75011}), (3, {"city": "Lyon", "zip": 69007})]
People(id:, address:) :- people(id:, address:), id ~ Int, address ~ {city: Str, zip: Int};
@OrderBy(Lyon, "id");
Lyon(id:) :- People(id:, address:), address.city == "Lyon";
@OrderBy(City, "city");
City(city:, n? += 1) distinct :- People(address:), city == address.city;
