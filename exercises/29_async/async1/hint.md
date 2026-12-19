A call of an `async fn` only makes a future, and nothing of its body has run yet. That is what
the build's error says: it expected a `u8`, and found a `future`.

`run` polls a future to its end and gives back its value. So `main`'s body is `run(double(21))`.
