module

public import Mathlib.NumberTheory.Divisors
public import Mathlib.Data.Nat.Factors
public import Mathlib.Data.Nat.Factorization.Basic
import Proofs.BigOmegaLinearBounds

/-!
# Solution — Linear Lower Bounds on `Ω(n)` in Terms of `ω(n)` for Odd Perfect Numbers

Discharges both theorems of `Challenge.lean` using only standard axioms
`[propext, Quot.sound, Classical.choice]`, combining elementary `ℕ`/`ℤ` arithmetic
(explicit Eisenstein integers in `ℤ[ω]`), modular arithmetic in `ZMod`, and
`decide`/`norm_num` finite checks (with no real numbers and no external hypotheses).
-/

public section

namespace OddPerfectBigOmega

theorem odd_perfect_bigOmega_ge_51_19 (n : ℕ) (hodd : Odd n) (hperf : Nat.Perfect n) :
    51 * n.primeFactors.card ≤ 19 * n.primeFactorsList.length + 96 :=
  Proofs.odd_perfect_bigOmega_ge_51_19 n hodd hperf

theorem odd_perfect_not_three_dvd_bigOmega_ge_78_29 (n : ℕ) (hodd : Odd n)
    (hperf : Nat.Perfect n) (h3 : ¬ (3 ∣ n)) :
    78 * n.primeFactors.card ≤ 29 * n.primeFactorsList.length + 69 :=
  Proofs.odd_perfect_not_three_dvd_bigOmega_ge_78_29 n hodd hperf h3

end OddPerfectBigOmega

end
