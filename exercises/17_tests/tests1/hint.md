A test passes if it returns, and fails if it panics. `assert!` and `assert_eq!` panic when what
they check doesn't hold, and do nothing when it does.

In `an_ordinary_year`, write `assert!(!is_leap_year(2023));`. In `days_in_a_leap_year`, expect
366 days, since 2024 is a leap year.
