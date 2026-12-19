A closure borrows the variables that it captures, and a variable can't be assigned to while it
is lent. `move` in front of the bars makes the closure take its own copy of `bonus` instead, as
`bonus` is at that point.

Write `let first_half = move |points: u8| points + bonus;`.
