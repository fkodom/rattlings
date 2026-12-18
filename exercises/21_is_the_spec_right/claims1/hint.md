A contract can be too weak and still prove. `result ≥ a` is true of `a` itself and of 255,
whatever `b` is. So `main` learns too little from it, and a body that returns `a` meets it.

Write `ensures { ((result ≡ a) ⊎ (result ≡ b)) × (result ≥ a) × (result ≥ b) }`. Now `main`
proves and the body doesn't, so change the body to `if a < b { b } else { a }`.
