A ghost field is a goal wherever a value of its type is made. The open goal's name starts with
`invariant_of`, and it asks for `value ≤ 100` at `Percent { value }`, where `value` may be 250.

Test the value first: `if value > 100 { Percent { value: 100 } } else { Percent { value } }`.
Then each branch makes a `Percent` that is in range.
