The build's error names `main`'s goal `returns`: that its result is 42. For that proof the
build has only `double`'s contract, which says nothing about what `double` gives back.

Add the line `ensures { result ≡ n + n }` below `double`'s `requires` line.
