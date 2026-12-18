The invariant says how far the loop has come: the larger of `best` and the largest number that
is still to come is the largest of all the numbers.

In `proofs/Invariants.antt`, write
`loop-x = λ now. max now.best (largest now.x-iterator) ≡ largest now.items.now;`
