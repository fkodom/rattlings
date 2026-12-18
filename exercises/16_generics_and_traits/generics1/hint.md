A type parameter stands for any type, linear ones too, so a function may not drop a `T`. The
build's error says that a value that can't be dropped is lost.

A bound on the parameter leaves out the types that can't be dropped: `pub fn pick<T: Drop>(`.
