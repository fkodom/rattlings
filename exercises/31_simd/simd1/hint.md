A vector holds several numbers side by side, in lanes, and `+` adds two vectors lane by lane.

Below the first vector, write `let second_round = u8x4::from_array([10, 20, 30, 40]);`. Then
change the next line to `let totals = first_round + second_round;`. Lane 2 of that is 3 + 30.
