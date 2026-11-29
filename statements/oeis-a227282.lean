import Mathlib

/-!
# A227282: First primes of arithmetic progressions of 7 primes each with the common difference 210.

Source: https://oeis.org/A227282
Credit: @frylouis

The entry records the conjecture: "The minimal possible difference in an AP-k is conjectured to be
k# for all k > 7."

Conventions:
* An AP-k is an arithmetic progression of `k` primes `a, a + d, ..., a + (k - 1) d` with common
  difference `d > 0`.
* `k#` is the primorial of `k`, the product of all primes `p ≤ k` (Mathlib's `primorial k`), so
  `8# = 9# = 10# = 210` and `11# = 2310`.
* "Minimal possible difference is `k#`" is stated as `IsLeast`: some AP-k has difference `k#`, and
  every AP-k has difference at least `k#`.

The bound `k > 7` is needed: for `k = 7` the progression `7, 157, 307, 457, 607, 757, 907` has
difference `150 < 7# = 210`, as the entry notes.
-/

namespace OMA.S_oeis_a227282

/-- The common differences `d > 0` of arithmetic progressions of `k` primes. -/
def apDifferences (k : ℕ) : Set ℕ :=
  {d : ℕ | 0 < d ∧ ∃ a : ℕ, ∀ i : ℕ, i < k → (a + i * d).Prime}

theorem main : ∀ k : ℕ, 7 < k → IsLeast (apDifferences k) (primorial k) := by
  sorry

end OMA.S_oeis_a227282
