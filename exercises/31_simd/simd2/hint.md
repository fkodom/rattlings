A `+` on vectors is never a goal, since each lane wraps around: 200 + 100 comes out as 44. So
the build fails at `main`'s claim instead, with the goal `returns`.

Write `let brighter = levels.saturating_add(u8x4::splat(100));`, which stops at 255 in each
lane.
