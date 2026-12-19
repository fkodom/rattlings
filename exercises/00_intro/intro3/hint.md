The build's error names two goals. `returns` is the goal of `intro2`, since 300 isn't 250. The
other starts with `overflow_add`. You didn't write that claim: Rattle adds it for each `+`, and
it says that the sum fits in the type. Here that is `(200 + 100) < (2 ^ 8)`, and 2^8 is 256.

200 + 100 is 300, which is more than a `u8` can hold. Pick a `b` for which 200 + `b` is 250.
