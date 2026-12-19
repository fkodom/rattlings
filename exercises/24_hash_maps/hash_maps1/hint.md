`get` gives an `Option<&u8>`, since the map may not have the key: `Some` of a reference to the
value, or `None`. The build's error says so: it expected a `u8` and found an `Option<&u8>`.

Replace the last line of `main` by a `match` on `goals.get(&10)` with two arms:
`Some(&count) => count,` and `None => 0,`.
