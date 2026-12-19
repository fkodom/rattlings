An `unsafe` block doesn't settle what an unsafe function requires: the build asks for a proof.
Its error names the goal `unwrap_unchecked-requires`, which says `self ≢ None`, and `self` is
`value_in`'s parameter `option`. Nothing in `value_in` proves that, so its callers have to.

Write `requires { option ≢ None }` on a line of its own below the function's header, with the
body's `{` on the line below it.
