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
