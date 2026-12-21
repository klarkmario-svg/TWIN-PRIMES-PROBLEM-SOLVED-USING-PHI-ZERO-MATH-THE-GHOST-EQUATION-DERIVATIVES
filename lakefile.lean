import Lake
open Lake DSL

package «pzf_twinprimes» where
  leanOptions := #[]

@[default_target]
lean_lib «PZF» where
  roots := #[`GhostRing, `PhiZero, `TwinPrimes]
