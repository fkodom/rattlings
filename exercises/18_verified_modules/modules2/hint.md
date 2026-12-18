An invariant reaches other crates only through an `ensures`. `free_places` needs to know that
`garage.cars()` is at most 10, and the contract of `cars` says only that it's the garage's
number.

In `parking/src/lib.rt`, add a line below the `ensures` of `cars`:
`ensures at_most_ten { result ≤ 10 }`. The build proves it from the invariant `fits`.
