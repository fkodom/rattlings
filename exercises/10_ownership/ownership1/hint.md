A linear value has to be used up before it goes out of scope, and reading a field doesn't do
that. The build's error says that a value that can't be dropped is lost: the ticket is still
whole when `main` ends.

Replace the last line of `main` by two: `let Ticket { seat } = ticket;` and then `seat`.
