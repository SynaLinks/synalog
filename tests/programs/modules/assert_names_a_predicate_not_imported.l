# The same assertion without the import: nothing defines Product here, so
# the assertion would never be checked, and the verifier refuses it.
# Expect: status Restock.stocked pending
# Expect: error Invalid assertion 'Restock.stocked': undefined predicate 'Product'
# Expect: dependencies Restock = ['Product']
@Assert(Restock, stocked: "∀ s, Restock s → ∃ n p, Product s n p");
@OrderBy(Restock, "sku");
Restock(sku:) :- sku in ["a1", "c1"];
