`unwrap` panics on a `None`, and `#[total]` code has to prove that it never panics. The build's
error names a goal that ends in `-allowed`, which asks for that proof.

A `match` needs no such proof, since it says what to do in both cases. Write
`match price(slot) { .. }` with two arms: `Some(cost) => coins >= cost,` and `None => false,`.
