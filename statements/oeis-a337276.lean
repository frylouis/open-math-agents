import Mathlib

/-!
# A337276: Index of appearance of 2*n in A336957, or -1 if 2*n never appears.

Source: https://oeis.org/A337276
Credit: @frylouis

A336957 (the Enots Wolley sequence, offset 1) is the lexicographically earliest infinite sequence
of distinct positive numbers such that, for `n > 2`, `a(n)` has a common factor with `a(n - 1)` but
not with `a(n - 2)`. Theorem 1 of that entry gives the explicit rule used here: `a(1) = 1`,
`a(2) = 2`, and for `n > 2`, `a(n)` is the smallest number `m` not yet in the sequence such that
(i) `m` has a common prime factor with `a(n - 1)`, (ii) `m` has no common prime factor with
`a(n - 2)`, and (iii) some prime divides `m` but not `a(n - 1)`. `IsEnotsWolley a` says that `a`
satisfies this rule at every index `n ≥ 1` (the value `a 0` is unused). This rule reproduces the
listed terms of A336957 and of A337276.

The entry A337276 states: "It is a strong conjecture that 2*n appears in A336957 for all odd n".
That is the statement below. (It is known that `2^i` does not appear for `i > 1`. A336957 now
reports a proof, by Nathan Myles Nichols, of the stronger conjecture that every number with at
least two distinct prime factors appears.)
-/

namespace OMA.S_oeis_a337276

/-- `a` is the Enots Wolley sequence A336957 on indices `n ≥ 1`, by Theorem 1 of that entry. -/
def IsEnotsWolley (a : ℕ → ℕ) : Prop :=
  a 1 = 1 ∧ a 2 = 2 ∧
    ∀ n : ℕ, 3 ≤ n →
      IsLeast {m : ℕ | 0 < m ∧ (∀ j : ℕ, 1 ≤ j → j < n → a j ≠ m) ∧
        ¬ Nat.Coprime m (a (n - 1)) ∧ Nat.Coprime m (a (n - 2)) ∧
        ∃ p : ℕ, p.Prime ∧ p ∣ m ∧ ¬ p ∣ a (n - 1)} (a n)

theorem main : ∀ a : ℕ → ℕ, IsEnotsWolley a →
    ∀ n : ℕ, Odd n → ∃ k : ℕ, 1 ≤ k ∧ a k = 2 * n := by
  sorry

end OMA.S_oeis_a337276
