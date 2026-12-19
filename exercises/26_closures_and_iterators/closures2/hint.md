Calling a closure means proving what it requires, and `apply` can't know that of a closure
that it is handed. So it asks its own caller, who knows the closure: `F-Fn.pre change n` is
what `change` requires for the argument `n`.

Write `requires { F-Fn.pre change n }` on a line of its own, above the `ensures` of `apply`.
