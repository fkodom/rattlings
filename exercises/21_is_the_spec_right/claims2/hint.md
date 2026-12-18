A `requires` that no caller can meet makes every claim of its function true, and the function
useless. The build's error is about the call in `main`: it can't prove the `requires` of
`share` there, which would be `3 < 0`.

Write `requires { count > 0 }`. Now `main` proves and the body doesn't, so change the body to
`total / count`.
