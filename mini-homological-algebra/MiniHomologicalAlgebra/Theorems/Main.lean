/-
# MiniHomologicalAlgebra.Theorems.Main

Pillar theorems and total axiom inventory for homological algebra.
-/

import MiniHomologicalAlgebra.Theorems.Classification
import MiniMathKernel

open MiniMathKernel
open MiniHomologicalAlgebra

/-! ## Pillar Theorems of Homological Algebra -/

structure Pillars where
  snakeLemma : Axiom
  fiveLemma : Axiom
  zigzagLemma : Axiom
  nineLemma : Axiom
  horseshoeLemma : Axiom
  comparisonTheorem : Axiom
  torBalanced : Axiom
  extBalanced : Axiom
  grothendieckDuality : Axiom
  serreDuality : Axiom
  auslanderBuchsbaum : Axiom
  universalCoefficient : Axiom

def pillars : Pillars where
  snakeLemma := snakeLemmaTheorem
  fiveLemma := fiveLemmaTheorem
  zigzagLemma := zigzagLemmaTheorem
  nineLemma := nineLemmaTheorem
  horseshoeLemma := horseshoeLemmaTheorem
  comparisonTheorem := comparisonTheorem
  torBalanced := torIsBalancedTheorem
  extBalanced := extIsBalancedTheorem
  grothendieckDuality := grothendieckDuality
  serreDuality := serreDuality
  auslanderBuchsbaum := auslanderBuchsbaumTheorem
  universalCoefficient := universalCoefficientTheorem

/-! ## Pillar descriptions -/

def pillarDescriptions : List String :=
  [ "Snake Lemma: connecting homomorphism δ yields a 6-term exact sequence",
    "Five Lemma: iso on outer 4 corners ⇒ iso in middle of 5-term exact sequence",
    "Zigzag Lemma: quasi-isomorphisms induce isomorphisms on homology",
    "Nine Lemma: 3×3 exactness propagating to third row",
    "Horseshoe Lemma: SES of modules extends to SES of projective resolutions",
    "Comparison Theorem: projective/injective resolutions unique up to homotopy",
    "Tor Balanced: Tor computed from either argument's resolution",
    "Ext Balanced: Ext computed from either argument's resolution",
    "Grothendieck Duality: f^! right adjoint to Rf_* for proper morphisms",
    "Serre Duality: H^i(F) ≅ H^{n-i}(F^∨⊗ω_X)^* for smooth projective X",
    "Auslander-Buchsbaum: pd(M) + depth(M) = dim(R) for regular local R",
    "Universal Coefficient: H_n(C;G) splits as H_n(C)⊗G ⊕ Tor_1(H_{n-1}(C),G)" ]

/-! ## Total axiom inventory -/

def homologicalTotalAxioms : AxiomSystem :=
  AxiomSystem.empty
    |>.addAxioms homologicalAxioms.axioms
    |>.addAxioms #[snakeLemmaTheorem, fiveLemmaTheorem, zigzagLemmaTheorem]
    |>.addAxioms #[nineLemmaTheorem, horseshoeLemmaTheorem, comparisonTheorem]
    |>.addAxioms #[torIsBalancedTheorem, extIsBalancedTheorem]
    |>.addAxioms #[tensorHomAdjunction, localizationUniversal, completionUniversal]
    |>.addAxioms #[derivedFunctorUniversal, grothendieckVanishing]
    |>.addAxioms #[grothendieckDuality, serreDuality, universalCoefficientTheorem]
    |>.addAxioms #[auslanderBuchsbaumTheorem, serreNormalityTheorem, serreRegularityTheorem]
    |>.addAxioms #[cohenMacaulayFlatness, bassFormula, hochsterRobertsTheorem]
    |>.addAxioms #[newIntersectionTheorem, hochsterMonomialConjecture, zariskiMainTheorem]
    |>.addAxioms #[exactnessUnderLocalization, exactnessUnderCompletion]
    |>.addAxioms #[flatBaseChangeTheorem, projectionFormula, properBaseChange]
    |>.addAxioms #[artinReesTheorem, goingUpTheorem, goingDownTheorem]
    |>.addAxioms #[koszulDepthDetection, eulerPoincareFormula]
    |>.addAxioms #[classNumberFormula, hilbert90]
    |>.addAxioms #[deRhamTheorem, leraySS, cechDerivedComparison]
    |>.addAxioms #[riemannRoch, blowupFormula, serreVanishing]
    |>.addAxioms #[bettiTableFormula, hilbertSyzygyComputation]

/-! ## #eval tests -/

#eval "Theorems.Main: 12 pillar theorems"
#eval s!"Pillars: {pillarDescriptions.length} theorems"
#eval s!"Total homological axioms: {homologicalTotalAxioms.length}"
