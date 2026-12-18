A name in a clause's pattern never stands for a constant. `Some FINE` matches any `Some`, so
the contract says nothing of the amount, and `main` can't learn that it is 50.

Write the first case as `Some fine ↦ (fine ≡ types.FINE) × (speed > types.LIMIT)`. Now `main`
proves and the body doesn't: return `Some(FINE)`.
