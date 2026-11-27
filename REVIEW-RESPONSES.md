# Reviews and responses (27 November 2026)

## Earlier reviews (of the mathematics and of the Lean statements)

These reviews saw earlier drafts, so their line numbers and file names (`proof.md`, `proof-clean.md`,
`Check451543.lean`) refer to those drafts. `proof-clean.md` was the working write-up, and `Check451543.lean` became
`Check.lean`.

- `reviews/math-fable-referee.md`: Fable, referee report on the proof. Verdict CORRECT for Theorems 1 and 2 and for
  all three x⁴ counterexamples, with the Lean definitions faithful.
- `reviews/math-astra-6.2.md`, `reviews/math-gemini-4-neon.md`: Astra 6.2 and Gemini 4 Neon, separate reviews of
  the proof and of the Lean statements. Both found the counterexamples and both theorems CORRECT.

**Omissions in the public copies.** Each of the three reports also commented on a remark in the earlier draft about
a question outside this package. That remark is not part of this package, so those passages are marked as omitted.
Nothing else was changed.

| # | Finding (who) | Response |
|---|---|---|
| 1 | "The first term is O(ε²)" (Bregman heuristic) is false for the independent family; for merely differentiable f even family C needs C¹ (Fable 1, Gemini §2) | **Fixed** (wording corrected again after the pre-publication review, row P1 below). NOTE.md §3.2 says o(ε) for family C when f is C¹, and gives the exact first-order term qε D_f(b, 2b − a) for the independent family. It also says the proofs do not use this heuristic. |
| 2 | The "only quadratics" headline needs the L² caveat for general couplings (Fable 2) | **Fixed.** NOTE.md §2 and §4 separate the finite theorems from the L² sufficiency, and note the ∞ − ∞ issue. |
| 3 | Only some theorem statements are restated in the check file (Fable 3) | **Fixed.** `Check.lean` restates `comparison_iff`, `comparison_iff_of_continuous`, `comparison_iff_of_convex`, `indepComparison_iff_of_continuous` and `indepComparison_iff_of_convex`. |
| 4 | Pin `mu` on `Fin n × Fin m` as well as on `Fin n`; add `#print axioms pow_four_in_class`; pin `IndepComparison` by `Iff.rfl`; optionally add ¬ IndepComparison x⁴ (Gemini §5) | **Done.** `Check.lean` pins `mu` by `rfl` on both index types and `IndepComparison` by `Iff.rfl`, prints the axioms of `pow_four_in_class`, and proves `not_indepComparison_pow_four` (from Theorem 2 and `pow_four_not_quadratic`). |
| 5 | The regularity hypothesis is redundant: X ≡ x₀ with two-point centred Z is an independent-noise coupling with LHS = 0, so (1) forces full convexity, not only midpoint convexity (Astra, Gemini §2; Fable 5 for the convex case) | **Verified and added** as NOTE.md Remark 6.1 (paper only). Since X is constant, μ(Y) = x₀ on every Y-atom of positive mass, so LHS = 0, and RHS ≥ 0 is the convexity inequality for weights (1 − λ, λ). The Lean theorems keep their hypotheses. |
| 6 | Dropped setup lines: the law of X in the asymmetric independent example, and the laws of X and Z in the Theorem 2 family; a truncated remark and an orphan line (Astra, Gemini §1.2, §3, §4) | **Not present in the source.** These were artifacts of the shortened copy sent to the reviewers. The source `proof.md` states P(X = 0) = 9/10, P(X = 1) = 1/10 (as "X ~ Bernoulli(1/10)"), and the full laws of X and Z for the Theorem 2 family. NOTE.md §2.1(b) and §3.3 now state them in full, and NOTE.md is self-contained. Both reviewers reconstructed exactly these laws and found the numbers exact. |
| 7 | "Convexity hypothesis is redundant ... continuity could be weakened" (Fable 5) | Superseded by row 5: no hypothesis is needed at all. |
| 8 | Alternative one-sided-derivative route for Step 4 is only sketched; specify c < d (Fable 6, Astra, Gemini) | **Removed.** NOTE.md uses only the averaging route, which is the one formalized. |
| 9 | Reference attribution for "symmetric Bregman ⇒ quadratic" is doubtful (Fable 8); priority for the specific implication should be left open (Astra) | **Fixed.** NOTE.md §7 calls it folklore, cites Nielsen–Nock (2009), who state it as known, and lists the functional-equation sources as background that we have not read in full. |
| 10 | "The asker's \|x\| counterexample is in this class" could not be checked from the attached files (Fable 9, Gemini §4) | **Checked** against the question: X is Rademacher and Y is X plus an independent Rademacher variable. `code/examples.py` reproduces LHS = 1/2 > RHS = 0. |
| 11 | CI and axiom claims could not be verified from the text (Astra, Fable 9) | `BUILD-LOG.txt` records a from-scratch build with the `#print axioms` output. |

