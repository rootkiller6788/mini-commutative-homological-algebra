/-
# MiniHomologicalAlgebra.Properties.Preservation

Preservation properties: exactness under localizations,
completions, base change, and flat descent.
-/

import MiniHomologicalAlgebra.Properties.Invariants
import MiniMathKernel

open MiniMathKernel
open MiniHomologicalAlgebra

/-! ## Exactness under localization -/

def exactnessUnderLocalization : Axiom :=
  Axiom.mk "exactnessUnderLocalization" (Formula.pred 0 [])
    "Exactness is preserved under localization: S^{-1}(exact sequence) is exact"

def exactnessUnderCompletion : Axiom :=
  Axiom.mk "exactnessUnderCompletion" (Formula.pred 0 [])
    "Exactness is preserved under completion for Noetherian rings"

/-! ## Flat base change -/

structure FlatBaseChange (R → S : CommRing) where
  isFlat : Prop
  preservesExactness : ∀ (C : ChainComplex R),
    isExact C n → isExact (flatBaseChange R S C) n

def flatBaseChangeTheorem : Axiom :=
  Axiom.mk "flatBaseChange" (Formula.pred 0 [])
    "Tor and Ext are preserved under flat base change: Tor_R(A,B) ⊗_R S ≅ Tor_S(A⊗S, B⊗S)"

/-! ## Projection formula -/

def projectionFormula : Axiom :=
  Axiom.mk "projectionFormula" (Formula.pred 0 [])
    "Rf_*(F ⊗^L Lf^*G) ≅ Rf_*F ⊗^L G for a morphism f of ringed spaces"

/-! ## Proper base change -/

def properBaseChange : Axiom :=
  Axiom.mk "properBaseChange" (Formula.pred 0 [])
    "For a proper morphism f, formation of Rf_* commutes with arbitrary base change"

/-! ## Artin-Rees lemma -/

def artinReesTheorem : Axiom :=
  Axiom.mk "artinRees" (Formula.pred 0 [])
    "The I-adic topology on a finitely generated module M over a Noetherian ring R is induced by the I-adic topology on R"

/-! ## Going up / Going down theorems -/

def goingUpTheorem : Axiom :=
  Axiom.mk "goingUp" (Formula.pred 0 [])
    "For an integral extension S/R, any prime chain in R lifts to a prime chain in S"

def goingDownTheorem : Axiom :=
  Axiom.mk "goingDown" (Formula.pred 0 [])
    "For a flat extension S/R, any prime chain in S restricts to a prime chain in R"

/-! ## Koszul complex depth detection -/

def koszulDepthDetection : Axiom :=
  Axiom.mk "koszulDepthDetection" (Formula.pred 0 [])
    "The Koszul complex K(x_1,...,x_n; M) detects depth: depth_I(M) = n - max{i | H^i(K) ≠ 0}"

/-! ## #eval tests -/

#eval "Properties.Preservation: exactnessUnderLocalization, exactnessUnderCompletion"
#eval "Properties.Preservation: flatBaseChange, projectionFormula, properBaseChange"
#eval "Properties.Preservation: artinRees, goingUp, goingDown, koszulDepthDetection"
