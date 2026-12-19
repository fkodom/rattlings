A clause can't say where a map has an entry, since no contract promises an order. It says what
the map has for a key: `lookup map (eqb key)` is `Some value`, or `None` if the key isn't there.

After `restock`, the new map has `count` for `item`. So write
`ensures this { lookup stock.new (eqb item) ≡ Some count }`.
