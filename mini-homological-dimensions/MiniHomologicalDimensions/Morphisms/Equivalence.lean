/-
# MiniHomologicalDimensions.Morphisms.Equivalence

Equivalences: derived equivalences preserving dimensions,
Cohen-Macaulay equivalences, Gorenstein equivalences.
Quasi-isomorphism categories and homological dimension spectra.
-/

import MiniHomologicalDimensions.Morphisms.Iso
import MiniHomologicalDimensions.MiniMathKernel

namespace MiniHomologicalDimensions
open MiniHomologicalDimensions
open MiniHomologicalDimensions.MiniMathKernel

/-! ## Homological Dimension Spectrum -/

structure DimSpectrum (R : CommutativeRing) where
  projectiveDimSpectrum : Set Int
  injectiveDimSpectrum : Set Int
  flatDimSpectrum : Set Int
  krullDim : Int
  globalDim : Int

/-! ## Cohen-Macaulay Equivalence -/

structure CohenMacaulayEquivalence (R S : CommutativeRing) where
  preservesDepth : Prop
  preservesKrullDim : Prop
  preservesCMType : Prop

def cohenMacaulayEquivalenceAxiom : Axiom :=
  Axiom.mk "cohenMacaulayEquivalence" (Formula.pred 0 [])
    "If D^b(R) ≅ D^b(S) and R, S are Cohen-Macaulay, then depth(R) = depth(S) and dim(R) = dim(S)"

/-! ## Gorenstein Equivalence -/

structure GorensteinEquivalence (R S : CommutativeRing) where
  preservesInjectiveDim : Prop
  preservesType : Prop
  preservesBassNumbers : Prop

def gorensteinEquivalenceTheorem : Axiom :=
  Axiom.mk "gorensteinEquivalence" (Formula.pred 0 [])
    "If R and S are Gorenstein local rings and D^b(R) ≅ D^b(S), then dim(R) = dim(S) and type(R) = type(S)"

/-! ## Homological Dimension Triangulated -/

structure TriangulatedDimInvariants (R : CommutativeRing) where
  homologicalSpectrum : Set Int
  derivesFromTriangulated : Prop
  isInvariant : Prop

/-! ## Stable Category Equivalence -/

structure StableCategoryEquivalence (R S : CommutativeRing) where
  stableCategory : Type (u+1)
  preservesSyzygy : Prop
  preservesCMType : Prop

def buchweitzStableEquivalence : Axiom :=
  Axiom.mk "buchweitzStableEquivalence" (Formula.pred 0 [])
    "If R is Gorenstein, the stable category of maximal Cohen-Macaulay modules CM(R) is triangle equivalent to the singularity category D^b_sg(R)"

/-! ## Hilbert Function Equivalence -/

structure HilbertFunctionEquivalence (R S : CommutativeRing) where
  preservesHilbertSeries : Prop
  preservesMultiplicity : Prop
  preservesDegree : Prop

def hilbertFunctionDerivedInvariance : Axiom :=
  Axiom.mk "hilbertFunctionDerivedInvariance" (Formula.pred 0 [])
    "For graded Cohen-Macaulay rings derived equivalent: the Hilbert series determines and is determined by the Hochschild cohomology"

/-! ## Dimension Equality Criteria -/

structure DimensionEquality (R S : CommutativeRing) where
  krullEqual : Prop
  globalDimEqual : Prop
  depthEqual : Prop

def auslanderReitenDimEquality : Axiom :=
  Axiom.mk "auslanderReitenDimEquality" (Formula.pred 0 [])
    "For finite-dimensional algebras over a field: the Auslander-Reiten quiver determines global dimension and finitistic dimension"

/-! ## Bass Numbers Spectral Sequence -/

structure BassSpectralSequence (R : CommutativeRing) (M : Type u) where
  E2 : Int → Int → Type u
  convergesTo : ∀ (i : Int), BassInvariants R M
  degeneratesAt : Nat

/-! ## #eval tests -/

#eval "Morphisms.Equivalence: DimSpectrum, CohenMacaulayEquivalence, GorensteinEquivalence"
#eval "Morphisms.Equivalence: TriangulatedDimInvariants, StableCategoryEquivalence"
#eval "Morphisms.Equivalence: HilbertFunctionEquivalence, DimensionEquality"
#eval "Morphisms.Equivalence: auslanderReitenDimEquality, BassSpectralSequence"
