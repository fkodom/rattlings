Passing a value to a function moves it there. The build's error says that this value may have
been moved, at the line that reads `book.pages` after the call.

Borrow the book instead. The function's header becomes `pub fn is_long(book: &Book) -> bool {`,
and the call becomes `is_long(&book)`. The function's body stays as it is.
