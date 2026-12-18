The build proves each test before any of them runs, and a test has to prove the `requires` of
what it calls, as any caller does. The build's error names a goal that ends in `boxes-requires`:
it asks for a proof of `0 < 0`, and there is none.

Call `boxes(12, 1)` instead. Twelve things fill 12 boxes of one thing each.
