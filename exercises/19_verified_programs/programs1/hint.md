`main`'s claim is proved from the contracts of the functions that it calls. The one of `change`
says that it gives back `paid - (first + second)`, if the two prices together are at most
`paid`.

Replace the `0` in `main` by `change(20, 7, 8)`. The build then proves that 7 + 8 is at most
20, which `change` requires, and that the result is 5.
