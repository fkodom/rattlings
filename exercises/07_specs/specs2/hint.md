A definition has a line for its name and type, and a line that says what it is. The build's
error says that `smaller` is declared but not defined: its second line is missing. (The error
also speaks of an `axiom`. That is no way out, since a crate may not declare one.)

`smaller` picks the other of the two numbers that `larger` picked. Add this line to
`specs/Lib.antt`: `smaller x y = cond (ltb x y) x y`.