## Pre-publication review of this package

Two separate referee reviews were run on the draft package: Astra 6.2 and Gemini 4 Neon. Neither saw the other's
review.

- **What they received**, in full and unshortened: the MathOverflow question text, README.md, NOTE.md,
  MO451543.lean, Check.lean, lakefile.toml, an interim BUILD-LOG.txt (a replay of the cached build of the same
  sources), CITATION.cff, .zenodo.json, code/examples.py, code/examples.out and the draft of this file.
- **What they were asked to check:** the mathematics (every number, both proofs, the remarks); faithfulness of the
  Lean statements to (1); soundness hygiene; the labelling of each claim as Lean-checked or paper-only; novelty
  wording and credits; and metadata against README and NOTE.
- **Where the raw reviews are:** `reviews/prepub-astra-6.2.md` and `reviews/prepub-gemini-4-neon.md`.

**Verdicts on the draft.** Both returned PUBLISH AFTER FIXES. Both re-derived all three x⁴ examples exactly and
found both theorem proofs, Remark 6.1 and the x log x example correct. Both found the Lean definitions faithful,
including the treatment of 0/0 in `mu`, repeated atoms, and pooled Y-values in the product coupling. Neither found
a soundness problem. Neither reviewer could run Lean; we rebuilt from scratch after the fixes (`BUILD-LOG.txt`).

