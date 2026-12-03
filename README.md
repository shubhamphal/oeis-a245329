# oeis-a245329

Lean 4 / Mathlib formalization resolving Zhi-Wei Sun's five-part supercongruence
and divisibility conjecture for the cubic binomial sequence
`a(n) = sum_{k=0}^n C(n, k)^3 (-8)^k` ([OEIS A245329](https://oeis.org/A245329),
July 18, 2014; also Conjecture 4.3 of Z.-W. Sun, *Ramanujan J.* 40 (2016),
511-533), together with modulo-`p^3` refinements for the `(6k + 5)`-weighted
alternating sum and the alternating first moment.

## Main results

Writing `H2(k) = sum_{j=1}^k 1 / j^2`, `B(m) = B_m(1/3)` for the `m`-th
Bernoulli polynomial at `1/3`, `q_p(2) = (2^(p - 1) - 1) / p`, `(p / 3)` for the
Legendre-Jacobi symbol modulo `3`, and `RatCong p r x y` for `x = y` or
`v_p(x - y) >= r`, the module `OeisA245329.lean` proves:

1. `OeisA245329.alternating_sum_mod_cube`: for every prime `p > 3`,
   `sum_{k=0}^{p-1} (-1)^k a(k) == (p / 3) - (p^2 / 12) B_{p-2}(1/3) (mod p^3)`.
2. `OeisA245329.alternating_harmonic_sq_sum_mod_prime`: for every prime `p > 3`,
   `sum_{k=0}^{p-1} (-1)^k a(k) H2(k) == B_{p-2}(1/3) (mod p)`.
3. `OeisA245329.alternating_reciprocal_sum_mod_prime`: for every prime `p`,
   `sum_{k=1}^{p-1} (-1)^k a(k) / k == -3 (2^p - 2) / p (mod p)`.
4. `OeisA245329.weighted_sum_div_odd` (cf. Y.-P. Mu and Z.-W. Sun, *Int. J.
   Number Theory* 14 (2018), Theorem 1.3): for every `n >= 1`,
   `sum_{k=0}^{n-1} (6k + 5)(-1)^k a(k) = n * m` for an odd integer `m`.
5. `OeisA245329.weighted_sum_mod_sq` and `OeisA245329.weighted_sum_mod_cube`:
   `sum_{k=0}^{p-1} (6k + 5)(-1)^k a(k) == 3p (mod p^2)` for every prime `p`,
   refined to `3p + p^2 (2 + 8 q_p(2)) (mod p^3)` for every prime `p > 3`.
6. `OeisA245329.alternating_first_moment_mod_cube`: for every prime `p > 3`,
   `sum_{k=0}^{p-1} k(-1)^k a(k) == -(5/6)(p / 3) + (1/2)p + (1/3)p^2(1 + 4 q_p(2)) + (5/72)p^2 B_{p-2}(1/3) (mod p^3)`.
7. `OeisA245329.oeis_a245329`: the complete five-part conjunction of Sun's
   conjecture.

Every exported theorem uses only the standard axioms `propext`,
`Classical.choice`, and `Quot.sound`.

## Repository layout

- `OeisA245329.lean` - self-contained definitions and proofs (9,396 lines).
- `Challenge.lean` and `Solution.lean` - statement/solution pair with
  `comparator.json` for kernel-level verification via `comparator`.
- `paper/oeis_a245329.tex` and `paper/oeis_a245329.pdf` - mathematical
  exposition.
- `formalization.yaml` - Palomar metadata (`v0.4`).

## Building

Requires Lean `v4.35.0-rc2` (specified in `lean-toolchain`) and Lake:

```sh
lake exe cache get
lake build
python3 scripts/check-lean-sources.py
ruby scripts/validate-formalization.rb formalization.yaml
```

## License

Apache-2.0 (see `LICENSE`).
