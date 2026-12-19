The default tactic can't get from what `sum()` ensures to `specs.sum`, but it proves a loop
from its invariant. In `add_up`, write `let mut so_far = 0;`, then
`for &reading in readings { so_far += reading; }`, and give back `so_far`.

In `proofs/Invariants.antt`, write the two lines that the TODO there shows, with this claim in
place of the `..`: `λ now. now.so_far + sum now.reading-iterator ≡ sum now.readings.now`.
