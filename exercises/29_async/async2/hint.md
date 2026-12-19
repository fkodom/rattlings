Inside an `async fn`, `.await` after a future waits for it and gives its value. Without it, a
call of `double` is only a future. Both errors are about the body's last line: what it returns
is a future, and so is `twice`, which it passes on.

Write `let twice = double(n).await;` and, on the last line, `double(twice).await`.
