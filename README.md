# Unconditional Linear Lower Bounds on $\Omega(n)$ in Terms of $\omega(n)$ for Odd Perfect Numbers

[![CI](https://github.com/p-gourseaud/odd_perfect_bigomega_linear_bounds/actions/workflows/ci.yml/badge.svg)](https://github.com/p-gourseaud/odd_perfect_bigomega_linear_bounds/actions/workflows/ci.yml)
[![Palomar](https://data.palomar-registry.org/badges/PALOMAR-2026-12-24-000091.svg)](https://palomar-registry.org/entry.html?id=PALOMAR-2026-12-24-000091)
[![Lean 4](https://img.shields.io/badge/Lean_4-v4.37.0-3B82F6)](lean-toolchain)
[![License: Apache-2.0](https://img.shields.io/badge/License-Apache--2.0-2EA44F)](LICENSE)

Standalone, unconditional Lean 4 (`v4.37.0`) + Mathlib formalization of two linear lower bounds relating $\Omega(n)$ (number of prime factors counted with multiplicity) to $\omega(n)$ (number of distinct prime factors) for odd perfect numbers (`Nat.Perfect n`), verified via `lake comparator` (Lean's kernel, `con-ron`, and `nanoda`) and **registered on [Palomar](https://palomar-registry.org/) as [`PALOMAR-2026-12-24-000091`](https://palomar-registry.org/entry.html?id=PALOMAR-2026-12-24-000091)** (`v1`, 24 December 2026; Mathlib-only statement dependencies; [submission form](https://submit.palomar-registry.org/)).

This proof first appeared in the author's parent Lean 4 repository [`p-gourseaud/perfect-number`](https://github.com/p-gourseaud/perfect-number) (commit `7756f11ddf400c80dde7e0d6904807c247d44ec0`, files `strategy/Strategy/Proofs/EisensteinPhi3.lean`, `Phi3LinkingMap.lean`, and `BigOmegaLinearBounds.lean`, archived at Zenodo DOI [`10.5281/zenodo.25443766`](https://doi.org/10.5281/zenodo.25443766)). The present repository extracts only its minimal 4-module unconditional dependency closure for standalone `lake comparator` verification.

## Main Statements (`Challenge.lean` — Zero Custom Definitions)

All statements in [`Challenge.lean`](Challenge.lean) use exclusively standard Mathlib definitions (`Nat.Perfect`, `Odd`, `Nat.primeFactors`, `Nat.primeFactorsList`), with zero custom definitions and zero external hypotheses. Because `Nat.Perfect n` requires $0 < n$ (and `Odd n` forces $n \ge 3$), the degenerate $n = 0$ case is excluded and `n.primeFactors.card` and `n.primeFactorsList.length` coincide with $\omega(n)$ and $\Omega(n)$ throughout the stated domain:

1. **General unconditional linear lower bound** (`OddPerfectBigOmega.odd_perfect_bigOmega_ge_51_19`):
   $$\forall n \in \mathbb{N},\quad \mathrm{Odd}(n) \implies \mathrm{Perfect}(n) \implies 51\,\omega(n) \le 19\,\Omega(n) + 96,$$
   i.e., $\Omega(n) \ge \frac{51}{19}\,\omega(n) - \frac{96}{19} \approx 2.68421\,\omega(n) - 5.05263$.
2. **Case $3 \nmid n$ unconditional linear lower bound** (`OddPerfectBigOmega.odd_perfect_not_three_dvd_bigOmega_ge_78_29`):
   $$\forall n \in \mathbb{N},\quad \mathrm{Odd}(n) \implies \mathrm{Perfect}(n) \implies 3 \nmid n \implies 78\,\omega(n) \le 29\,\Omega(n) + 69,$$
   i.e., $\Omega(n) \ge \frac{78}{29}\,\omega(n) - \frac{69}{29} \approx 2.68966\,\omega(n) - 2.37931$.

## Literature Context

| Reference | General Bound | $3 \nmid n$ Bound | General / $3 \nmid n$ Slopes |
| :--- | :--- | :--- | :---: |
| Euler (1849) | $2\omega(n) - 1$ | $2\omega(n) - 1$ | $2.00000$ / $2.00000$ |
| Ochem & Rao (*Math. Comp.* 83, 2014) | $\frac{18}{7}\omega(n) - \frac{31}{7}$ | $\frac{8}{3}\omega(n) - \frac{7}{3}$ | $2.57143$ / $2.66667$ |
| Zelinsky (arXiv:1810.13063, 2018) | $\frac{66}{25}\omega(n) - 5$ | $\frac{302}{113}\omega(n) - \frac{286}{113}$ | $2.64000$ / $2.67257$ |
| Clayton & Hansen (*Integers* 23, #A79, 2023) | $\frac{99}{37}\omega(n) - \frac{187}{37}$ | $\frac{51}{19}\omega(n) - \frac{46}{19}$ | $2.67568$ / $2.68421$ |
| **This formalization** | **$\frac{51}{19}\omega(n) - \frac{96}{19}$** | **$\frac{78}{29}\omega(n) - \frac{69}{29}$** | **$2.68421$ / $2.68966$** |

Both inequalities strictly improve the bounds of Clayton and Hansen (2023) for every $\omega(n) \ge 0$ (by $(6\omega(n)+1)/703$ in general and $(3\omega(n)+23)/551$ when $3 \nmid n$), building on the Eisenstein-integer framework of Hansen & Nielsen (*Integers* 22, #A71, 2022) and Cody S. Hansen's 2025 BYU MS thesis (ETD 10748). Literature was compared against the cited works above; no claim of exhaustive literature coverage beyond them is made.

## Proof Architecture

The advertised statements are formulated directly over $\mathbb{N}$; the unconditional proof (`0 sorry`, axioms `[propext, Quot.sound, Classical.choice]`, zero real numbers) is structured across four modules in [`Proofs/`](Proofs/) combining elementary $\mathbb{N}/\mathbb{Z}$ arithmetic, finite-field modular arithmetic in `ZMod`, and `decide`/`norm_num` finite case checks:

- **[`Proofs/Euler.lean`](Proofs/Euler.lean)** (`canonical_decomposition`): self-contained proof of Euler's odd perfect number theorem $n = p^\alpha m^2$ ($p \equiv \alpha \equiv 1 \pmod 4$, $\gcd(p, m) = 1$, $p$ prime) and basic $\sigma(q^e)$ identities.
- **[`Proofs/EisensteinPhi3.lean`](Proofs/EisensteinPhi3.lean)**: explicit model `Eis` of the Eisenstein integers $\mathbb{Z}[\omega]$ ($\omega^2 + \omega + 1 = 0$) over $\mathbb{Z} \times \mathbb{Z}$ (zero global typeclass instances, `decide`-checked small unit/norm cases), proving Euclidean division (`eis_euclid_step`), Bézout's identity (`eisBezout`), prime divisibility, disjointness of the prime classes $Q_1 = \{r \text{ prime} : \exists\, q \text{ prime},\ q \ge 5,\ q \equiv 2 \pmod 3,\ r = q^2+q+1\}$ (`IsQ1Prime`) and $Q_2 = \{r \text{ prime} : \exists\, q \text{ prime},\ q \equiv 1 \pmod 3,\ 3r = q^2+q+1\}$ (`IsQ2Prime`) (`disjoint_Q1_Q2`), exclusion of all two-factor products in $Q_1 \cup Q_2$ representing either $s^2+s+1$ (`no_phi3_eq_prod_two_Q12`) or $3s^2+3s+1$ (`no_phi3_div3_eq_prod_two_Q12`), and exclusion of three-factor products representing $s^2+s+1$ alone for the class patterns $(Q_1, Q_1, Q_1)$, $(Q_1, Q_1, Q_2)$, and $(Q_2, Q_2, Q_2)$ up to permutation (`no_phi3_eq_prod_three_Q111_Q112_Q222`; the remaining $(Q_1, Q_2, Q_2)$ pattern is used in `s32_122_q2_ge_two` to count at least two $Q_2$ factors). These UFD obstructions rely essentially on genuine primality of the factors.
- **[`Proofs/Phi3LinkingMap.lean`](Proofs/Phi3LinkingMap.lean)**: uses `ZMod` finite-field arithmetic for the prime-factor residue lemma `phi3_prime_factor_mod_three` ($r \mid q^2+q+1 \implies r = 3 \lor r \equiv 1 \pmod 3$), which feeds into auxiliary lemmas (`s31_prime_mod_three`), alongside elementary $\mathbb{N}/\mathbb{Z}$ arithmetic and `decide` checks for small cases to prove exact swap formulas and isolation via integer divisibility (`swap_exact_formulas`, `swap_exact_and_isolation`), largest-prime non-membership in $Q_1 \cup Q_2$ (`s31_max_prime_not_Q12`), injectivity (`lemma_3_5`), the co-linking $Q_0$-surplus theorems (`lemma_4_1_and_colink`, `lemma_4_2_and_colink`), and the fiber-cardinality bound (`fiber_card_le_two`, proved by an exhaustive case split over `LinksNonSwap` combining `lemma_3_5`, `lemma_4_1_and_colink`, and `lemma_4_2_and_colink`).
- **[`Proofs/BigOmegaLinearBounds.lean`](Proofs/BigOmegaLinearBounds.lean)**: combines the $\sigma$-valuation flux conservation identity (`sigma_valuation_flux`) with the partition $Q = Q_1 \cup Q_2 \cup Q_0$ of prime factors $r \equiv 1 \pmod 3$, the linking map `linkMap` and double-fiber bounds (`s22_s31_linking_bounds`, `s32_122_q2_ge_two`), and denominator-free integer linear programming dual certificates (`lp_not_three_dvd`, `lp_three_dvd`) plus `decide`/`norm_num` checks to close `odd_perfect_not_three_dvd_bigOmega_ge_78_29` and `odd_perfect_bigOmega_ge_51_19`.

## Repository Layout

- [`Challenge.lean`](Challenge.lean) — minimal statement-only surface audited by readers (47 lines, Mathlib imports only; deliberate `sorry`s).
- [`Solution.lean`](Solution.lean) — discharges both advertised theorems (`0 sorry`, zero warnings, standard axioms `[propext, Quot.sound, Classical.choice]`).
- [`Proofs/`](Proofs/) — minimal 4-module unconditional proof library (`Euler.lean`, `EisensteinPhi3.lean`, `Phi3LinkingMap.lean`, `BigOmegaLinearBounds.lean`).
- [`comparator.json`](comparator.json) — configuration for `lake comparator`.
- [`formalization.yaml`](formalization.yaml) — Palomar `v0.4` metadata including AI-assistance disclosure.

## Local Verification

```bash
python3 scripts/check-lean-sources.py
ruby scripts/validate-formalization.rb
lake exe cache get
lake build Challenge Solution
./scripts/verify-comparator.sh
```

## Citation

If you cite the registered Palomar record (`v1`, 24 December 2026), use:

```bibtex
@misc{palomar-2026-12-24-000091-v1,
  author = {{Pierre Gourseaud}},
  title = {{Unconditional Linear Lower Bounds on Ω(n) in Terms of ω(n) for Odd Perfect Numbers (51/19 General and 78/29 for 3 ∤ n)}},
  year = {2026},
  howpublished = {Palomar, PALOMAR-2026-12-24-000091 v1},
  url = {https://palomar-registry.org/entry?id=PALOMAR-2026-12-24-000091&version=1},
}
```

## AI Assistance Disclosure & License

Developed by **Pierre Gourseaud** (ORCID [`0009-0007-6909-4737`](https://orcid.org/0009-0007-6909-4737)) with substantial AI assistance (Gemini 4 via Antigravity CLI). Proofs were verified mechanically by Lean's default kernel, NanoDa, and con-ron via `./scripts/verify-comparator.sh` (`lake comparator`). Licensed under [Apache-2.0](LICENSE).
