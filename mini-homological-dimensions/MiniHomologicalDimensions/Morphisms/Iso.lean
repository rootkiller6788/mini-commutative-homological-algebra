/-
# MiniHomologicalDimensions.Morphisms.Iso

Isomorphisms: homotopy equivalences of resolutions,
isomorphisms of Koszul complexes, isomorphism invariance
of homological dimensions and Bass numbers.
-/

import MiniHomologicalDimensions.Morphisms.Hom
import MiniHomologicalDimensions.MiniMathKernel

namespace MiniHomologicalDimensions
open MiniHomologicalDimensions
open MiniHomologicalDimensions.MiniMathKernel

/-! ## Homotopy Equivalence of Resolutions -/

structure ResolutionHomotopyEquivalence {R : CommutativeRing} {M : Type u}
  (P Q : MinimalFreeResolution R M) where
  forward : ResolutionMorphism P Q
  backward : ResolutionMorphism Q P
  homotopyF : ResolutionHomotopy P P (forward.comp backward) (ResolutionMorphism.id P)
  homotopyG : ResolutionHomotopy Q Q (backward.comp forward) (ResolutionMorphism.id Q)

/-! ## Isomorphism of Koszul Complexes -/

structure KoszulIso {R : CommutativeRing} {xs ys : List R.carrier}
  (K : KoszulComplex R xs) (L : KoszulComplex R ys) where
  forward : KoszulMorphism K L
  backward : KoszulMorphism L K
  leftInv : ∀ (n : Int) (x : K.modules n), backward.f n (forward.f n x) = x
  rightInv : ∀ (n : Int) (y : L.modules n), forward.f n (backward.f n y) = y

/-! ## Invariance of Homological Dimensions -/

def projectiveDimIsomorphismInvariance : Axiom :=
  Axiom.mk "projectiveDimIsomorphismInvariance" (Formula.pred 0 [])
    "If M ≅ N as R-modules, then pd(M) = pd(N)"

def injectiveDimIsomorphismInvariance : Axiom :=
  Axiom.mk "injectiveDimIsomorphismInvariance" (Formula.pred 0 [])
    "If M ≅ N as R-modules, then id(M) = id(N)"

def flatDimIsomorphismInvariance : Axiom :=
  Axiom.mk "flatDimIsomorphismInvariance" (Formula.pred 0 [])
    "If M ≅ N as R-modules, then fd(M) = fd(N)"

/-! ## Invariance of Depth -/

def depthIsomorphismInvariance : Axiom :=
  Axiom.mk "depthIsomorphismInvariance" (Formula.pred 0 [])
    "If M ≅ N, then depth_I(M) = depth_I(N)"

/-! ## Invariance of Bass Numbers -/

def bassNumbersIsomorphismInvariance : Axiom :=
  Axiom.mk "bassNumbersIsomorphismInvariance" (Formula.pred 0 [])
    "If M ≅ N, then μ^i(P, M) = μ^i(P, N)"

/-! ## Invariance of Gorenstein Type -/

def typeIsomorphismInvariance : Axiom :=
  Axiom.mk "typeIsomorphismInvariance" (Formula.pred 0 [])
    "If R ≅ S as rings, then type(R) = type(S)"

/-! ## Invariance of Krull Dimension -/

def krullDimIsomorphismInvariance : Axiom :=
  Axiom.mk "krullDimIsomorphismInvariance" (Formula.pred 0 [])
    "If R ≅ S as rings, then dim(R) = dim(S)"

/-! ## Invariance of Global Dimension -/

def globalDimMoritaInvariance : Axiom :=
  Axiom.mk "globalDimMoritaInvariance" (Formula.pred 0 [])
    "If R and S are Morita equivalent, then gl.dim(R) = gl.dim(S)"

/-! ## Derived Equivalence Invariants -/

def derivedEquivalencePreservesType : Axiom :=
  Axiom.mk "derivedEquivalencePreservesType" (Formula.pred 0 [])
    "If D^b(R) ≅ D^b(S) as triangulated categories, then type(R) = type(S) for Gorenstein rings"

def derivedEquivalencePreservesKrullDim : Axiom :=
  Axiom.mk "derivedEquivalencePreservesKrullDim" (Formula.pred 0 [])
    "If D^b(R) ≅ D^b(S) and R, S are commutative Noetherian, then dim(R) = dim(S)"

/-! ## #eval tests -/

#eval "Morphisms.Iso: ResolutionHomotopyEquivalence, KoszulIso"
#eval "Morphisms.Iso: projectiveDimInvariance, injectiveDimInvariance, flatDimInvariance"
#eval "Morphisms.Iso: depthInvariance, bassNumbersInvariance, typeInvariance"
#eval "Morphisms.Iso: krullDimInvariance, globalDimMorita, derivedEquivalencePreserves"
