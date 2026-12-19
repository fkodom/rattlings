A `HashMap`'s contracts promise no order of its entries, so nothing says which key comes first.
A `BTreeMap` keeps its entries sorted by their keys, and its contracts say so.

Write `BTreeMap` in place of `HashMap` three times: once in the `use` line, and twice in the
`let` line of `main`.
