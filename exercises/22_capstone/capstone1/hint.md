Each piece makes the next one provable, so build after each and read which goal is open.

The invariant is `ghost within: { spent ≤ limit },`, and `pay` goes on with
`if cost <= room { self.spent += cost; }`. The contract of `pay_all` is
`ensures { budget.new ≡ specs.after_all budget.old costs.now }`, and its loop keeps
`after_all now.budget.old now.cost-iterator ≡ after_all now.args.budget.old now.costs.now`.
