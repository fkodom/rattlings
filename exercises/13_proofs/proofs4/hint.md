A caller knows only what a callee ensures. `smaller` ensures that its result is at most `a`,
which is `wanted` in the call. The goal needs it to be at most `b`, which is `coins`.

Both are true of the body, so make the clause say both:
`ensures { (result ≤ a) × (result ≤ b) }`.
