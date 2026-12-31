# Imported by circular_imports.l, from the folder above: alone, it finds no lib/.
# Expect: error Imported file not found
import lib.two.B;
A(x:) :- B(x:);
