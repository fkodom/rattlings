A comparison of two vectors gives a mask, which has a `bool` for each lane. The build proves
that code against the plain spec, since a clause sees a vector as the list of its lanes.

In place of `true`, write `readings.simd_lt(limits).all()`.
