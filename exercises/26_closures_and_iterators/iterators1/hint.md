The closure of a `map` is passed as `Unconditional`: it has to work for every value of its
parameter's type, and not only for those that the chain will hand it. `*pixel + 40` overflows
for any pixel above 215.

Write `.map(|pixel| pixel.saturating_add(40))`, which stops at 255.
