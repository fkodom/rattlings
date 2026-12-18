The build's error names a goal that starts with `overflow_add`: nothing proves that the sum of
two `u8`s fits in a `u8`. The cast comes after the sum, so it can't help.

Cast each number before adding them: `first as u16 + second as u16`.