| # | Finding (who) | Response |
|---|---|---|
| P1 | NOTE.md §3.2: "O(qε) for the independent family" is wrong as a joint bound (Astra: q = ε = t gives order t; Gemini: the first atom contributes Θ(ε²) at fixed ε). The correct statement is lim ε⁻¹ E D_f(μ(Y), Y) = q D_f(b, 2b − a) at fixed q. Also, "the asymmetry makes up for a nonnegative term" reverses the roles (Astra) | **Fixed.** §3.2 now gives the first-order term qε D_f(b, 2b − a) + o(ε) at fixed q, notes the order of limits, and says that (1) can fail only if the asymmetry term is negative and the nonnegative term does not offset it. |
| P2 | "Neither theorem implies the other" for Hu–Wang is not a proof of logical non-implication; on ℝ both select the quadratics, and the half-line example shows only one direction (Astra). "Convexity of J_f is a property of one random variable at a time" is misleading (Gemini) | **Reworded.** Remark 6.2, §7, README §4 and .zenodo.json now say: Hu–Wang characterise convexity of the functional W ↦ J_f(W) (on linear combinations of random variables); we characterise a comparison along a martingale chain; neither theorem implies the other; on ℝ both select the convex quadratics, so the two conditions coincide there only through the two characterisations; on (0, ∞), convexity of J_f does not imply (1) (x log x). The Hu–Wang hypothesis (measurable f) is stated. |
| P3 | The x log x example is checked in floating point, not exactly (Astra, Gemini) | **Fixed.** NOTE.md Remark 6.2 gives Astra's exact certificate 20 Δ_f = log(19¹⁹ 12¹² / (9¹⁹ 11¹² 2²²)), which we re-derived by hand. `code/examples.py` checks the sign by an integer comparison. README §2 now says which examples are exact. |
| P4 | Build evidence: the log was an interim replay, not a clean build (Astra, Gemini). Astra also asks for a build on Lean v4.33.1 / Mathlib 0df444a | **Fixed** for the package: `BUILD-LOG.txt` is now a from-scratch build of both modules on the pinned Lean v4.36.0 / Mathlib fc4f59e577. **Not applicable:** v4.33.1 / 0df444a is the CI of a different venue, named in the reviewers' generic instructions. This package pins v4.36.0 in `lean-toolchain`, `lakefile.toml` and `lake-manifest.json`, and claims only that version. |
| P5 | "Check.lean unfolds every definition" is inaccurate: `mu` stays folded in the restated theorems and is pinned separately (Astra, Gemini) | **Fixed** in README §3, NOTE.md §5 and .zenodo.json. |
| P6 | Metadata could be read as saying the explicit independent examples are in Lean (Astra, Gemini) | **Fixed.** README §1, CITATION.cff and .zenodo.json say that Lean proves the explicit three-atom violation and, through Theorem 2, the existence of an independent-noise violation, and that the displayed independent examples are checked in exact arithmetic in Python. |
| P7 | "Two- and three-atom couplings" miscounts the independent test, which is a product of two two-point laws with four joint atoms (Astra) | **Fixed** in README §1 and .zenodo.json. |
| P8 | Sufficiency should say "square-integrable coupling with E[Y \| X] = X" (Astra); "under weaker hypotheses" is wrong for differentiability, which is not weaker than convexity (Astra) | **Fixed** in NOTE.md §2 and §4, README §1 and §3, CITATION.cff and .zenodo.json. |
| P9 | CITATION.cff uses `name: Guy Blanc` (an entity field) for a person (Astra, Gemini); optionally credit the brainstorms in the abstract (Gemini) | **Fixed.** It uses `family-names`/`given-names` and `year: 2023`; the abstract credits the Gemini 4 Neon and Fable brainstorms. |
| P10 | NOTE.md §7 describes the pre-publication reviews before REVIEW-RESPONSES.md contained them (Gemini) | **Fixed.** This section and `reviews/prepub-*.md` are now included, and §7 states the verdict. |
| P11 | Unchecked externals: Guy Blanc's user id 509354; Hu–Wang author names and proposition numbers (Gemini, Astra) | **Checked.** The user id is from the StackExchange API record of the question. The arXiv API lists the authors of arXiv:2610.33786 as Lilian Hu and Ruodu Wang. Prop. 1 and Thm. 6 are as read by our literature check (sections 2 and 5 of the paper). |
| P12 | Dead bindings (`set m` in `rhs_sub_lhs_quadratic`, `d1`, `d5` in `ifam_psi`) (Gemini) | Harmless and left in place; the build has no linter warnings about them. |

---

# Part v1.1: the Gaussian follow-up (NOTE-gaussian.md)

## Reviews of the mathematics (first draft)

The first draft (`reviews/gauss-draft-proof.md`, with workspace scripts `rigor.py` and `lap17.py`) was refereed by
Fable (`reviews/gauss-fable-referee.md`) and then, separately, by Astra 6.2 (`reviews/gauss-astra-6.2.md`) and
Gemini 4 Neon (`reviews/gauss-gemini-4-neon.md`). All three found Theorems A and B and Corollary C correct. The table
lists every finding and what we did. "Verified" means we re-derived the claim ourselves before adopting it.

