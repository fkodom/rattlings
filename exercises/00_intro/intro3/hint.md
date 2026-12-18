The build's error names a goal that starts with `overflow_add`. You didn't write that claim:
Rattle adds it for each `+`, and it says that the sum fits in the type.

200 + 100 is 300, which is more than a `u8` can hold. Pick a `b` for which 200 + `b` is 250.
