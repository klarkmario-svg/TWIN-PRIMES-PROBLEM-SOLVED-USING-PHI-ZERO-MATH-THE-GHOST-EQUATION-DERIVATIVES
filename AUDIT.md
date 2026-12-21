# AUDIT — pzf_twinprimes (fresh build, this folder, Lean 4.14.0 core)

- modules built: 3 — Build completed successfully
- axiom audit: **5 declarations axiom-free / 11 standard-only**
  (`[propext, Classical.choice, Quot.sound]`) — zero `sorryAx`
- compiled batteries: 2 (diffed byte-for-byte by run_verify.sh)
- harness footprints: 5 axiom-free / 3 standard-only
  (8 re-checked declarations across 3 clusters)
- release integrity: MANIFEST.sha256 over all theory/test files
- source guard: no `sorry`, no `admit`, no own `axiom`, no `native_decide`

## Verbatim axiom listing (the fresh build log)

```
info: ././././PhiZero.lean:117:0: 'torre_congela' does not depend on any axioms
info: ././././PhiZero.lean:118:0: 'medir_um_e_medir_todos' does not depend on any axioms
info: ././././PhiZero.lean:119:0: 'modo_iguala_decider_e_verificador' does not depend on any axioms
info: ././././PhiZero.lean:120:0: 'damping' depends on axioms: [propext, Quot.sound]
info: ././././TwinPrimes.lean:84:0: 'mod6_prime' depends on axioms: [propext, Quot.sound]
info: ././././TwinPrimes.lean:85:0: 'twin_lower_mod6' depends on axioms: [propext, Quot.sound]
info: ././././TwinPrimes.lean:86:0: 'twins_200' does not depend on any axioms
info: ././././GhostRing.lean:435:0: 'ghost_open' depends on axioms: [propext, Classical.choice, Quot.sound]
info: ././././GhostRing.lean:436:0: 'sq_eq_five_mul_self' depends on axioms: [propext, Quot.sound]
info: ././././GhostRing.lean:437:0: 'mul_eq_zero' depends on axioms: [propext]
info: ././././GhostRing.lean:438:0: 'phi_pow' depends on axioms: [propext, Quot.sound]
info: ././././GhostRing.lean:439:0: 'golden_damping_pair' depends on axioms: [propext, Quot.sound]
info: ././././GhostRing.lean:440:0: 'twelve_products' does not depend on any axioms
info: ././././GhostRing.lean:441:0: 'quad_factor' depends on axioms: [propext, Classical.choice, Quot.sound]
info: ././././GhostRing.lean:442:0: 'quad_roots' depends on axioms: [propext, Quot.sound]
info: ././././GhostRing.lean:443:0: 'unique_positive' depends on axioms: [propext]
```

## Compiled batteries (registered results)

| TwinPrimes.lean:78: 35 |
| TwinPrimes.lean:80: 205 |
