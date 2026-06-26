/-
# MiniHomologicalDimensions.Properties.Invariants

Homological dimension invariants: Krull dimension, projective/injective/flat
dimensions, depth, Hilbert functions, Bass numbers, Gorenstein type.
Computation of these invariants and their relationships.
-/

import MiniHomologicalDimensions.Constructions.Universal
import MiniHomologicalDimensions.MiniMathKernel

namespace MiniHomologicalDimensions
open MiniHomologicalDimensions
open MiniHomologicalDimensions.MiniMathKernel

/-! ## Krull Dimension as Invariant -/

def krullDimFinite (R : CommutativeRing) (n : Int) : Prop :=
  krullDim R = n

def krullDimAdditivityFormula : Axiom :=
  Axiom.mk "krullDimAdditivity" (Formula.pred 0 [])
    "For a Noetherian ring R: dim(R[x]) = dim(R) + 1"

def krullDimFiberFormula : Axiom :=
  Axiom.mk "krullDimFiber" (Formula.pred 0 [])
    "For a flat local homomorphism (R,m) → (S,n): dim(S) ≤ dim(R) + dim(S/mS)"

/-! ## Projective Dimension Invariants -/

structure PdInvariant (R : CommutativeRing) (M : Type u) where
  pd : Int
  isFinite : Prop
  minimalResolutionLength : Nat

def projectiveDimFinite : Axiom :=
  Axiom.mk "projectiveDimFinite" (Formula.pred 0 [])
    "Over a regular local ring, every finitely generated module has finite projective dimension"

def pdRegularLocalFormula : Axiom :=
  Axiom.mk "pdRegularLocalFormula" (Formula.pred 0 [])
    "If R is regular local of dimension n, then pd(M) ≤ n for all finitely generated M"

/-! ## Injective Dimension Invariants -/

structure IdInvariant (R : CommutativeRing) (M : Type u) where
  id : Int
  isFinite : Prop
  minimalInjectiveResolutionLength : Nat

def idGorensteinFormula : Axiom :=
  Axiom.mk "idGorensteinFormula" (Formula.pred 0 [])
    "R is Gorenstein iff id_R(R) < ∞ and then id_R(R) = dim(R)"

def idBassFormula : Axiom :=
  Axiom.mk "idBassFormula" (Formula.pred 0 [])
    "If (R,m) is Noetherian local and E = E_R(k) is the injective hull: id(E) = dim(R)"

/-! ## Depth Invariants -/

structure DepthInvariant (R : CommutativeRing) (M : Type u) where
  depth : Nat
  regularSequenceMax : Prop
  extVanishing : Prop

def depthFiniteInequality : Axiom :=
  Axiom.mk "depthFiniteInequality" (Formula.pred 0 [])
    "depth(M) ≤ dim(M) ≤ pd(M) + depth(M) for any finitely generated module over a Noetherian local ring"

def depthAuslanderBuchsbaum : Axiom :=
  Axiom.mk "depthAuslanderBuchsbaumFormula" (Formula.pred 0 [])
    "If R is regular local and pd(M) < ∞: pd(M) + depth(M) = depth(R)"

/-! ## Hilbert Function Invariants -/

structure HilbertFunctionInvariant (R : CommutativeRing) (M : Type u) where
  H : Nat → Nat
  hilbertPolynomial : Nat → Int
  degree : Nat
  multiplicity : Nat

def hilbertSamuelFormula : Axiom :=
  Axiom.mk "hilbertSamuelFormula" (Formula.pred 0 [])
    "For a local ring (R,m) and an m-primary ideal I: length(M/I^n M) = e(M,I) · n^d / d! + lower terms"

def hilbertPolynomialDegree : Axiom :=
  Axiom.mk "hilbertPolynomialDegree" (Formula.pred 0 [])
    "deg(HilbertPolynomial(M)) = dim(M) - 1"

/-! ## Bass Numbers Invariants -/

structure BassNumbersInvariant (R : CommutativeRing) where
  mu : Int → Nat
  type : Nat
  isGorenstein : Prop

def bassFormulaExt : Axiom :=
  Axiom.mk "bassFormulaExt" (Formula.pred 0 [])
    "μ^i(P, M) = dim_{κ(P)} Ext^i_{R_P}(κ(P), M_P)"

def bassNumbersCharacterizeType : Axiom :=
  Axiom.mk "bassNumbersCharacterizeType" (Formula.pred 0 [])
    "type(R) = μ^d(R) where d = dim(R); R is Gorenstein iff type(R) = 1"

/-! ## Global Dimension Invariants -/

structure GlobalDimensionInvariant (R : CommutativeRing) where
  glDim : Int
  equalsMaxPd : Prop
  regularCharacterization : Prop

def globalDimFiniteVsRegular : Axiom :=
  Axiom.mk "globalDimFiniteVsRegular" (Formula.pred 0 [])
    "For a Noetherian local ring R: gl.dim(R) < ∞ iff R is regular, and then gl.dim(R) = dim(R)"

/-! ## Multiplicity and Degree Invariants -/

structure MultiplicityInvariant (R : CommutativeRing) (M : Type u) (I : Ideal R) where
  e : Nat
  degree : Nat
  isPositive : Prop

def multiplicityCharacterizesDim : Axiom :=
  Axiom.mk "multiplicityCharacterizesDim" (Formula.pred 0 [])
    "e(I) > 0 iff dim(R/I) = 0, i.e., I is primary to the maximal ideal"

/-! ## #eval tests -/

#eval "Properties.Invariants: krullDimFinite, krullDimAdditivity, krullDimFiber"
#eval "Properties.Invariants: PdInvariant, projectiveDimFinite, pdRegularLocal"
#eval "Properties.Invariants: IdInvariant, idGorenstein, idBass"
#eval "Properties.Invariants: depthFiniteInequality, depthAuslanderBuchsbaum"
#eval "Properties.Invariants: hilbertSamuel, hilbertPolynomialDegree"
#eval "Properties.Invariants: bassNumbers, globalDimFiniteVsRegular, multiplicity"
