**Referee report: MO 451543 write-up** (checked by hand, no tools; I could not confirm that the Lean files compile, the MO metadata, or the wording of the asker's post)

## Verdicts

| Item | Verdict |
|---|---|
| Theorem 1 (all finite couplings) | **CORRECT** |
| Theorem 2 (independent additive noise) | **CORRECT** |
| x^4 counterexamples (three-atom, Bernoulli noise, symmetric) | **CORRECT**: every stated number re-derived |
| Lean definitions vs. the question | **Faithful** for finitely supported couplings; junk values are harmless; nothing is vacuous |

I found no mathematical error in the proofs. The issues below are one false heuristic sentence, some scope caveats and some unverifiable claims.

## What I re-derived

- **Quadratic case.** E[Y mu] = E[XY] = E[X^2], so Delta = alpha E(Y - mu)^2.
- **Three-atom x^4 example.** The martingale condition holds, mu(1) = 3/4, LHS = 37/128, RHS = 3/16 and E(Y - mu)^2 = 1/8.
- **Bernoulli noise example.** mu(99/100) = 0.099/0.108 = 11/12, LHS = 0.0227448 and RHS = 0.01942677 exactly.
- **Symmetric example.** RHS = 6·E X^2·E Z^2 + E Z^4 = 0.032, mu(±1) = ±49/58 and LHS ≈ 0.039908.
- **Family C.** The martingale condition holds, the atom gap is -h/(1 - eps), mu(b) = b - eps h/(1 + eps), the Delta(eps) formula is right and Delta'(0) = T(a, b). Only differentiability of f at a and b is used.
- **Theorem 2 family.** Three distinct atoms, the middle mu is right with m'(0) = -(1 - q)h/q, and the derivative is (1 - q)·2T + q[f(2b - a) - f(b) - h f'(b)]. Letting q -> 0+ is legitimate.
- **Step 2.** The three-point identity and the resulting quadratic formula are right.
- **Step 3.** Both witnesses work, and X = 0, Z = ±1 lies in the independent class.
- **Step 4.** Shift-averaging, differentiability of F_delta, the interpolation identity (F(1) - F(-1) = 2 beta, second difference = 2 alpha) and the pointwise limit are all right.
- **Bregman identity.** It follows from E D(X, Y) = E D(X, mu) + E D(mu, Y). Also D(u, v) - D(v, u) = 2T(v, u), so "asymmetry vanishes iff quadratic" is exactly (T).
- [Omitted from this public copy: a passage about a remark in an earlier draft on a question outside this package; see REVIEW-RESPONSES.md.]
- **One-sided inequalities in the alternative Step 4.** Signs and directions are right for family C.

## Issues

1. **False heuristic sentence (minor, not used in the proof).** "The first term is O(eps^2) for the couplings below" fails for the Theorem 2 family. The atom Y = 2b - a - eps h has mu = b and weight q·eps, so E D_f(mu, Y) is about q·eps·D_f(b, 2b - a), which is O(eps). Fix: restrict the sentence to family C. For merely differentiable f, "o(eps)" is the safe wording even there.

2. **Scope of "if and only if" for the original question (minor).** The Lean result and Theorems 1–2 are for finitely supported couplings.
   - "Only if" transfers to the general question, since discrete couplings are a subclass.
   - "If" for general couplings needs square-integrability, otherwise (1) can read ∞ - ∞. The write-up says this in one place, but the headline "the only convex functions that satisfy (1) are the quadratics" should carry the L^2 caveat.

3. **Lean coverage is partial in the check file (minor).** Only `not_comparison_pow_four`, `pow_four_in_class`, `comparison_iff_of_convex` and `indepComparison_iff_of_convex` are restated with unfolded definitions. `comparison_iff` and the two `_of_continuous` theorems appear only under `#print axioms`, so their statements are not independently pinned. The write-up's "continuity is enough" rests on those unpinned statements; add restatement `example`s.

4. **Junk values and vacuity (no defect found).**
   - `mu` returns 0/0 = 0 on a zero-weight y-fibre. Every atom in such a fibre has w = 0, so its term in `lhs` is multiplied by 0.
   - A zero-weight atom inside a positive-weight fibre contributes 0 to both the numerator and the denominator of `mu`.
   - `IsMart` at an x₀ outside the range reads 0 = 0.
   - n = 0 (or m = 0) is excluded by `IsLaw`, because the empty sum is not 1.
   - The hypotheses are satisfiable, so `Comparison` is not vacuous.
   - So `Comparison f` is exactly (1) over finitely supported couplings, and the "only if" direction cannot exploit junk.
   - In `IndepComparison`, repeated values in `a` or `z` are fine: the y-fibres merge by real equality and independence in law is preserved. `IsMart` is automatic there and is correctly omitted.

5. **Convexity hypothesis is redundant (cosmetic).** In the convex versions the "if" side gives alpha >= 0, and the "only if" side needs only continuity. Continuity itself could be weakened to local integrability.

6. **Alternative Step 4 is only sketched for Theorem 1.** The one-sided inequalities come from family C. For Theorem 2 the analogous one-sided computation plus the q -> 0 limit is not written out. It is labelled "paper only", so it is not a gap in the theorems.

7. [Omitted from this public copy: a passage about a remark in an earlier draft on a question outside this package; see REVIEW-RESPONSES.md.]

8. **Reference attribution is doubtful.** The Pythagorean identity is in Banerjee–Guo–Wang (2005). "Symmetric Bregman implies quadratic" is usually credited elsewhere (Bauschke–Borwein, or Boissonnat–Nielsen–Nock), as far as I recall. The write-up already flags the reference for a full-text check; in any case the one-line derivation in the write-up makes a citation unnecessary.

9. **Unverifiable here.** I could not check that the asker's |x| example lies in the independent-noise class, the asker's exact hunch, the score and answer count, or the "834 lines, no sorry, standard axioms" claim.

## Bottom line

Both theorems and all three counterexamples are correct, and the Lean encoding faithfully captures the discrete version of the question. Before posting, fix the O(eps^2) sentence (issue 1), add the L^2 caveat to the headline (issue 2), and pin the remaining theorem statements in the check file (issue 3).
