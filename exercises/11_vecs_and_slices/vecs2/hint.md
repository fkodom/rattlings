`pick` can't know how long its caller's vector is, so it has to ask. The build's error names a
goal that starts with `in_bounds`: that `position` is less than the length of `items`. The
goal calls that list `deref.result.now`, and in a clause it is `items.now`.

Write `requires { position < length items.now }` on a line of its own below the function's
header, with the body's `{` on the line below it.
