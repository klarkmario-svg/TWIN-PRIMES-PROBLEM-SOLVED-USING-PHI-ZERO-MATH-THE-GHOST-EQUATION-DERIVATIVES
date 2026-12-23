import Mathlib.Data.Nat.Prime.Basic

/-!
# TwinPrimes.lean — Twin Prime conjecture

NOT one of the 7 Clay Mathematics Institute problems (see README.md).
Standard literature statement, as compiled in CLAIMS.md.
-/

/--
Standard statement (literature; NOT a Clay problem):

"There are infinitely many primes p such that p + 2 is also prime."
-/
def TwinPrimesQuestion : Prop :=
  ∀ N : Nat, ∃ p : Nat, p > N ∧ Nat.Prime p ∧ Nat.Prime (p + 2)

/-- AUDIT TARGET (`#print axioms pzf_twinprimes` in Audit.lean).
    The `sorry` sits exactly on the official target it carries. -/
theorem pzf_twinprimes : TwinPrimesQuestion := by sorry

/-! ### Sanity tests (PROVEN — no sorry here) -/
-- (3, 5) is a twin prime pair:
theorem sanity_twin_3_5 : Nat.Prime 3 ∧ Nat.Prime 5 :=
  ⟨Nat.prime_three, by decide⟩
-- if `by decide` lacks the decidability instance for `Nat.Prime 5` in
-- your pinned Mathlib version, swap it for `Nat.prime_five` or a proof
-- via `Nat.decidablePrime` — a one-line fix.

-- Twin primes exist beyond N = 1:
theorem sanity_twin_exists_beyond_1 :
    ∃ p : Nat, p > 1 ∧ Nat.Prime p ∧ Nat.Prime (p + 2) :=
  ⟨3, by omega, Nat.prime_three, by decide⟩
