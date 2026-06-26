/-
# MiniHomologicalDimensions.Bridges.ToGeometry

Bridge: homological dimensions to algebraic geometry.
Cohen-Macaulay schemes, Gorenstein schemes, regular schemes.
Intersection theory, Serre vanishing, Riemann-Roch.
Blow-ups and resolution of singularities.
-/

import MiniHomologicalDimensions.Theorems.Main
import MiniHomologicalDimensions.MiniMathKernel

namespace MiniHomologicalDimensions
open MiniHomologicalDimensions
open MiniHomologicalDimensions.MiniMathKernel

/-! ## Cohen-Macaulay and Gorenstein Schemes -/

structure CMScheme (X : Type u) where
  structureSheaf : X → CommutativeRing
  isCMAt : ∀ (x : X), Prop  -- O_{X,x} is Cohen-Macaulay
  dimension : Int

def cmSchemeCharacterization : Axiom :=
  Axiom.mk "cmSchemeCharacterization" (Formula.pred 0 [])
    "X is Cohen-Macaulay iff O_{X,x} is Cohen-Macaulay for all x, i.e., depth(O_{X,x}) = dim(O_{X,x})"

structure GorensteinScheme (X : Type u) extends CMScheme X where
  isGorensteinAt : ∀ (x : X), Prop  -- O_{X,x} is Gorenstein
  dualizingSheaf : X → Type u

/-! ## Serre's Criteria for Schemes -/

def serreNormalityScheme : Axiom :=
  Axiom.mk "serreNormalityScheme" (Formula.pred 0 [])
    "X is normal iff it is Cohen-Macaulay (S₂) and regular in codimension 1 (R₁)"

def serreRegularityScheme : Axiom :=
  Axiom.mk "serreRegularityScheme" (Formula.pred 0 [])
    "X is regular iff O_{X,x} is regular for all x; equivalently, gl.dim(O_{X,x}) = dim(O_{X,x}) for all x"

/-! ## Intersection Theory via Serre Multiplicities -/

def serreIntersectionMultiplicity : Axiom :=
  Axiom.mk "serreIntersectionMultiplicity" (Formula.pred 0 [])
    "i(M, N; x) = Σ_{i≥0} (-1)^i length(Tor_i^{O_{X,x}}(M_x, N_x)) — Serre's intersection multiplicity formula"

def bezoutTheoremViaTor : Axiom :=
  Axiom.mk "bezoutViaTor" (Formula.pred 0 [])
    "For curves C, D in P²: the intersection number C·D = Σ_{x∈C∩D} i(O_C, O_D; x) = (deg C)(deg D)"

/-! ## Serre Vanishing and Cohomological Dimension -/

def serreVanishingAmple : Axiom :=
  Axiom.mk "serreVanishingAmple" (Formula.pred 0 [])
    "For an ample line bundle L on a projective scheme X: H^i(X, F ⊗ L^⊗ n) = 0 for i > 0 and n >> 0"

def cohomologicalDimensionBound : Axiom :=
  Axiom.mk "cohomologicalDimension" (Formula.pred 0 [])
    "cd(X) = max{i | ∃ F coherent with H^i(X, F) ≠ 0} ≤ dim(X) with equality for Cohen-Macaulay X"

/-! ## Riemann-Roch and Hilbert Polynomial -/

def riemannRochHilbert : Axiom :=
  Axiom.mk "riemannRochHilbert" (Formula.pred 0 [])
    "χ(X, F(n)) = Σ (-1)^i dim H^i(X, F(n)) is a polynomial (the Hilbert polynomial) whose degree = dim(Supp(F))"

def grothendieckRiemannRochDim : Axiom :=
  Axiom.mk "grothendieckRiemannRochDim" (Formula.pred 0 [])
    "The Grothendieck-Riemann-Roch theorem computes the Chern character of derived pushforwards, with homological dimension controlling convergence of spectral sequences"

/-! ## Resolution of Singularities and Homological Dimensions -/

def resolutionPreservesCM : Axiom :=
  Axiom.mk "resolutionPreservesCM" (Formula.pred 0 [])
    "A resolution of singularities f: X̃ → X of a CM variety preserves Cohen-Macaulayness of the total space"

def hironakaResolutionCharZero : Axiom :=
  Axiom.mk "hironakaResolution" (Formula.pred 0 [])
    "Every variety over a field of characteristic 0 admits a resolution of singularities by a sequence of blow-ups"

/-! ## Blowup Dimension -/

def blowupDimFormula : Axiom :=
  Axiom.mk "blowupDim" (Formula.pred 0 [])
    "If X is a variety and Z ⊂ X is a smooth subvariety: dim(Bl_Z X) = dim(X) and the exceptional divisor has codim 1"

/-! ## #eval tests -/

#eval "Bridges.ToGeometry: CMScheme, cmSchemeCharacterization, GorensteinScheme"
#eval "Bridges.ToGeometry: serreNormalityScheme, serreRegularityScheme"
#eval "Bridges.ToGeometry: serreIntersectionMultiplicity, bezoutTheoremViaTor"
#eval "Bridges.ToGeometry: serreVanishingAmple, cohomologicalDimensionBound"
#eval "Bridges.ToGeometry: riemannRochHilbert, grothendieckRiemannRochDim"
#eval "Bridges.ToGeometry: resolutionPreservesCM, hironakaResolution, blowupDim"
