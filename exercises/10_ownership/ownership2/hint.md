A value may go out of scope only if its type has `Drop`. The build's error says that a value
that can't be dropped is lost, and it names the cure itself: give the type `Drop` by a derive.

Write `#[derive(Drop)]` on a line of its own, just above `struct Player`.
