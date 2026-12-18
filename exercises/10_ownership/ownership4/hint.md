For a `&mut` parameter, a clause sees two values: `counter.old` at the call, and `counter.new`
when the function is done. The build's error names `main`'s goal `returns`, since `add_one`
promises nothing about the new counter.

Add the line `ensures { counter.new.count ≡ counter.old.count + 1 }` below the `requires` line.
