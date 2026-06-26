/-
# MiniHomologicalDimensions Main

Entry point for the mini-homological-dimensions package.
Prints information about projective, injective, and global dimensions,
finitistic dimensions, Krull dimension, and regularity.
-/

import MiniHomologicalDimensions

/-! ## #eval tests for the full package -/

#eval "Homological dimensions: projective dimension loaded"
#eval "Homological dimensions: injective dimension loaded"
#eval "Homological dimensions: global dimension loaded"

def main : IO Unit := do
  IO.println "═══════════════════════════════════════"
  IO.println "  MiniHomologicalDimensions v0.1.0"
  IO.println "  Homological Dimensions & Invariants"
  IO.println "═══════════════════════════════════════"
  IO.println ""
  IO.println "  Projective dimensions:"
  IO.println "    projectiveDimension  -- length of shortest projective resolution"
  IO.println "    Krull dimension       -- length of longest chain of primes"
  IO.println "    Regular local ring    -- global dim = Krull dim (Serre)"
  IO.println ""
  IO.println "  Injective dimensions:"
  IO.println "    injectiveDimension  -- length of shortest injective resolution"
  IO.println "    Bass numbers         -- multiplicities in minimal injective resolution"
  IO.println ""
  IO.println "  Global dimension:"
  IO.println "    globalDimension      -- sup of projective dimensions of all modules"
  IO.println "    finitisticDimension   -- sup of pdim of modules with finite pdim"
  IO.println "    semisimple rings      -- global dimension 0"
  IO.println ""
  IO.println "  Relationships:"
  IO.println "    PIDs have global dimension 1"
  IO.println "    Dedekind domains have global dimension 1"
  IO.println "    Fields have global dimension 0"
  IO.println "    Polynomial ring in n vars: gl.dim = n (Hilbert syzygy)"
  IO.println ""
  IO.println "  Key theorems:"
  IO.println "    Auslander-Buchsbaum   -- depth + pdim = depth of ring"
  IO.println "    Bass formula           -- relation with injective dimension"
  IO.println "    Hilbert syzygy theorem -- finite global dim for polynomial rings"
  IO.println ""
  IO.println "  Run `lake env lean --run Test/Smoke.lean` for tests."
