/-
# MiniHomologicalAlgebra.Core.Laws

Axioms: d²=0, exactness, Snake Lemma, Five Lemma, Zigzag Lemma,
Nine Lemma, Horseshoe Lemma, spectral sequence convergence,
derived functor axioms.
-/

import MiniHomologicalAlgebra.Core.Basic
import MiniHomologicalAlgebra.Core.Objects
import MiniMathKernel

open MiniMathKernel
open MiniHomologicalAlgebra

/-! ## Complex axioms -/

def dSquaredAxiom : Axiom :=
  Axiom.mk "dSquared" (Formula.pred 0 []) "d_n ∘ d_{n+1} = 0 in every chain complex"

def dSquaredCochainAxiom : Axiom :=
  Axiom.mk "dSquaredCochain" (Formula.pred 0 []) "d^n ∘ d^{n-1} = 0 in every cochain complex"

def complexHomotopyAxiom : Axiom :=
  Axiom.mk "complexHomotopy" (Formula.pred 0 []) "Chain homotopic maps induce the same map on homology"

def complexAxioms : AxiomSystem :=
  AxiomSystem.empty.addAxioms #[dSquaredAxiom, dSquaredCochainAxiom, complexHomotopyAxiom]

/-! ## Homology axioms -/

def homologyFunctorialAxiom : Axiom :=
  Axiom.mk "homologyFunctorial" (Formula.pred 0 [])
    "Homology is a functor from Ch(R) to graded R-modules"

def longExactSequenceAxiom : Axiom :=
  Axiom.mk "longExactSequence" (Formula.pred 0 [])
    "A short exact sequence of complexes induces a long exact sequence in homology"

def homologyIsExactAxiom : Axiom :=
  Axiom.mk "homologyIsExact" (Formula.pred 0 [])
    "A chain complex is exact iff all homology groups vanish"

def comparisonTheoremAxiom : Axiom :=
  Axiom.mk "comparisonTheorem" (Formula.pred 0 [])
    "Any two projective resolutions are chain homotopy equivalent"

def snakeLemmaAxiom : Axiom :=
  Axiom.mk "snakeLemma" (Formula.pred 0 [])
    "Given a commutative diagram with exact rows, there is a connecting homomorphism making a 6-term exact sequence"

def homologyAxioms : AxiomSystem :=
  AxiomSystem.empty.addAxioms #[homologyFunctorialAxiom, longExactSequenceAxiom,
    homologyIsExactAxiom, comparisonTheoremAxiom, snakeLemmaAxiom]

/-! ## Lemma axioms -/

def fiveLemmaAxiom : Axiom :=
  Axiom.mk "fiveLemma" (Formula.pred 0 [])
    "If f_1, f_2, f_4, f_5 are isomorphisms in a commutative diagram of exact rows, then f_3 is an isomorphism"

def zigzagLemmaAxiom : Axiom :=
  Axiom.mk "zigzagLemma" (Formula.pred 0 [])
    "A quasi-isomorphism induces an isomorphism on homology by zigzag"

def nineLemmaAxiom : Axiom :=
  Axiom.mk "nineLemma" (Formula.pred 0 [])
    "A 3x3 commutative diagram with exact columns and two exact rows has the third row exact"

def horseshoeLemmaAxiom : Axiom :=
  Axiom.mk "horseshoeLemma" (Formula.pred 0 [])
    "Resolutions of M' and M'' extend to a resolution of M for a short exact sequence 0 -> M' -> M -> M'' -> 0"

def lemmaAxioms : AxiomSystem :=
  AxiomSystem.empty.addAxioms #[fiveLemmaAxiom, zigzagLemmaAxiom, nineLemmaAxiom, horseshoeLemmaAxiom]

/-! ## Derived functor axioms -/

def derivedFunctorExistence : Axiom :=
  Axiom.mk "derivedFunctorExistence" (Formula.pred 0 [])
    "Left and right derived functors exist and are functorial"

def torIsBalanced : Axiom :=
  Axiom.mk "torIsBalanced" (Formula.pred 0 [])
    "Tor_n^R(A,B) can be computed from a projective resolution of either argument"

def extIsBalanced : Axiom :=
  Axiom.mk "extIsBalanced" (Formula.pred 0 [])
    "Ext_R^n(A,B) can be computed from a projective resolution of A or an injective resolution of B"

def derivedFunctorUniversal : Axiom :=
  Axiom.mk "derivedFunctorUniversal" (Formula.pred 0 [])
    "Derived functors satisfy a universal property among exact delta-functors"

def derivedFunctorAxioms : AxiomSystem :=
  AxiomSystem.empty.addAxioms #[derivedFunctorExistence, torIsBalanced, extIsBalanced, derivedFunctorUniversal]

/-! ## Spectral sequence axioms -/

def spectralSequenceConvergence : Axiom :=
  Axiom.mk "spectralSequenceConvergence" (Formula.pred 0 [])
    "Every spectral sequence in a complete category converges to its abutment"

def grothendieckSpectralSequence : Axiom :=
  Axiom.mk "grothendieckSpectralSequence" (Formula.pred 0 [])
    "E_2^{p,q} = R^p G (R^q F (A)) => R^{p+q} (G o F)(A) for composable left-exact functors"

def leraySpectralSequence : Axiom :=
  Axiom.mk "leraySpectralSequence" (Formula.pred 0 [])
    "E_2^{p,q} = H^p(Y, R^q f_* F) => H^{p+q}(X, F) for a morphism of ringed spaces f: X -> Y"

def spectralSequenceAxioms : AxiomSystem :=
  AxiomSystem.empty.addAxioms #[spectralSequenceConvergence, grothendieckSpectralSequence, leraySpectralSequence]

/-! ## Total axiom system -/

def homologicalAxioms : AxiomSystem :=
  AxiomSystem.empty
    |>.addAxioms complexAxioms.axioms
    |>.addAxioms homologyAxioms.axioms
    |>.addAxioms lemmaAxioms.axioms
    |>.addAxioms derivedFunctorAxioms.axioms
    |>.addAxioms spectralSequenceAxioms.axioms

/-! ## #eval tests -/

#eval "Core.Laws: 19 axioms (3 complex + 5 homology + 4 lemmas + 4 derived-functor + 3 spectral-sequence)"
#eval s!"Total base axioms: {homologicalAxioms.length}"
