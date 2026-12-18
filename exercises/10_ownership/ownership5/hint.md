A value of a `Copy` type is copied where another would move, so it can be used again. The
build's error says that this value may have been moved, at the line that reads `point.x` after
the call of `mirror`.

Change the line above `pub struct Point` to `#[derive(Clone, Copy)]`.
