# Improved Linear Lower Bounds on $\Omega(n)$ in Terms of $\omega(n)$ for Odd Perfect Numbers

[![CI](https://github.com/p-gourseaud/odd_perfect_bigomega_linear_bounds/actions/workflows/ci.yml/badge.svg)](https://github.com/p-gourseaud/odd_perfect_bigomega_linear_bounds/actions/workflows/ci.yml)
[![Lean 4](https://img.shields.io/badge/Lean_4-v4.37.0-3B82F6)](lean-toolchain)
[![License: Apache-2.0](https://img.shields.io/badge/License-Apache--2.0-2EA44F)](LICENSE)

Standalone, unconditional Lean 4 (`v4.37.0`) + Mathlib formalization of new linear lower bounds relating $\Omega(n)$ (number of prime factors counted with multiplicity) to $\omega(n)$ (number of distinct prime factors) for odd perfect numbers (`Nat.Perfect n`), verified with `lake comparator` across six independent kernels for registration on [Palomar](https://palomar-registry.org/) ([submission form](https://submit.palomar-registry.org/)).

This proof first appeared in the author's parent Lean 4 repository [`p-gourseaud/perfect-number`](https://github.com/p-gourseaud/perfect-number) (commit `7756f11ddf400c80dde7e0d6904807c247d44ec0`, files `strategy/Strategy/Proofs/EisensteinPhi3.lean`, `Phi3LinkingMap.lean`, and `BigOmegaLinearBounds.lean`, archived at Zenodo DOI [`10.5281/zenodo.25443766`](https://doi.org/10.5281/zenodo.25443766)). The present repository extracts only its minimal 4-module unconditional dependency closure for standalone `lake comparator` verification.

## Main Statements (`Challenge.lean` — Zero Custom Definitions)

All statements in [`Challenge.lean`](Challenge.lean) use exclusively standard Mathlib definitions (`Nat.Perfect`, `Odd`, `Nat.primeFactors`, `Nat.primeFactorsList`), with zero custom definitions and zero external hypotheses:

1. **General unconditional linear bound** (`odd_perfect_bigOmega_ge_51_19`):
   $$\forall n \in \mathbb{N},\quad \mathrm{Odd}(n) \implies \mathrm{Perfect}(n) \implies 51\,\omega(n) \le 19\,\Omega(n) + 96,$$
   i.e., $\Omega(n) \ge \frac{51}{19}\,\omega(n) - \frac{96}{19} \approx 2.68421\,\omega(n) - 5.05263$.
2. **Case $3 \nmid n$ unconditional linear bound** (`odd_perfect_not_three_dvd_bigOmega_ge_78_29`):
   $$\forall n \in \mathbb{N},\quad \mathrm{Odd}(n) \implies \mathrm{Perfect}(n) \implies 3 \nmid n \implies 78\,\omega(n) \le 29\,\Omega(n) + 69,$$
   i.e., $\Omega(n) \ge \frac{78}{29}\,\omega(n) - \frac{69}{29} \approx 2.68966\,\omega(n) - 2.37931$.
3. **Strict anti-spoof rejection on Descartes' odd spoof** (`descartesSpoof_violates_51_19`):
   For $N_D = 198{,}585{,}576{,}189 = 3^2 \cdot 7^2 \cdot 11^2 \cdot 13^2 \cdot 19^2 \cdot 61$ ($\omega = 6$, $\Omega = 11$),
   $$19\,\Omega(N_D) + 96 = 305 < 306 = 51\,\omega(N_D),$$
   strictly rejecting Descartes' odd spoof (where Clayton–Hansen's bound holds with equality).

## Literature Context

| Reference | General Bound | $3 \nmid n$ Bound | General / $3 \nmid n$ Slopes |
| :--- | :--- | :--- | :---: |
| Euler (1849) | $2\omega(n) - 1$ | $2\omega(n) - 1$ | $2.00000$ / $2.00000$ |
| Ochem & Rao (2014) | $\frac{18}{7}\omega(n) - \frac{31}{7}$ | $\frac{8}{3}\omega(n) - \frac{7}{3}$ | $2.57143$ / $2.66667$ |
| Zelinsky (2018) | $\frac{66}{25}\omega(n) - 5$ | $\frac{302}{113}\omega(n) - \frac{286}{113}$ | $2.64000$ / $2.67257$ |
| Clayton & Hansen (*Integers* 23, 2023) | $\frac{99}{37}\omega(n) - \frac{187}{37}$ | $\frac{51}{19}\omega(n) - \frac{46}{19}$ | $2.67568$ / $2.68421$ |
| **This formalization** | **$\frac{51}{19}\omega(n) - \frac{96}{19}$** | **$\frac{78}{29}\omega(n) - \frac{69}{29}$** | **$2.68421$ / $2.68966$** |

Both bounds strictly dominate Clayton–Hansen (2023) (and Hansen's 2025 BYU MS thesis, ETD 10748) for every $\omega(n) \ge 0$. Building on the Eisenstein-ring analysis of $\Phi_3(x)$ pioneered by Hansen & Nielsen (*Integers* 22, 2022, #A71), the proof partitions $Q = Q_1 \sqcup Q_2 \sqcup Q_0$, proves uniform two- and three-factor zero-solution theorems in $\mathbb{Z}[\zeta_3]$ for both $s^2+s+1$ and $3s^2+3s+1$, establishes exact swap isolation and a co-linking $Q_0$-surplus theorem, and discharges exact integer dual certificates.

## Repository Layout

- [`Challenge.lean`](Challenge.lean) — minimal statement-only surface audited by readers (43 lines, Mathlib imports only; deliberate `sorry`s).
- [`Solution.lean`](Solution.lean) — discharges all three advertised theorems (`0 sorry`, zero warnings, standard axioms `[propext, Quot.sound, Classical.choice]`).
- [`Proofs/`](Proofs/) — minimal 4-module pure-`ℕ`/`ℤ` proof library (`Euler.lean`, `EisensteinPhi3.lean`, `Phi3LinkingMap.lean`, `BigOmegaLinearBounds.lean`).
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

## AI Assistance Disclosure & License

Developed by **Pierre Gourseaud** (ORCID [`0009-0007-6909-4737`](https://orcid.org/0009-0007-6909-4737)) with substantial AI assistance (Gemini 4 via Antigravity CLI) under deterministic Lean `v4.37.0` kernel gating and 6-kernel `lake comparator --paranoid` verification. Licensed under [Apache-2.0](LICENSE).
