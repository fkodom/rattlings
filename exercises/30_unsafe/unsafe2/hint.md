`byte_at` follows a raw pointer, and its `requires` says what makes that safe: an index inside
the slice. The build's error names the goal `byte_at-requires`, with `index = len.result`. So
the call passes the slice's length, which is one past its last position.

Pass `bytes.len() - 1` instead.
