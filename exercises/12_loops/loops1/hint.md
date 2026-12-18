An invariant has to be true again after each turn. A turn takes `x` away from the numbers that
are still to come, so `so_far` has to grow by `x` for the two sides to stay equal.

Write `so_far += x;` in place of `so_far = x;`.
