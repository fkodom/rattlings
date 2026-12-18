A case that the contract leaves at `⊤` is a case in which the function may do anything. Here
that is `None`, so `main` can't rule it out.

In the `ensures`, write `None ↦ budget < cost`. Now `main` proves and the body doesn't: change
its test to `budget < cost`.
