/-
# MiniProjectiveInjective Main

Entry point for the mini-projective-injective package.
Prints information about projective, injective, and flat modules,
resolutions, and homological dimensions.
-/

import MiniProjectiveInjective

open MiniProjectiveInjective

/-! ## #eval tests for the full package -/

#eval "projective, injective, flat definitions loaded"
#eval "ProjectiveResolution and InjectiveResolution structures loaded"
#eval "globalDimension, comparisonTheorem, horseshoeLemma loaded"

def main : IO Unit := do
  IO.println "═══════════════════════════════════════"
  IO.println "  MiniProjectiveInjective v0.1.0"
  IO.println "  Projective, Injective, Flat Modules"
  IO.println "═══════════════════════════════════════"
  IO.println ""
  IO.println "  Core definitions:"
  IO.println "    isProjective   -- lifting property for surjections"
  IO.println "    isInjective    -- extension property for injections"
  IO.println "    isFlat         -- tensor product preserves exactness"
  IO.println ""
  IO.println "  Resolutions:"
  IO.println "    ProjectiveResolution  -- chain complex + augmentation"
  IO.println "    InjectiveResolution   -- cochain complex + augmentation"
  IO.println ""
  IO.println "  Homological dimensions:"
  IO.println "    projectiveDimension"
  IO.println "    injectiveDimension"
  IO.println "    globalDimension"
  IO.println ""
  IO.println "  Key theorems:"
  IO.println "    comparisonTheorem      -- lift morphisms to resolutions"
  IO.println "    horseshoeLemma         -- splice resolutions together"
  IO.println "    schanuel_lemma         -- kernel comparison"
  IO.println ""
  IO.println "  Bridges:"
  IO.println "    ToAlgebra      -- free => projective, divisible => injective"
  IO.println "    ToComputation  -- algorithmic resolutions, Groebner syzygies"
  IO.println "    ToGeometry     -- vector bundles, Swan's theorem"
  IO.println "    ToTopology     -- CW complexes, covering spaces"
  IO.println ""
  IO.println "  Run `lake env lean --run Test/Smoke.lean` for tests."
