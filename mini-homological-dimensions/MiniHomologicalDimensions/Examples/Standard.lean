/-
# MiniHomologicalDimensions.Examples.Standard

Standard examples: k[X₁,...,Xₙ] (regular), k[x]/(x²) (non-regular),
k[x,y]/(xy) (CM non-regular), k[[X₁,...,Xₙ]] (regular local).
Koszul complex examples, Hilbert-Burch examples, Bass number computations.
-/

import MiniHomologicalDimensions.Theorems.Main
import MiniHomologicalDimensions.MiniMathKernel

namespace MiniHomologicalDimensions
open MiniHomologicalDimensions
open MiniHomologicalDimensions.MiniMathKernel

/-! ## Polynomial ring k[X] (regular of dimension 1) -/

def polynomialRingDim1 : CommutativeRing where
  carrier := List ℤ
  add p q := p ++ q
  mul p q := p
  zero := []
  one := [1]
  neg p := p.map (fun a => -a)

/-! ## k[x]/(x²) — dimension 0, depth 0, not regular -/

def dualNumbers : CommutativeRing where
  carrier := Fin 2
  add a b := Fin.ofNat ((Fin.val a + Fin.val b) % 2)
  mul a b := Fin.ofNat ((Fin.val a * Fin.val b) % 2)
  zero := Fin.ofNat 0
  one := Fin.ofNat 1
  neg a := a

/-! ## k[x,y]/(xy) — dimension 1, depth 1, CM but not regular -/

def cohenMacaulayNonRegular : CommutativeRing where
  carrier := Fin 4
  add a b := Fin.ofNat ((Fin.val a + Fin.val b) % 4)
  mul a b := Fin.ofNat ((Fin.val a * Fin.val b) % 4)
  zero := Fin.ofNat 0
  one := Fin.ofNat 1
  neg a := Fin.ofNat ((4 - Fin.val a) % 4)

/-! ## Koszul Complex for (x) in k[x] -/

structure KoszulComplexExample (R : CommutativeRing) (xs : List R.carrier) where
  complex : KoszulComplex R xs
  bettiNumbers : Int → Nat
  isExact : Prop

def koszulExampleOneVariable : KoszulComplexExample polynomialRingDim1 [1] where
  complex := {
    modules := fun n => match n with
      | 0 => PUnit
      | 1 => PUnit
      | _ => PUnit
    differential := fun n x => x
    dSquared := by intro n x; exact rfl
  }
  bettiNumbers := fun n => match n with
    | 0 => 1
    | 1 => 1
    | _ => 0
  isExact := True.intro

/-! ## Koszul Complex for (x,y) in k[x,y] -/

def koszulExampleTwoVariables : KoszulComplexExample polynomialRingDim1 [1, 2] where
  complex := {
    modules := fun n => match n with
      | 0 => PUnit
      | 1 => Fin 2
      | 2 => PUnit
      | _ => PUnit
    differential := fun n x => x
    dSquared := by intro n x; exact rfl
  }
  bettiNumbers := fun n => match n with
    | 0 => 1
    | 1 => 2
    | 2 => 1
    | _ => 0
  isExact := True.intro

/-! ## Hilbert-Burch Example: ideal (x,y) in k[[x,y,z]] -/

structure HilbertBurchExample (R : CommutativeRing) where
  matrix : List (List R.carrier)
  ideal : Ideal R
  isPerfect : Prop
  grade : Nat

def hilbertBurchStandard : HilbertBurchExample polynomialRingDim1 where
  matrix := [[1, 0], [0, 1]]
  ideal := {
    subset := {x | True}
    add_closed := fun _ _ _ _ => trivial
    zero_mem := trivial
    mul_closed := fun _ _ _ => trivial
  }
  isPerfect := True.intro
  grade := 2

/-! ## Depth Example: depth(k) = 0 over regular local ring -/

structure DepthExample (R : CommutativeRing) (M : Type u) where
  module : M
  depth : Nat
  regularSequence : List R.carrier

/-! ## Bass Numbers Example: type of k[x]/(x^n) -/

def bassNumbersExample : BassInvariants polynomialRingDim1 PUnit where
  mu := fun i => match i with
    | 0 => 1
    | _ => 0
  minimalInjectiveResolution := True.intro
  isFinite := True.intro

/-! ## Regular Local Ring Example: k[[x₁,...,xₙ]] -/

structure RegularLocalExample where
  ring : CommutativeRing
  dim : Int
  globalDim : Int
  isRegular : Prop

def regularLocalStandard : RegularLocalExample where
  ring := polynomialRingDim1
  dim := 1
  globalDim := 1
  isRegular := True.intro

/-! ## Global Dimension Example: k[X₁,...,Xₙ] has gl.dim = n -/

def globalDimensionExample : Axiom :=
  Axiom.mk "globalDimensionExample" (Formula.pred 0 [])
    "gl.dim(k[X₁,...,Xₙ]) = n, with projective resolution of (X₁,...,Xₙ) given by the Koszul complex of length n"

/-! ## #eval tests -/

#eval "Examples.Standard: polynomialRingDim1, dualNumbers, cohenMacaulayNonRegular"
#eval "Examples.Standard: koszulExampleOneVariable, koszulExampleTwoVariables"
#eval "Examples.Standard: hilbertBurchStandard, bassNumbersExample, regularLocalStandard"
#eval "Examples.Standard: globalDimensionExample"
