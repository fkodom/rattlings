A future can be dropped while it waits at an `.await`, and its `canceled` clause has to hold
there. The goal `await-Pause-canceled` asks for that, and it is false as the body stands: the
roll has already moved on when the future stops at the pause.

Move the line `roll.next = ticket + 1;` below the line `Pause { is_over: false }.await;`.
