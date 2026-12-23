module

public import Mathlib.NumberTheory.Divisors
public import Mathlib.Data.Nat.Factors
public import Mathlib.Data.Nat.Factorization.Basic

/-!
# Challenge — Improved Linear Lower Bounds on `Ω(n)` in Terms of `ω(n)` for Odd Perfect Numbers

Minimal, human-auditable statement surface for Palomar Registry verification (`lake comparator`).
Contains **zero** custom definitions: uses exclusively standard Mathlib definitions
`Nat.Perfect`, `Odd`, `Nat.primeFactors` (`ω(n) = n.primeFactors.card`), and
`Nat.primeFactorsList` (`Ω(n) = n.primeFactorsList.length`).
-/

public section

/-- **Theorem 1 (General unconditional linear bound)**:
For every odd perfect number `n`, `51 * ω(n) ≤ 19 * Ω(n) + 96`, i.e.,
`Ω(n) ≥ (51/19) * ω(n) - 96/19`. Strictly dominates Clayton and Hansen
(*Integers* 23, A79, 2023: `(99/37) * ω(n) - 187/37`) for every `ω(n) ≥ 0`. -/
theorem odd_perfect_bigOmega_ge_51_19 (n : ℕ) (hodd : Odd n) (hperf : Nat.Perfect n) :
    51 * n.primeFactors.card ≤ 19 * n.primeFactorsList.length + 96 := by
  sorry

/-- **Theorem 2 (`3 ∤ n` unconditional linear bound)**:
For every odd perfect number `n` not divisible by `3`, `78 * ω(n) ≤ 29 * Ω(n) + 69`, i.e.,
`Ω(n) ≥ (78/29) * ω(n) - 69/29`. Strictly dominates Clayton and Hansen
(*Integers* 23, A79, 2023: `(51/19) * ω(n) - 46/19`) for every `ω(n) ≥ 0`. -/
theorem odd_perfect_not_three_dvd_bigOmega_ge_78_29 (n : ℕ) (hodd : Odd n)
    (hperf : Nat.Perfect n) (h3 : ¬ (3 ∣ n)) :
    78 * n.primeFactors.card ≤ 29 * n.primeFactorsList.length + 69 := by
  sorry

/-- **Theorem 3 (Strict rejection of Descartes' odd spoof)**:
Descartes' odd spoof `198585576189 = 3² · 7² · 11² · 13² · 19² · 61` (`ω = 6`, `Ω = 11`)
strictly violates Theorem 1 (`19 * 11 + 96 = 305 < 306 = 51 * 6`). -/
theorem descartesSpoof_violates_51_19 :
    19 * (198585576189 : ℕ).primeFactorsList.length + 96 <
      51 * (198585576189 : ℕ).primeFactors.card := by
  sorry

end
