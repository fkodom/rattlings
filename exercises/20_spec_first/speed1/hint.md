The plain version does for each number what the spec's last line does for the first number of a
list: the list passes only if that number is below the limit, and the rest passes too.

So the loop's body is `if x >= limit { all = false; }`. The flag starts as `true`, and one
number that isn't below the limit turns it to `false` for good.
