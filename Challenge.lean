module

public import Mathlib.NumberTheory.Divisors
public import Mathlib.Data.Nat.Factors
public import Mathlib.Data.Nat.Factorization.Basic

/-!
# Challenge — Linear Lower Bounds on `Ω(n)` in Terms of `ω(n)` for Odd Perfect Numbers

Minimal, human-auditable statement surface for Palomar Registry verification (`lake comparator`).
Contains **zero** custom definitions: uses exclusively standard Mathlib definitions
`Nat.Perfect`, `Odd`, `Nat.primeFactors` (`ω(n) = n.primeFactors.card`), and
`Nat.primeFactorsList` (`Ω(n) = n.primeFactorsList.length`).

**Effective domain**: Mathlib's `Nat.Perfect n` requires `n.properDivisors.sum id = n ∧ 0 < n`
(equivalently `σ(n) = 2 n` and `n > 0`; combined with `Odd n`, this forces `3 ≤ n`). Hence the
degenerate `n = 0` case (`0.primeFactors = ∅`, `0.primeFactorsList = []`) is excluded by the
hypotheses, and `n.primeFactors.card` and `n.primeFactorsList.length` match the standard
number-theoretic functions `ω(n)` and `Ω(n)` throughout the stated domain.
-/

public section

namespace OddPerfectBigOmega

/-- **Theorem 1 (General unconditional linear lower bound)**:
For every odd perfect number `n`, `51 * ω(n) ≤ 19 * Ω(n) + 96`, i.e.,
`Ω(n) ≥ (51/19) * ω(n) - 96/19`. Strictly improves Clayton and Hansen
(*Integers* 23, #A79, 2023: `Ω(n) ≥ (99/37) * ω(n) - 187/37`) by `(6 * ω(n) + 1) / 703`
for every `ω(n) ≥ 0`. -/
theorem odd_perfect_bigOmega_ge_51_19 (n : ℕ) (hodd : Odd n) (hperf : Nat.Perfect n) :
    51 * n.primeFactors.card ≤ 19 * n.primeFactorsList.length + 96 := by
  sorry

/-- **Theorem 2 (`3 ∤ n` unconditional linear lower bound)**:
For every odd perfect number `n` not divisible by `3`, `78 * ω(n) ≤ 29 * Ω(n) + 69`, i.e.,
`Ω(n) ≥ (78/29) * ω(n) - 69/29`. Strictly improves Clayton and Hansen
(*Integers* 23, #A79, 2023: `Ω(n) ≥ (51/19) * ω(n) - 46/19`) by `(3 * ω(n) + 23) / 551`
for every `ω(n) ≥ 0`. -/
theorem odd_perfect_not_three_dvd_bigOmega_ge_78_29 (n : ℕ) (hodd : Odd n)
    (hperf : Nat.Perfect n) (h3 : ¬ (3 ∣ n)) :
    78 * n.primeFactors.card ≤ 29 * n.primeFactorsList.length + 69 := by
  sorry

end OddPerfectBigOmega

end
