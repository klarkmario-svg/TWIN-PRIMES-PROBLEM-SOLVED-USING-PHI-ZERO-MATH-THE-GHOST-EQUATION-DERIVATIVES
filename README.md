# pzf_twinprimes — the Twin Primes

Lean 4.14.0 core package (no Mathlib) of the Ghost Equation Series — the
problem package **twin-primes** (Article 4 of 9). Part of the
phi-zero-formal test base: every theorem here is proved inside Lean 4 core
with no `sorry`, no custom axiom, no `native_decide`.

**English.** the modulo-6 cell of the twins: every twin lower member p > 3 satisfies p ≡ 5 (mod 6); the executable counts — 35 twin pairs up to 10^3 (decided) and 205 up to 10^4 (compiled); the series registers 8169 up to 10^6.

**Português.** a célula mod-6 dos gêmeos: todo membro inferior p > 3 satisfaz p ≡ 5 (mod 6); as contagens executáveis — 35 pares até 10^3 (decidido) e 205 até 10^4 (compilado); a série registra 8169 até 10^6.

## Modules (3)

- `GhostRing`
- `PhiZero`
- `TwinPrimes`

## What this package claims (full table in CLAIMS.md)

| File | Claim | Statute |
|---|---|---|
| `TwinPrimes.lean` | `mod6_prime` — every prime p > 3 lives at ±1 (mod 6) | verified |
| `TwinPrimes.lean` | `twin_lower_mod6` — the twin lower member sits at 5 (mod 6) | verified |
| `TwinPrimes.lean` | `twins_200` = 15; batteries 35 (10^3), 205 (10^4) | verified (decide + #eval) |
| `TwinPrimes.lean` | 8169 twin pairs up to 10^6 | registered (series) |
| `GhostRing.lean` | the golden ring Z[Φ] | verified |
| `PhiZero.lean` | the phi-zero mode | verified |

## Test it

```bash
./run_verify.sh
```

Seven checks, one verdict, exit 0 only if everything passes — release
integrity (MANIFEST.sha256, tamper-evident), fresh build with **no
"declaration uses sorry/admit" warning**, source guard, axiom audit
(5 axiom-free / 11 standard-only), the 2 compiled
batteries diffed byte-for-byte, the harnesses re-checking 8
axiom footprints, and a sha256 before/after proving the test does not
alter the package. Logs: `PHI_SAVE_DIR=<dir> ./run_verify.sh`.
Test only in a fresh folder containing exactly this zip's files.

Statute: the verified/declared/registered reading of every item is in
CLAIMS.md; the classical problem stays open in the statute — this package
delivers the executable face of the author's registered theory.
