# Direct far-field control for Stein blocking

The direct far-field theorem keeps the variance-normalization and cubic
local-remainder hypotheses of the original blocking CLT. Instead of summing
alpha-mixing bounds, it asks for a compact-uniform vanishing bound on the
actual complex integral

    E[sum_a Y_a exp(i t (S - T_a))].

This allows cancellation per summand or in the sum. Rowwise bounds on the
summands and local variables remain in place; the new theorem does not
formalize unbounded blocks, local Lindeberg truncation, or a Kolmogorov rate.
The alpha-mixing theorem and the older compatibility wrapper keep their
original public signatures.

## A separating bounded example (mathematical, not a Lean declaration)

In row n use 2n independent Rademacher signs and one independent fair bit H.
If H=0, activate the first n signs; if H=1, activate the last n. Divide active
signs by sqrt(n), set inactive terms to zero, and use T_a=Y_a. Then for every
outcome the sum of Y_a T_a is 1. Summing E[|Y_a| T_a²] gives 1/sqrt(n).
Conditionally on H and all signs other than sign a, changing sign a flips
Y_a and leaves S-T_a unchanged. Thus the far Fourier sum is zero at every
frequency. The distribution can also be obtained directly by conditioning
on H: each regime is the same normalized sum of n independent signs.

The natural near and far sigma-algebras that retain H both contain its
probability-1/2 event. Their alpha coefficient is at least 1/4, so using
those sigma-algebras the old displayed alpha bound does not tend to zero.
This does not assert that no different argument or choice of variables
could prove the same CLT.

## Replay the focused audit

```sh
lake build SteinGate.Lattice.BlockingCLT
lake env lean verify/BlockingFarFieldAudit.lean
scripts/test_verify.sh
```

The focused audit needs only the blocking module and its dependencies.
For all declarations, use `scripts/verify.sh --build`.
