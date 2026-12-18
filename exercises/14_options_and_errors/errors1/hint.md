A `Result` is `Ok(value)` or `Err(error)`. A `?` after one gives the value inside an `Ok`, and
makes the function return an `Err` to its caller at once.

In `share`, write `Err(BillError::NoPeople)` in place of `Ok(0)`. In `each_pays`, `rest` is a
`Result` and not a number until the line reads `let rest = take_off(bill, discount)?;`.
