The build proves the machine code itself, and not only the reference. A function finds its
second argument in the register `rsi`. This code adds `rdx`, where a third argument would be,
and `sum` has none: nothing says what number is there.

Write `add rax rsi` in place of `add rax rdx`. Leave `proofs/Lib.antt` as it is.
