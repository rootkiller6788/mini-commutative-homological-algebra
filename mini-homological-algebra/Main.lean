/-
# MiniHomologicalAlgebra Main

Entry point for the mini-homological-algebra package.
Prints information about chain complexes, cochain complexes,
homology, exact sequences, the snake lemma, and more.
-/

import MiniHomologicalAlgebra

/-! ## #eval tests for the full package -/

#eval "Homological algebra: chain complexes loaded"
#eval "Homological algebra: cochain complexes loaded"
#eval "Homological algebra: homology, cohomology defined"

def main : IO Unit := do
  IO.println "═══════════════════════════════════════"
  IO.println "  MiniHomologicalAlgebra v0.1.0"
  IO.println "  Homological Algebra"
  IO.println "═══════════════════════════════════════"
  IO.println ""
  IO.println "  Core structures:"
  IO.println "    ChainComplex       -- modules + differentials (d^2 = 0)"
  IO.println "    CochainComplex     -- cohomological grading"
  IO.println "    DoubleComplex      -- bicomplex with d_h, d_v"
  IO.println "    BoundedChainComplex -- complexes with finite support"
  IO.println ""
  IO.println "  Homology:"
  IO.println "    homology           -- ker(d_n) / im(d_{n+1})"
  IO.println "    cohomology         -- ker(d^n) / im(d^{n-1})"
  IO.println "    Cycles, Boundaries -- subcomplexes"
  IO.println "    HomologyGroup      -- cycles modulo boundaries"
  IO.println ""
  IO.println "  Exactness:"
  IO.println "    isExact            -- ker = im at each position"
  IO.println "    ShortExactSequence -- 0 -> A -> B -> C -> 0"
  IO.println "    longExactSequence  -- exact everywhere"
  IO.println ""
  IO.println "  Pillar theorems:"
  IO.println "    Snake lemma        -- connecting homomorphism"
  IO.println "    Five lemma         -- isomorphism from exact rows"
  IO.println "    Nine lemma         -- 3x3 exact diagram"
  IO.println "    Zigzag lemma       -- long exact sequence from short exact"
  IO.println "    Horseshoe lemma    -- resolution of short exact sequences"
  IO.println ""
  IO.println "  Categories:"
  IO.println "    ChainComplexCategory  -- category of chain complexes"
  IO.println "    HomotopyCategory      -- complexes modulo homotopy"
  IO.println "    DerivedCategory       -- triangulated category"
  IO.println ""
  IO.println "  Run `lake env lean --run Test/Smoke.lean` for tests."
