A test when the program runs gives the build the fact that it needs. The build's error names a
goal that starts with `in_bounds`. A `requires` clause can't settle it here, since the last
test calls the function with a position past the end.

Write `if position < items.len() { items[position] } else { 0 }` as the function's body.