| # | Finding (who) | Response |
|---|---|---|
| G1 | The interval bound on F(0) in `rigor.py` is not sound: the cell endpoints `i*h` are rounded points (h = 4/8000 is not dyadic, and `iv.dps` does not change `mp.dps`), so the cells and the width `iv.mpf(T)/n` do not match (Astra §5, Gemini §6) | **Fixed twice.** (i) The primary proof of F(0) < 0 is now analytic (Lemma 3, next row), with its four normal constants certified in exact rational arithmetic (`code/gauss/f0_rational.py`, standard library only). (ii) `code/gauss/f0_interval.py` rebuilds the interval certificate as Astra suggested: exact dyadic cells [i, i + 1]·2⁻¹¹ built in interval arithmetic, exact width, 113-bit outward rounding, Horner form. It gives F(0) ≤ −0.12927. |
| G2 | Analytic proof of F(0) < 0 through F(0) = 3(E m(Z)⁴ − 1) and E m(Z)⁴ < 0.996 (Astra §5) | **Verified and adopted** as Lemma 3. We re-derived every step: the identity (now also Lean `H_decomp` plus Stein), the central bound m² ≤ 2/27 (Lean), the factorization m = (y − 1/y)·2y⁴/(2y⁴ + 1) and the tail bounds 7/50 and 29/50 (Lean, via positive Taylor coefficients), and E[(Z − 1/Z)⁴; \|Z\| ≥ 1] = 56q/3 − 8p (sympy, `algebra.py`). Astra's rounded constants are true but tight (q = 0.15866 < 0.1587); we replaced them by exact enclosures, which give E m(Z)⁴ ≤ 0.99082. |
| G3 | The sign counts S⁻ force only F ≤ 0, not F < 0, because S⁻ ignores zeros (Astra §4, Gemini §5) | **Fixed.** Lemma 2 (next row) gives F < 0 directly. The variation-diminishing argument survives only as Remark (i) of NOTE-gaussian.md §3, which says it gives F ≤ 0. (The draft's Step 4(v) did state F ≤ 0, and its Step 5 got Δ > 0 separately; the claim of strict negativity from sign counts was in our review brief.) |
| G4 | Direct proof of F < 0: F(x) = 2e^{−x²/2}∫₀^∞ Hφ cosh(xy) dy < e^{−x²/2} cosh(xr) F(0) for x ≠ 0 (Astra §4) | **Verified and adopted** as Lemma 2. The pointwise inequality H(y)(cosh(xy) − cosh(xr)) ≤ 0, its strict form, and the existence of r ∈ (0, 1) with the sign pattern of H are Lean theorems (`exists_root`, `cosh_comparison`, `cosh_comparison_strict`; combined in `Check.lean` as `gauss_pointwise`). Total positivity and the tail asymptotics are no longer used in the proof. |
| G5 | The positive-lobe figure "+0.53" is wrong: \|y\| ≤ 1/4 alone contributes more than 0.95 (Astra §5) | **Fixed.** The correct split is ∫_{\|y\|<r} Hφ = +2.145170 and the rest −2.289238 (`f0_interval.py`, quadrature, for orientation only). The figure is not used in any proof. |
| G6 | `rigor.py` counts roots only up to 10⁶ despite its label; the Cauchy bound 1 + 888/128 < 8 makes this harmless (Astra §3, Gemini §6) | **Fixed.** `algebra.py` counts roots on (0, 8] and states the Cauchy bound. Lemma 1 does not need the count. |
| G7 | `lap17.py` is uncertified floating point, and truncating the nonnegative integrand is the unsafe direction for a counterexample (Astra, Gemini §10) | **Fixed.** `code/gauss/laplace_cert.py` uses Astra's certificate: g = N⁴/D³ satisfies g'' = g/b² + 12Dμ²(μ')² ≥ 0 between atoms (we re-derived this from D'' = D/b², N'' = N/b²), so trapezoid sums are upper bounds; the exterior integrals are exactly b·g(±M) (proposed by both Astra and Gemini; nothing is truncated). Interval arithmetic at exact rational nodes gives Δ_{x⁴} ≤ −0.06788 for the 17-atom law and ≤ −1.00689 for the 73-atom law. |
| G8 | "Whether Laplace noise suffices for x⁴ is not settled" contradicts the Laplace section (Astra, Gemini §10) | **Fixed.** NOTE-gaussian.md §5.3 lists only the cases that are open (uniform and triangular noise; x⁶, x₊³, \|x\|³ under Gaussian noise). |
| G9 | Corollary C: the slack is not translation invariant; the identity is Δ_f(X + a) = Δ_{f(·+a)}(X) (Astra). For x², Δ = E(Y − μ)² (Astra). A combination needs the moment hypothesis of every active term, e.g. cosh needs both E e^{±cX} < ∞ (Gemini §9, Fable 6) | **Fixed** in NOTE-gaussian.md §1 and §4, both identities verified. |
| G10 | Theorem B: the pull-out step needs only W and e^a W integrable (Gemini §8, Astra); the constant e^{−c²σ²/2} is sharp for X ~ N(0, v), v → ∞ (Gemini §8) | **Verified and added.** NOTE-gaussian.md §2 gives the integrability argument and the sharpness computation, and that Y − cσ² is the best shift for the argument. |
| G11 | The heuristic section's converse minimax claim and its identification of least favourable priors do not follow from convexity and homogeneity (Astra); "any valid estimator must have m ~ y − 1/y" and the generalized Bayes estimator of dx/\|x\| are formal (Fable 7) | **Fixed.** NOTE-gaussian.md §7 labels the converse as unverified, describes the priors only as numerical near-minimizers, says "suggests" for the asymptotics, and drops the generalized-Bayes sentence. |
| G12 | x²F(50) was reported as −8.0401; the correct value is −8.0319 (Fable 1) | **Fixed** (already in the reviewed draft). `f0_interval.py` gives −8.03190, matching −8 − 79.5/x² − 609/x⁴. |
| G13 | The normalisation of the x^{2k} small-noise coefficient looks off by k(2k − 1)/2 (Fable 7) | **Removed.** NOTE-gaussian.md no longer states a coefficient; x⁶ is listed as open. |
| G14 | Presentation: list the Bernstein and Taylor coefficients; S⁻ wording; the strictness line; label Theorem A as computer-assisted at F(0) (Fable 2–5) | **Done.** Lemma 1 lists both certificates. Strictness now follows from F < 0 everywhere, so the monotonicity argument for μ (and the Hatsell–Nolte identity μ' = Var(X \| Y)) is no longer needed. NOTE-gaussian.md §6 names the one computer-assisted step. |
| G15 | Lean suggestions: a 4×4 determinant proof of the sign count; a Lean Riemann-sum proof of F(0) < 0 (Gemini §5, §6) | **Not adopted.** Lemma 2 replaces the sign count, and its pointwise part is in Lean. The normal-distribution constants of Lemma 3 are certified in exact rational arithmetic outside Lean; formalizing the Gaussian integrals is left open (NOTE-gaussian.md §6). |
| G16 | Gemini's text gives Q(1) = −305 and E X² ≈ 3.651 for the 17-atom law | Minor slips in the review, not in the draft: Q(1) = −405 and E X² = 3.64923501787 (exact). Neither affects any argument. |
| G17 | Novelty cannot be certified from memory; known ingredients: Banerjee–Guo–Wang 2005, Stein 1981, Karlin 1968, Brown–Johnstone–MacGibbon 1981, Tweedie; Theorem B may be folklore (Astra, Gemini) | NOTE-gaussian.md §8 reports our searches, credits Banerjee–Guo–Wang, Stein, Karlin, Schoenberg and Brown–Johnstone–MacGibbon, and says Theorem B may be folklore. Tweedie's formula is not credited because the final proof no longer uses it. |

**Credit.** Lemma 2, the bound in Lemma 3 and the Laplace certificate are Astra 6.2's proposals, and the sharpness
of Theorem B is Gemini 4 Neon's. NOTE-gaussian.md §9 says so.

## Re-check of the fixed proof by Fable

Fable re-checked the rewritten NOTE-gaussian.md, `Gauss451543.lean` and the certificate scripts
(`reviews/gauss-fable-recheck.md`). Verdict: Theorems A and B, Corollary C and both contrasts CORRECT, including
Lemma 2, every number in Lemma 3, the soundness of all three certificates, and the convexity formula for the Laplace
certificate. Its fixable points and our responses:

| # | Finding | Response |
|---|---|---|
| R1 | `f0_interval.out` was stale (produced before the last edit of the print statements) | **Fixed.** Regenerated; every `.out` file is now produced by `code/gauss/run_all.sh` from the committed scripts. |
| R2 | `laplace_cert.py` defaulted to 200 nodes per unit, which would not certify the quoted −0.0678 | **Fixed.** The default is 1000, the run quoted in the note; `laplace73.txt` is opened relative to the script. |
| R3 | E m(Z)⁴ ≤ 0.99081870714 does not follow from the ten-digit enclosures printed in the note | **Fixed.** The note says the figure comes from the script's exact enclosures and that the printed ones give 0.99082. `f0_rational.py` now prints certified upper values (rounded up), asserts the bracketing preconditions, and states what it assumes (Machin's formula, the Taylor series, the alternating-series bound). |
| R4 | The digits of Δ_{\|x\|} were truncated wrongly | **Fixed:** −0.15067956669 (rounded), enclosed in [−0.150679566688, −0.150679566687]. |
| R5 | Remark (ii): state the dominating function | **Fixed.** |
| R6 | `bregman_gap` exports only the sign, not the factorization | **Fixed.** New Lean lemma `bregman_factor`, restated in `Check.lean`. |
| R7 | "Every algebraic identity and pointwise inequality machine-checked" is too strong (the 56q/3 − 8p expansion, boundedness of m' and H, the g'' formula, the Corollary C algebra are not in Lean) | **Fixed** in NOTE-gaussian.md §6 and README §1.1: "those listed in the table". The 56q/3 − 8p expansion is checked by sympy (`algebra.py`); the others are derived in the note. |
| R8 | §8 calls E D(Y, X) "the risk of the observation itself" | **Fixed:** "the forward Jensen slack E Y⁴ − E X⁴". |
| R9 | (x − a)⁴ in the statement, (x + a)⁴ in the proof | **Fixed** (a ranges over ℝ). |
| R10 | Confirm the Lean file compiles on the pinned toolchain | This repository pins Lean v4.36.0 / Mathlib `fc4f59e…` (not the Left to Solve CI pin); `BUILD-LOG.txt` is a from-scratch build on that pin. |

## Pre-publication reviews of the v1.1 delta

Two separate referee reviews of the v1.1 delta were run, by Astra 6.2 and Gemini 4 Neon; neither saw the other's.
They received, in full: NOTE-gaussian.md, Gauss451543.lean, Check.lean, lakefile.toml, README.md, the diff of
NOTE.md, CITATION.cff, .zenodo.json, this part of REVIEW-RESPONSES.md, BUILD-LOG.txt, every script and output in
`code/gauss/` except the data file `laplace73.txt`, the first draft and the four earlier Gaussian reviews. Raw
reports: `reviews/prepub-v1.1-astra-6.2.md` and `reviews/prepub-v1.1-gemini-4-neon.md`.

**Verdicts.** Both returned PUBLISH AFTER FIXES. Both re-derived Lemmas 1–3, Step 4, Theorem B (including the best
shift and sharpness), Corollary C and both contrasts and found them correct. Both found all three certificates sound
in their internal assertions, the Lean statements faithful, with no vacuity or junk-value issue, and the build
evidence consistent with the repository pin. The findings and our responses:

| # | Finding (who) | Response |
|---|---|---|
| V1 | E X² = 3.649235018 and E X⁴ = 199.096291413 are labelled exact but are 9-digit roundings; the exact values are 3.64923501787 and 199.09629141280012531 (Astra, Gemini) | **Fixed** in NOTE-gaussian.md §5.2 and G16. `laplace_cert.py` now prints both moments as exact fractions. |
| V2 | Several printed bounds in the `.out` files use round-to-nearest, so a few printed inequalities are literally false (e.g. "π in [3.141592653590, 3.141592653590]", "P(\|Z\| < 1) ≤ 0.682689492137") (Astra, Gemini) | **Fixed.** `f0_rational.py` prints every lower bound rounded down and every upper bound rounded up (exact floor and ceiling of Fractions). `f0_interval.py` and `laplace_cert.py` print the exact upper endpoint of the interval (via `mpmath.libmp.to_rational`) rounded up. All `.out` files regenerated. The decisions were already exact interval or Fraction comparisons. |
| V3 | `run_all.sh` does not propagate failures (Astra) | **Fixed** (`set -e`). |
| V4 | The 73-atom data file was not in the review packet; its atom count, half-grid support and raw sum are unchecked (Astra, Gemini) | `laplace_cert.py` now asserts 73 atoms, atoms in ½ℤ ∩ [−20, 20] and the raw sum 1.0000000003, and the file is in the repository. (Its omission from the packet was ours.) |
| V5 | The orphan value −0.0679129 is not reproduced by any committed script (Gemini) | **Removed**; only the certified bound Δ ≤ −0.06788 is quoted. |
| V6 | State σ > 0 in standalone summaries; qualify the strict cosh comparison by x ≠ 0 in README; a/c is undefined at c = 0 (Astra) | **Fixed** in NOTE-gaussian.md §1–2, README §1.1, CITATION.cff and .zenodo.json. |
| V7 | `Check.lean` does not restate `hasDerivAt_m_cube` and `H_decomp`, so "restates the Lean facts" is too broad (Astra, Gemini) | **Fixed.** Both are now restated with explicit formulas (rebuilt; `BUILD-LOG.txt`). NOTE-gaussian.md §6 lists the helper lemmas that enter only through `gauss_pointwise`. |
| V8 | The Contrast 1 row of the table in §6 is broken by the unescaped \|x\| (Astra) | **Fixed.** |
| V9 | The narrowed Lean-scope wording (R7) was not carried into CITATION.cff and .zenodo.json; add Fubini to the unformalized list; say that the two certificates are for the sign of F(0), and that the contrasts are computer-assisted too (Astra, Gemini) | **Fixed** in both files, and in NOTE-gaussian.md §6 and README §1.1. |
| V10 | Credits: the constants 4/729, 0.14 and 0.58 in Lemma 3 are Astra's, not ours; the exterior Laplace integrals were proposed by both Astra and Gemini; CITATION.cff omits Gemini's v1.1 credit; §9 omits the Fable re-check (Astra, Gemini) | **Fixed** in NOTE-gaussian.md §3 and §9, README §4, G7, CITATION.cff and .zenodo.json. |
| V11 | G17 says §8 credits Tweedie, but §8 does not (Astra) | **Fixed:** G17 now says Tweedie is not credited because the final proof does not use it. |
| V12 | README's "unanswered as of 27 November 2026" is stronger than §8's account (Astra) | **Fixed:** "no answer other than ours when last checked, 27 November 2026". |
| V13 | "There is no overlap" with Li–Zadik should be the precise statement that their bounds do not imply Theorems A or B; Theorem B is stronger than the forward-slack comparison (Astra) | **Fixed** in NOTE-gaussian.md §8 and .zenodo.json. |
| V14 | Full citations for Schoenberg (1951) and Zellner (1986) (Astra, Gemini) | **Added** (DOIs checked on Crossref) to NOTE-gaussian.md, CITATION.cff and .zenodo.json. |
| V15 | (x − a)⁴ versus (x + a)⁴ across files (Gemini) | **Aligned** to (x + a)⁴. |
| V16 | The Fable re-check did not see `laplace73.txt` (Astra) | Stated in NOTE-gaussian.md §9. The 73-atom law is the secondary example; the 17-atom law is fully displayed in the note. |
| V17 | No build on the Left to Solve CI pin (Lean v4.33.1 / Mathlib 0df444a); the file uses recent names (`push Not`, `HasDerivAt.fun_pow`, `pow_le_one₀`, `div_le_iff₀`) (Astra, Gemini) | **Not done, by design.** This repository is pinned to Lean v4.36.0 / Mathlib `fc4f59e…` (`lean-toolchain`, `lake-manifest.json`) and is not a Left to Solve submission. README §3 now says that the Gaussian file has been built only on this pin. |
| V18 | `abs_m_le` states m² ≤ y², the squared form of \|m\| ≤ \|y\|; `exp_case` is a weak inequality and the strict slack is a paper step; `gauss_pointwise` omits H(±r) = 0 (Astra, Gemini) | Noted. NOTE-gaussian.md §3 now says that `abs_m_le` is stated as m² ≤ y², and strictness for c ≠ 0 is argued on paper (§2). H(±r) = 0 is not used. |
