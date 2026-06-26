/-
# MiniHomologicalDimensions.Constructions.Quotients

Quotient constructions: R/(x) and dimension drop.
Change of rings for homological dimensions.
Localization and completion effects on dimensions.
-/

import MiniHomologicalDimensions.Constructions.Subobjects
import MiniHomologicalDimensions.MiniMathKernel

namespace MiniHomologicalDimensions
open MiniHomologicalDimensions
open MiniHomologicalDimensions.MiniMathKernel

/-! ## Quotient by Regular Element -/

structure QuotientByRegularElement (R : CommutativeRing) (x : R.carrier) where
  quotient : CommutativeRing
  proj : R.carrier → quotient.carrier
  isNonZeroDivisor : Prop
  dimDrops : Prop  -- dim(R/(x)) = dim(R) - 1 (if x not in minimal prime)

def krullDimDropsByRegular : Axiom :=
  Axiom.mk "krullDimDropsByRegular" (Formula.pred 0 [])
    "If x ∈ R is a non-zerodivisor, then dim(R/(x)) = dim(R) - 1"

def depthDropsByRegular : Axiom :=
  Axiom.mk "depthDropsByRegular" (Formula.pred 0 [])
    "If x ∈ I is M-regular, then depth_{I/(x)}(M/xM) = depth_I(M) - 1"

/-! ## Quotient by Regular Sequence -/

structure QuotientByRegularSequence (R : CommutativeRing) (xs : List R.carrier) where
  quotient : CommutativeRing
  proj : R.carrier → quotient.carrier
  isRegularSequence : Prop
  dimDrops : Prop  -- dim(R/(x₁,...,xₙ)) = dim(R) - n

def krullDimDropByRegularSequence : Axiom :=
  Axiom.mk "krullDimDropByRegularSequence" (Formula.pred 0 [])
    "If (x₁,...,xₙ) is an R-regular sequence, then dim(R/(x₁,...,xₙ)) = dim(R) - n"

/-! ## Change of Rings for Projective Dimension -/

structure ChangeOfRingsPD (R : CommutativeRing) (x : R.carrier) where
  baseChange : ∀ (M : Type u), projectiveDimension (M : Type u) → projectiveDimension (M : Type u)

def pdChangeOfRings : Axiom :=
  Axiom.mk "pdChangeOfRings" (Formula.pred 0 [])
    "If x is a non-zerodivisor on R and M, then pd_{R/(x)}(M/xM) ≤ pd_R(M) ≤ pd_{R/(x)}(M/xM) + 1"

/-! ## Change of Rings for Depth -/

def depthChangeOfRings : Axiom :=
  Axiom.mk "depthChangeOfRings" (Formula.pred 0 [])
    "If x is an R-regular element, then depth_{R/(x)}(M/xM) = depth_R(M) - 1"

/-! ## Localization Effects -/

structure LocalizationDimension (R : CommutativeRing) (S : Set R.carrier) where
  localized : CommutativeRing
  dimPreserved : Prop  -- dim(S⁻¹R) ≤ dim(R)
  depthPreserved : Prop

def localizationKrullDim : Axiom :=
  Axiom.mk "localizationKrullDim" (Formula.pred 0 [])
    "dim(S⁻¹R) = dim(R) - min{ht(P) | P ∩ S ≠ ∅} — Krull dimension under localization"

def localizationDepth : Axiom :=
  Axiom.mk "localizationDepth" (Formula.pred 0 [])
    "depth_{S⁻¹I}(S⁻¹M) = depth_I(M) when S consists of non-zerodivisors on M"

/-! ## Completion Effects -/

structure CompletionDimension (R : CommutativeRing) (I : Ideal R) where
  completed : CommutativeRing
  dimPreserved : Prop  -- dim(R̂_I) = dim(R) for Noetherian R
  depthPreserved : Prop

def completionKrullDim : Axiom :=
  Axiom.mk "completionKrullDim" (Formula.pred 0 [])
    "For a Noetherian local ring (R,m): dim(R̂) = dim(R)"

def completionDepth : Axiom :=
  Axiom.mk "completionDepth" (Formula.pred 0 [])
    "depth_I(R̂) = depth_{IR̂}(R̂) — depth is preserved under completion"

/-! ## #eval tests -/

#eval "Constructions.Quotients: QuotientByRegularElement, krullDimDropsByRegular, depthDropsByRegular"
#eval "Constructions.Quotients: QuotientByRegularSequence, krullDimDropByRegularSequence"
#eval "Constructions.Quotients: ChangeOfRingsPD, pdChangeOfRings, depthChangeOfRings"
#eval "Constructions.Quotients: LocalizationDimension, localizationKrullDim, localizationDepth"
#eval "Constructions.Quotients: CompletionDimension, completionKrullDim, completionDepth"
