The text of the claim is `specs.echoed`, which `specs/Lib.antt` defines with `lines`: each
argument, and then the byte 10. That byte ends a line, and code writes it `b'\n'`.

In `lines`, in `src/main.rt`, push `b'\n'` in place of `b' '`. The proof in `proofs/` was
written for that program, so it fits again. `./rattlings` then runs the program with the
arguments of `arguments.txt`, which are `one` and `two`, and it prints each on a line.
