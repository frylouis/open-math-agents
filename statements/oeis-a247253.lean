import Mathlib

/-!
# A247253: First differences of A251239.

Source: https://oeis.org/A247253
Credit: @frylouis

A098550 (the Yellowstone permutation, offset 1) is defined by `a(n) = n` for `n ≤ 3`, and for
`n ≥ 4`, `a(n)` is the smallest positive integer not already used that is relatively prime to
`a(n - 1)` and not relatively prime to `a(n - 2)`. `IsYellowstone a` says that `a` satisfies this
definition at every index `n ≥ 1` (the value `a 0` is unused).

A251239(n) is the index at which `prime(n)` occurs in A098550, and A247253(n) =
A251239(n + 1) - A251239(n). The entry lists several conjectures. We state the first two, both due
to Reinhard Zumkeller:

* Conjecture 1: `a(n) > 0`, "since presumably primes occur in A098550 in natural order". Stated
  as: a smaller prime occurs at a smaller index.
* Conjecture 2: `a(n) = 1` only for `n = 1, 5, 10` and `13`. Stated as: `prime(n + 1)` occurs
  immediately after `prime(n)` exactly for those `n`.

`prime(n)`, the 1-indexed n-th prime, is `Nat.nth Nat.Prime (n - 1)`. Conjectures 3 to 5 of the
entry (relations to A251417 and A251549) are not stated here.
-/

namespace OMA.S_oeis_a247253

/-- `a` is the Yellowstone permutation A098550 on indices `n ≥ 1`. -/
def IsYellowstone (a : ℕ → ℕ) : Prop :=
  a 1 = 1 ∧ a 2 = 2 ∧ a 3 = 3 ∧
    ∀ n : ℕ, 4 ≤ n →
      IsLeast {m : ℕ | 0 < m ∧ (∀ j : ℕ, 1 ≤ j → j < n → a j ≠ m) ∧
        Nat.Coprime m (a (n - 1)) ∧ ¬ Nat.Coprime m (a (n - 2))} (a n)

theorem main : ∀ a : ℕ → ℕ, IsYellowstone a →
    (∀ i j : ℕ, 1 ≤ i → 1 ≤ j → (a i).Prime → (a j).Prime → a i < a j → i < j) ∧
    (∀ n i j : ℕ, 1 ≤ n → 1 ≤ i → 1 ≤ j →
      a i = Nat.nth Nat.Prime (n - 1) → a j = Nat.nth Nat.Prime n →
        (j = i + 1 ↔ n = 1 ∨ n = 5 ∨ n = 10 ∨ n = 13)) := by
  sorry

end OMA.S_oeis_a247253
