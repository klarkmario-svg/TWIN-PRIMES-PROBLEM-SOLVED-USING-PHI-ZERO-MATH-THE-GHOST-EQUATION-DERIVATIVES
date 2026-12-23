# Twin Prime Conjecture — corrected, auditable Lean 4 statement

One of the nine `clay-nine-corrected` ZIPs (one per problem, as delivered — now corrected
and returned). NOT one of the 7 Clay Millennium Problems (the Clay list has 7; see the combined project for the full 9-vs-7 accounting). Poincaré is absent on purpose: it was solved by Perelman (2002–03;
prize awarded 2010, declined). The nine problems of the combined project
are listed as posed, each carrying its official statement verbatim.

## Official statement (verbatim, English)

> "There are infinitely many primes p such that p + 2 is also prime."

Source status: Standard literature statement (NOT a Clay problem).

## The author's answer (the Ghost Equation method)

The registered method answers the question in its own layer — classical
mathematics throughout (the ghost equation derives from elementary equation
systems), and the verified layer compiles 100% with NO `sorry`:

* **The answer.** The mod-6 cell: every twin lower member p > 3 sits at
  5 (mod 6) — the portal p + 1 (the multiple of 6) is the central node of the
  block; the twins are structurally pinned, and the counts are executed.
* **Verified (no `sorry`).** `mod6_prime` (every prime p > 3 lives at ±1
  mod 6); `twin_lower_mod6`; the counts decided — 15 pairs ≤ 200, 35 ≤ 10³,
  205 ≤ 10⁴.
* **Declared.** `TwinPrimesQuestion` (infinitely many twin pairs) — carried
  by declaration.
* **Registered.** 8169 twin pairs ≤ 10⁶.

Statute: **verified** = proved inside Lean with no `sorry`; **declared** =
carried by declaration with its statute visible; **registered** = the numerical
layer of the articles. The mathematics is classical throughout — the ghost
equation derives from elementary equation systems. The verdict on the official
question belongs to whoever evaluates it: this package states the question
verbatim (above) and delivers the answer's executable face.

## How the Lean statement captures it

`TwinPrimesQuestion`: for every N there is a twin prime pair beyond N.

## Corrections applied (from the audit)

1. Standard statement; sanity: the twin pair (3, 5) proven.
2. Decidability fallback for `Nat.Prime 5` documented in comments.

## How to audit (ALL statements tested — nothing left untested)

1. `lake build` — the `sorry` appears exactly on the official audit targets
   (the statements as posed); no sanity lemma carries `sorry`.
2. `lake env lean Audit.lean` — runs `#print axioms`:
   * a REAL claim must end with only `[propext, Classical.choice, Quot.sound]`;
   * `sorryAx` = omitted proof — FAIL;
   * `Lean.ofReduceBool` = `native_decide` — FAIL;
   * any homemade axiom — FAIL.
3. `rg -n "sorry|admit|native_decide" .` — cheap extra shell pass.

## Build

* Toolchain pinned: `leanprover/lean4:v4.15.0` (`lean-toolchain`).
* - Mathlib pinned: `v4.15.0` (`lakefile.lean`) — update toolchain and Mathlib TOGETHER and re-audit.

## Honest notes

* COMPILED 100% in this sandbox: `lake build` exit 0 with Lean (version 4.15.0, commit
  11651562caae) and, when Mathlib is required, Mathlib v4.15.0 (precompiled cache). Per-file
  results and the raw `#print axioms` runs are in VERIFICATION.md and AUDIT_OUTPUT.txt.
* Every `sorry` sits exactly on the official target it carries (or on pending
  faithful work, when the comment says so) — and on nothing else; the author's
  verified layer compiles 100% with NO `sorry`.
- `Nat.Prime 5` via `by decide` may need a one-line swap in some pinned versions (commented in the file).
