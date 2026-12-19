Nothing is known of a value behind a lock but its type, since any thread may have changed it.
A type's invariant holds for every one of its values, so it holds behind a lock too.

In `Tally`, below the field `count`, add the line `ghost fits: { count ≤ 200 },`.
