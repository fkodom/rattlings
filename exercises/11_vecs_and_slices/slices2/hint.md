`get_elem? list i ≡ Some x` says that `list` has the value `x` at position `i`. The build's
error names `main`'s goal `returns`, since `value_at` promises nothing about its result.

Add the line `ensures { get_elem? items.now position ≡ Some result }` below the `requires` line.
