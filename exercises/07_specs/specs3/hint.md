A predicate gives back a claim, so a call of it can be a clause by itself. The build's error
names `remaining_of`'s goal `remaining-requires`: it has to prove `IsPercent` of whatever
`as_percent` gives back, and it sees only that function's contract.

Add the line `ensures { specs.IsPercent result }` between `as_percent`'s header and its body.
