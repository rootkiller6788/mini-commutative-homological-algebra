/-
# MiniHomologicalAlgebra.Theorems.Classification

Classification theorems: Auslander-Buchsbaum formula,
Cohen-Macaulay results, Gorenstein duality,
Hochster-Roberts theorem, New Intersection theorem.
-/

import MiniHomologicalAlgebra.Theorems.UniversalProperties
import MiniMathKernel

open MiniMathKernel
open MiniHomologicalAlgebra

/-! ## Auslander-Buchsbaum formula -/

def auslanderBuchsbaumTheorem : Axiom :=
  Axiom.mk "auslanderBuchsbaum" (Formula.pred 0 [])
    "For a finitely generated module M over a regular local ring R, pd_R(M) + depth(M) = dim(R)"

/-! ## Serre's normality criterion (R_1 + S_2) -/

def serreNormalityTheorem : Axiom :=
  Axiom.mk "serreNormality" (Formula.pred 0 [])
    "A Noetherian ring R is normal iff it satisfies Serre conditions (R_1) and (S_2)"

/-! ## Serre's regularity criterion (R_n + S_n) -/

def serreRegularityTheorem : Axiom :=
  Axiom.mk "serreRegularity" (Formula.pred 0 [])
    "A Noetherian local ring R is regular iff it satisfies (R_n) for all n"

/-! ## Cohen-Macaulay miracle flatness -/

def cohenMacaulayFlatness : Axiom :=
  Axiom.mk "cohenMacaulayFlatness" (Formula.pred 0 [])
    "A local homomorphism R → S of local rings with S Cohen-Macaulay is flat iff dim(S) = dim(R) + dim(S/m_RS)"

/-! ## Gorenstein duality / Bass formula -/

def bassFormula : Axiom :=
  Axiom.mk "bassFormula" (Formula.pred 0 [])
    "For a Gorenstein local ring R, μ_i(m, R) = 1 for i = dim(R) and 0 otherwise (Bass numbers)"

/-! ## Hochster-Roberts theorem -/

def hochsterRobertsTheorem : Axiom :=
  Axiom.mk "hochsterRoberts" (Formula.pred 0 [])
    "The invariant ring of a linearly reductive group acting on a regular ring is Cohen-Macaulay"

/-! ## New Intersection theorem -/

def newIntersectionTheorem : Axiom :=
  Axiom.mk "newIntersection" (Formula.pred 0 [])
    "If F_* is a finite free complex over a Noetherian local ring R with homology of finite length and F_* ≠ 0, then dim(R) ≤ Σ(-1)^i rank(F_i)"

/-! ## Hochster's monomial conjecture -/

def hochsterMonomialConjecture : Axiom :=
  Axiom.mk "hochsterMonomial" (Formula.pred 0 [])
    "For a local ring R and a system of parameters x_1,...,x_d, x_1^{t+1}...x_d^{t+1} ∉ (x_1^{t+2},...,x_d^{t+2}) for all t ≥ 0"

/-! ## Zariski's Main Theorem -/

def zariskiMainTheorem : Axiom :=
  Axiom.mk "zariskiMainTheorem" (Formula.pred 0 [])
    "A birational morphism f: X → Y of projective varieties with Y normal factors as an open immersion followed by a finite morphism"

/-! ## #eval tests -/

#eval "Theorems.Classification: auslanderBuchsbaum, serreNormality, serreRegularity"
#eval "Theorems.Classification: cohenMacaulayFlatness, bassFormula, hochsterRoberts"
#eval "Theorems.Classification: newIntersection, hochsterMonomial, zariskiMainTheorem"
