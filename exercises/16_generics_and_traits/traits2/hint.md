A trait's ghost member has no meaning until an impl defines it, so each impl owes a definition.
The build's error says that the impl for `Triangle` owes `Shape`'s `side_count`.

Give it as that block's first line, as `Polygon`'s impl does: `ghost side_count = { λ _. 3 };`
