`thread::spawn` and `handle.join()` move a value between threads, but no fact about it.
`thread::join` runs two closures, the first of them on a new thread, and ensures what both ensure.

In `main`, replace the three lines above `kitchen + hall` with
`let (kitchen, hall) = thread::join(|| area(3, 4), || area(6, 5));`
