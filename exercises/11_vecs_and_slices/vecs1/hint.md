Reading `scores[2]` has the goal that 2 is less than the vector's length. The build's error
names it, `in_bounds-value`, and calls the vector's list `deref.result.now` there. After two
pushes the length is only 2.

Add the line `scores.push(90);` below the other two pushes.
