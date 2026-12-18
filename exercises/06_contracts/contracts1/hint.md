The first error names a goal that starts with `overflow_sub`: nothing says that `n` isn't 0.
Write `requires { 0 < n }` on a line of its own below the header, with the body's `{` below it.

Then `main` has the goal `count_down-requires`: each caller has to prove the clause, and 0
isn't more than 0. Call `count_down(10)`.
