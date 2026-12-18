A measure is a number that gets smaller with every turn, and that can't go below zero. Each
turn of this loop takes one from `left`, and the loop stops once `left` is zero.

In `proofs/Invariants.antt`, add the line `loop-left-measure = λ now. now.left;` below the
invariant.
