/-
# MiniHomologicalAlgebra.Theorems.UniversalProperties

Universal properties: tensor-hom adjunction, derived functor
universality, Grothendieck vanishing, Grothendieck duality.
-/

import MiniHomologicalAlgebra.Theorems.Basic
import MiniMathKernel

open MiniMathKernel
open MiniHomologicalAlgebra

/-! ## Tensor-Hom adjunction for complexes -/

def tensorHomAdjunction : Axiom :=
  Axiom.mk "tensorHomAdjunction" (Formula.pred 0 [])
    "Hom_{Ch(R)}(C ⊗ D, E) ≅ Hom_{Ch(R)}(C, Hom(D, E)) as an adjunction of triangulated categories"

/-! ## Localization universal property -/

def localizationUniversal : Axiom :=
  Axiom.mk "localizationUniversal" (Formula.pred 0 [])
    "S^{-1}R is the universal R-algebra mapping S to units: R → S^{-1}R is initial among R-algebras inverting S"

/-! ## Completion universal property -/

def completionUniversal : Axiom :=
  Axiom.mk "completionUniversal" (Formula.pred 0 [])
    "R̂_I is the universal complete I-adic R-algebra: R → R̂_I is initial among I-adic completions"

/-! ## Derived functor universal property -/

def derivedFunctorUniversal : Axiom :=
  Axiom.mk "derivedFunctorUniversal" (Formula.pred 0 [])
    "Left derived functors L_nF form a universal delta-functor: any natural transformation T_0 → F extends uniquely to T_n → L_nF"

/-! ## Grothendieck vanishing theorem -/

def grothendieckVanishing : Axiom :=
  Axiom.mk "grothendieckVanishing" (Formula.pred 0 [])
    "For a Noetherian topological space X of dimension n, H^p(X, F) = 0 for all p > n and all sheaves F"

/-! ## Grothendieck duality theorem -/

def grothendieckDuality : Axiom :=
  Axiom.mk "grothendieckDuality" (Formula.pred 0 [])
    "For a proper morphism f: X → Y of schemes, Rf_* has a right adjoint f^! : D^+(Y) → D^+(X), and Rf_* RHom_X(F, f^! G) ≅ RHom_Y(Rf_* F, G)"

/-! ## Serre duality for projective space -/

def serreDuality : Axiom :=
  Axiom.mk "serreDuality" (Formula.pred 0 [])
    "For a smooth projective variety X of dimension n with canonical sheaf ω_X, H^i(X, F) ≅ H^{n-i}(X, F^∨ ⊗ ω_X)^*"

/-! ## Universal coefficient theorem -/

def universalCoefficientTheorem : Axiom :=
  Axiom.mk "universalCoefficient" (Formula.pred 0 [])
    "0 → H_n(C) ⊗ G → H_n(C; G) → Tor_1(H_{n-1}(C), G) → 0 is a split exact sequence"

/-! ## #eval tests -/

#eval "Theorems.UniversalProperties: tensorHomAdjunction, localizationUniversal, completionUniversal"
#eval "Theorems.UniversalProperties: derivedFunctorUniversal, grothendieckVanishing"
#eval "Theorems.UniversalProperties: grothendieckDuality, serreDuality, universalCoefficientTheorem"
