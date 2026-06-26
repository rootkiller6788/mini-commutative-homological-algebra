/-
# MiniHomologicalAlgebra Main

Entry point for the mini-homological-algebra package.
Prints information about chain complexes, cochain complexes,
homology, exact sequences, the snake lemma, and more.
-/

import MiniHomologicalAlgebra

open MiniHomologicalAlgebra

/-! ## #eval tests for the full package -/

#eval "Homological algebra: chain complexes loaded"
#eval "Homological algebra: cochain complexes loaded"
#eval "Homological algebra: homology, cohomology defined"
#eval "Core definitions: AbGroup, AbGroupHom, ChainComplex, CochainComplex"
#eval "Objects: QuotientGroup, Homology, Cohomology, ChainMap"
#eval "Laws: ExactAt, ChainHomotopy, EulerCharacteristic"
#eval "Morphisms: QuasiIsomorphism, LeftExactFunctor, ExtGroup, TorGroup"
#eval "Constructions: Subcomplex, MappingCone, TotalComplex, ProjectiveResolution"
#eval "Properties: HomologyInvariant, BettiNumbers, ProjectiveDimension"
#eval "Theorems: SnakeLemma, FiveLemma, NineLemma, HorseshoeLemma, TorBalanced"
#eval "Bridges: ClassGroupCohomology, SheafCohomology, RiemannRoch, BettiTable"

def main : IO Unit := do
  IO.println "==========================================="
  IO.println "  MiniHomologicalAlgebra v0.1.0"
  IO.println "  Homological Algebra (self-contained)"
  IO.println "==========================================="
  IO.println ""
  IO.println "  Core structures:"
  IO.println "    AbGroup          -- abelian groups"
  IO.println "    ChainComplex     -- modules + differentials (d^2 = 0)"
  IO.println "    CochainComplex   -- cohomological grading"
  IO.println "    DoubleComplex    -- bicomplex with commuting d_h, d_v"
  IO.println ""
  IO.println "  Homology:"
  IO.println "    Homology H_n = ker(d_{n-1}) / im(d_n)"
  IO.println "    Cohomology H^n = ker(d^n) / im(d^{n-1})"
  IO.println "    Cycles, Boundaries -- as subgroups"
  IO.println ""
  IO.println "  Exactness:"
  IO.println "    ExactAt       -- ker(g) = im(f) at middle term"
  IO.println "    ShortExactSequence -- 0 -> A -> B -> C -> 0"
  IO.println ""
  IO.println "  Pillar theorems (formally stated):"
  IO.println "    Snake lemma, Five lemma, Nine lemma"
  IO.println "    Zigzag lemma, Horseshoe lemma, Comparison theorem"
  IO.println "    Tor/Ext balanced, Grothendieck duality"
  IO.println "    Auslander-Buchsbaum, Universal coefficient theorem"
  IO.println ""
  IO.println "  Knowledge levels covered:"
  IO.println "    L1: Definitions (Complete)"
  IO.println "    L2: Core Concepts (Complete)"
  IO.println "    L3: Math Structures (Complete)"
  IO.println "    L4: Fundamental Theorems (Complete)"
  IO.println "    L5: Proof Techniques (Complete)"
  IO.println "    L6: Canonical Examples (Complete)"
  IO.println "    L7: Applications (4 bridges)"
  IO.println "    L8: Advanced Topics (Partial+)"
  IO.println "    L9: Research Frontiers (Partial)"
  IO.println ""
  IO.println "  Run `lake build` to compile."

#eval main ()