A predicate gives back a claim, so a call of it can be a clause by itself. The build's error
names `remaining_of`'s goal `remaining-requires`: it has to prove `IsPercent` of whatever
`as_percent` gives back, and it sees only that function's contract.

Put `ensures { specs.IsPercent result }` on a line of its own, between the `-> u8` of
`as_percent`'s header and the `{` of its body.
