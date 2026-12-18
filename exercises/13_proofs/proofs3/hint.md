Tactics do no induction. So a fact that takes induction is proved as a lemma, with a case for
each shape of the list, and the lemma itself for the shorter list as a fact.

In `proofs/Sums.antt`, the first `?` is `omega`, and the second is `omega (sum-append xs ys)`.
In `proofs/Lib.antt`, the rule set becomes `(auto, sum-append)`.
