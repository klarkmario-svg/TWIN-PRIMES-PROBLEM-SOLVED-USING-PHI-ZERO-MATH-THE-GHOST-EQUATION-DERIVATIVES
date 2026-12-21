# CLAIMS — pzf_twinprimes (twin-primes)

Statute of every item: **verified** = proved inside this package's Lean 4
core (no `sorry`, no custom axiom, no `native_decide`); **declared** = the
author's structural reading, carried by the package as a `def : Prop` bridge
with the verified cores as its audit anchor; **registered** = the paper's
own compiled/float layer, quoted and re-executed where the kernel decides.

| File | Claim | Statute |
|---|---|---|
| `TwinPrimes.lean` | `mod6_prime` — every prime p > 3 lives at ±1 (mod 6) | verified |
| `TwinPrimes.lean` | `twin_lower_mod6` — the twin lower member sits at 5 (mod 6) | verified |
| `TwinPrimes.lean` | `twins_200` = 15; batteries 35 (10^3), 205 (10^4) | verified (decide + #eval) |
| `TwinPrimes.lean` | 8169 twin pairs up to 10^6 | registered (series) |
| `GhostRing.lean` | the golden ring Z[Φ] | verified |
| `PhiZero.lean` | the phi-zero mode | verified |

The declared bridges of this package: .
The classical problem stays open in the statute.
