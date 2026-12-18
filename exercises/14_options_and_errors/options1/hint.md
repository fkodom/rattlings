An `Option<u32>` is `None` when there is no answer, and `Some(n)` when the answer is `n`.

The build's error names a goal that starts with `nonzero_div`, which asks for a proof that `b`
isn't 0. Test `b` with an `if`: give `None` if `b == 0`, and `Some(a / b)` in the `else` block,
where the build knows that it isn't.
