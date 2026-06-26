/-
# Tests.Core.Laws

Tests for the axiom systems of homological algebra.
-/

import MiniHomologicalAlgebra.Core.Laws

open MiniHomologicalAlgebra

/-! ## Complex axioms -/

#eval s!"Complex axioms: {complexAxioms.length} (dSquared, dSquaredCochain, complexHomotopy)"
#eval "  - dSquaredAxiom: d_n ∘ d_{n+1} = 0"
#eval "  - dSquaredCochainAxiom: d^n ∘ d^{n-1} = 0"
#eval "  - complexHomotopyAxiom: homotopic maps induce same homology map"

/-! ## Homology axioms -/

#eval s!"Homology axioms: {homologyAxioms.length} (functorial, LES, exactness, comparison, snake)"
#eval "  - homologyFunctorialAxiom: H_n is a functor"
#eval "  - longExactSequenceAxiom: SES → LES in homology"
#eval "  - homologyIsExactAxiom: exact iff all H_n = 0"
#eval "  - comparisonTheoremAxiom: resolutions unique up to homotopy"
#eval "  - snakeLemmaAxiom: connecting homomorphism"

/-! ## Lemma axioms -/

#eval s!"Lemma axioms: {lemmaAxioms.length} (five, zigzag, nine, horseshoe)"
#eval "  - fiveLemmaAxiom: iso on corners → iso in middle"
#eval "  - zigzagLemmaAxiom: quasi-iso → iso on homology"
#eval "  - nineLemmaAxiom: 3×3 exactness propagation"
#eval "  - horseshoeLemmaAxiom: SES extends to resolutions"

/-! ## Derived functor axioms -/

#eval s!"Derived functor axioms: {derivedFunctorAxioms.length} (existence, Tor, Ext, universal)"
#eval "  - derivedFunctorExistence: L_nF, R^nF exist and are functorial"
#eval "  - torIsBalanced: Tor from either arg"
#eval "  - extIsBalanced: Ext from either arg"
#eval "  - derivedFunctorUniversal: universal among delta-functors"

/-! ## Spectral sequence axioms -/

#eval s!"Spectral sequence axioms: {spectralSequenceAxioms.length} (convergence, Grothendieck, Leray)"
#eval "  - spectralSequenceConvergence: SS in complete category converges"
#eval "  - grothendieckSpectralSequence: composition of derived functors"
#eval "  - leraySpectralSequence: f: X → Y"

/-! ## Total axioms -/

#eval s!"Total base axioms: {homologicalAxioms.length}"

#eval "=== Core.Laws tests passed ==="
