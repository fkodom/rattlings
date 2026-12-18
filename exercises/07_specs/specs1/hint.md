`cond (ltb x y) y x` is `y` if `x` is less than `y`, and `x` otherwise. So `larger x y` is the
larger of the two. The build's error names `best_bid`'s goal `returns`, since the body gives
back the smaller one.

Swap the two blocks: `if first < second { second } else { first }`.
