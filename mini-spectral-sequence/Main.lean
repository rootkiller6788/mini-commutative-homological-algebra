/-
# MiniSpectralSequence — Main Entry Point

Spectral sequences for homological algebra, algebraic topology,
and algebraic geometry. Provides Grothendieck, Leray, Serre,
Adams, and Bockstein spectral sequences.
-/
import MiniSpectralSequence

open MiniSpectralSequence

/-- Print package info about mini-spectral-sequence. -/
def printPackageInfo : IO Unit := do
  IO.println "══════════════════════════════════════════════"
  IO.println "  MiniSpectralSequence v0.1.0"
  IO.println "  Spectral Sequences in Lean 4"
  IO.println "══════════════════════════════════════════════"
  IO.println ""
  IO.println "Core concepts:"
  IO.println "  - SpectralSequence pages indexed by Nat"
  IO.println "  - Differential d_r of bidegree (-r, r-1) or (r, 1-r)"
  IO.println "  - Convergence to the associated graded of a limit filtration"
  IO.println ""
  IO.println "Named spectral sequences:"
  IO.println "  - Grothendieck: composite of derived functors"
  IO.println "  - Leray:       derived pushforward for sheaf cohomology"
  IO.println "  - Serre:       cohomology of a fibration"
  IO.println "  - Adams:       stable homotopy groups via Steenrod algebra"
  IO.println "  - Bockstein:   torsion via mod-p reduction"
  IO.println ""
  IO.println "Constructions:"
  IO.println "  - FilteredComplex  → spectral sequence of a filtration"
  IO.println "  - ExactCouple      → derived couple = next page"
  IO.println "  - DoubleComplex    → two spectral sequences, one total cohomology"
  IO.println "  - TensorProduct    → Künneth spectral sequence"
  IO.println ""
  IO.println "Properties: collapse, degeneration, convergence, edge homomorphisms"
  IO.println "══════════════════════════════════════════════"

/-- Print filtered complex sample data. -/
def printFilteredInfo : IO Unit := do
  IO.println "FilteredComplex (R: CommutativeRing):"
  IO.println "  associatedGraded: the E_0 page of the spectral sequence"
  IO.println "  filtrationSpectralSequence → converges to H^*(total complex)"

/-- Print exact couple sample data. -/
def printExactCoupleInfo : IO Unit := do
  IO.println "ExactCouple (R: CommutativeRing): D ⇄ E, triangle exact"
  IO.println "  derivedCouple → (E', d') = next page of the spectral sequence"
  IO.println "  exactCoupleToSpectralSequence → E_r pages from iterated derived couples"

/-- Main entry point. -/
def main : IO Unit := do
  printPackageInfo
  IO.println ""
  printFilteredInfo
  IO.println ""
  printExactCoupleInfo

-- #eval warm-up checks (compile-time)
#eval "Main.lean — SpectralSequence pages: Nat-indexed bigraded objects"
#eval "Main.lean — Differential: d_r ∘ d_r = 0, d_r+1 induced from ker d_r / im d_r"
#eval "Main.lean — Convergence: E_r ⇒ H^*, edge homomorphisms, five-term exact sequence"
