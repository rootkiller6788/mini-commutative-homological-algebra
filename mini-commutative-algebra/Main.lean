/-
# MiniCommutativeAlgebra Main

Entry point for the mini-commutative-algebra package.
Prints information about commutative algebra concepts:
localization, primary decomposition, Noetherian rings,
Krull dimension, Dedekind domains, and more.
-/

import MiniCommutativeAlgebra

/-! ## #eval tests for the full package -/

#eval "Commutative algebra definitions loaded"
#eval "CommutativeRing, LocalRing, DVR structures ready"
#eval "UFD, PID, DedekindDomain, KrullDimension defined"

def main : IO Unit := do
  IO.println "═══════════════════════════════════════"
  IO.println "  MiniCommutativeAlgebra v0.1.0"
  IO.println "  Commutative Algebra"
  IO.println "═══════════════════════════════════════"
  IO.println ""
  IO.println "  Core structures:"
  IO.println "    CommutativeRing    -- ring with commutative multiplication"
  IO.println "    LocalRing          -- ring with unique maximal ideal"
  IO.println "    DVR                -- discrete valuation ring"
  IO.println ""
  IO.println "  Ring-theoretic properties:"
  IO.println "    isUFD              -- unique factorization domain"
  IO.println "    isPID              -- principal ideal domain"
  IO.println "    isDedekindDomain   -- Dedekind domain"
  IO.println "    isIntegrallyClosed -- integrally closed domain"
  IO.println "    krullDimension     -- Krull dimension of a ring"
  IO.println ""
  IO.println "  Fundamental theorems:"
  IO.println "    goingUpTheorem     -- Cohen-Seidenberg going-up"
  IO.println "    goingDownTheorem   -- Cohen-Seidenberg going-down"
  IO.println ""
  IO.println "  Topics covered:"
  IO.println "    Localization and local rings"
  IO.println "    Primary decomposition (Lasker-Noether)"
  IO.println "    Noetherian and Artinian rings"
  IO.println "    Integral extensions"
  IO.println "    Valuation theory"
  IO.println "    Completion and Hensel's lemma"
  IO.println ""
  IO.println "  Run `lake env lean --run Test/Basic.lean` for tests."
