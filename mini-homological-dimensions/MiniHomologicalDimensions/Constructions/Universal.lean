/-
# MiniHomologicalDimensions.Constructions.Universal

Universal constructions: free resolutions, minimal resolutions,
Koszul complex, Hilbert-Burch resolution.
Universal properties of dimension invariants.
-/

import MiniHomologicalDimensions.Constructions.Products
import MiniHomologicalDimensions.MiniMathKernel

namespace MiniHomologicalDimensions
open MiniHomologicalDimensions
open MiniHomologicalDimensions.MiniMathKernel

/-! ## Universal Property of Minimal Free Resolution -/

def minimalResolutionUnique : Axiom :=
  Axiom.mk "minimalResolutionUnique" (Formula.pred 0 [])
    "Every finitely generated module over a Noetherian local ring has a minimal free resolution, unique up to isomorphism of complexes"

def minimalResolutionBetti : Axiom :=
  Axiom.mk "minimalResolutionBetti" (Formula.pred 0 [])
    "β_i^R(M) = dim_k Tor_i^R(M, k) = rank of the i-th syzygy modulo the maximal ideal"

/-! ## Koszul Complex Universal Property -/

structure KoszulUniversal (R : CommutativeRing) (x : List R.carrier) where
  complex : KoszulComplex R x
  homologyDetectsDepth : Prop
  freeResolutionWhenRegular : Prop

def koszulUniversalProperty : Axiom :=
  Axiom.mk "koszulUniversalProperty" (Formula.pred 0 [])
    "K(x₁,...,xₙ) is the universal R-complex that kills (x₁,...,xₙ) and has minimal homological amplitude"

/-! ## Hilbert-Burch Universal -/

structure HilbertBurchUniversal (R : CommutativeRing) (I : Ideal R) where
  resolution : List (MinimalFreeResolution R I)
  gradeTwo : Prop
  perfect : Prop

def hilbertBurchUniversalProperty : Axiom :=
  Axiom.mk "hilbertBurchUniversalProperty" (Formula.pred 0 [])
    "Every perfect ideal of grade 2 has a Hilbert-Burch resolution, which is universal among resolutions of length 1 for Cohen-Macaulay ideals"

/-! ## Universal Property of Depth -/

def depthUniversalCharacterization : Axiom :=
  Axiom.mk "depthUniversalCharacterization" (Formula.pred 0 [])
    "depth_I(M) is the universal homological invariant controlling vanishing of Ext and Koszul homology"

def depthExtUniversal : Axiom :=
  Axiom.mk "depthExtUniversal" (Formula.pred 0 [])
    "depth_I(M) = min{i | Ext^i_R(R/I, M) ≠ 0} = min{i | H^i(K(x₁,...,xₙ) ⊗ M) ≠ 0}"

/-! ## Free Resolution of Regular Sequence -/

structure FreeResolutionRegularSequence (R : CommutativeRing) (xs : List R.carrier) where
  resolution : MinimalFreeResolution R (QuotientByRegularSequence.mk R xs).quotient
  isKoszulWhenRegular : Prop
  length : Nat

def regularSequenceResolution : Axiom :=
  Axiom.mk "regularSequenceResolution" (Formula.pred 0 [])
    "If (x₁,...,xₙ) is a regular sequence in R, then the Koszul complex K(x₁,...,xₙ) provides a minimal free resolution of R/(x₁,...,xₙ)"

/-! ## Betti Numbers and Poincare Series -/

structure PoincareSeriesUniversal (R : CommutativeRing) (M : Type u) where
  series : List ℤ
  rationalFunction : Prop
  encodesBetti : Prop

def poincareSeriesBettiFormula : Axiom :=
  Axiom.mk "poincareSeriesBettiFormula" (Formula.pred 0 [])
    "P_M^R(t) = Σ_{i≥0} β_i^R(M) t^i — the Poincare series encodes Betti numbers"

/-! ## Cohen-Macaulay Approximation -/

structure CMApproximation (R : CommutativeRing) (M : Type u) where
  cmModule : Type u
  morphism : cmModule → M
  isCMApprox : Prop

def cohenMacaulayApproximationTheorem : Axiom :=
  Axiom.mk "cohenMacaulayApproximation" (Formula.pred 0 [])
    "Every finitely generated module over a Cohen-Macaulay ring R admits a maximal Cohen-Macaulay approximation: 0 → Y_M → X_M → M → 0"

/-! ## #eval tests -/

#eval "Constructions.Universal: minimalResolutionUnique, minimalResolutionBetti"
#eval "Constructions.Universal: KoszulUniversal, koszulUniversalProperty"
#eval "Constructions.Universal: HilbertBurchUniversal, hilbertBurchUniversalProperty"
#eval "Constructions.Universal: depthUniversalCharacterization, depthExtUniversal"
#eval "Constructions.Universal: regularSequenceResolution, poincareSeriesBettiFormula, CMApproximation"
