The build's error names the goal `returns-clause-at_most`, so `at_most` is the promise that
the body breaks: some block gives back a number that is more than `high`. The line that the
error gives is where the whole `if` ends, and not the block at fault.

It's the middle block. When `n` is more than `high`, it has to give back `high`, and not `n`.
