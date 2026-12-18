The build's error names a goal that starts with `cast`: nothing proves that the sum, which
can be as much as 510, fits in a `u8`.

`level.saturating_add(amount)` adds the two `u8`s and stops at 255. It replaces the whole
line, casts and all.
