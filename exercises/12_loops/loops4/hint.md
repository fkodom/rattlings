A goal in a loop's body knows only the invariant, so the invariant has to bound `count`: it,
plus the number of scores that are still to come, is at most the number of all the scores.

In `proofs/Invariants.antt`, put the claim that is there in parentheses, and add
`× (now.count + length now.score-iterator ≤ length now.scores.now)` before the `;`.
