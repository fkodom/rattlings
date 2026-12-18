An invariant is a fact that any function may assume of a value of the type. The open goal, which
starts with `overflow_sub`, needs such a fact: that `self.value` is at most 100.

Add this line to the struct, below `value: u8,`: `ghost in_range: { value ≤ 100 },`
