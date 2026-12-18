A proof fills in a record that has a field for each goal. The build names the goal, `returns`,
and the fact that says which way the `if` went, `known.if-x-y.branch`.

So in the lines that `proofs/Lib.antt` shows, GOAL is `returns`, and PROOF is
`elim known.if-x-y.branch [ inl way ↦ grind_qf | inr way ↦ grind_qf ]`.
