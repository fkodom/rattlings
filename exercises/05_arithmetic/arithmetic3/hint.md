The build's error names a goal that starts with `overflow_sub`: `one - other` goes below 0
whenever `other` is the larger number.

Compare them first: `if one < other { other - one } else { one - other }`. In each block, the
build knows which number is the larger one.
