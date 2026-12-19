A function finds its first argument in the register `rdi`, and has to leave its result in
`rax`. The code as handed out never writes to `rax`, so the proof can't show that `x` is there.

Copy the argument over before the `ret`: write `machine_code [ mov rax rdi, ret ]`. The
destination comes first. Leave `proofs/Lib.antt` as it is.
