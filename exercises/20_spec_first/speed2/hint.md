The contract didn't change, but a loop that returns early needs an invariant of its own. While
this loop is still running, every number that it has visited was below the limit, so the answer
for the whole slice is the answer for the numbers still to come.

In `proofs/Invariants.antt`, write
`loop-x = λ now. all_below now.limit now.x-iterator ≡ all_below now.limit now.items.now;`.
