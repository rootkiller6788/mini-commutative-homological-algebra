/-
# Local Cohomology: Universal Constructions

Universal constructions for local cohomology: Cech complex,
Koszul complex, and injective resolutions.
-/

import MiniLocalCohomology.Core.Basic

namespace MiniLocalCohomology
open MiniCommutativeAlgebra

/-! ## Cech Complex -/

structure CechComplex (R : CommutativeRing) (I : R.carrier) (M : Type u) where
  generators : Set R.carrier
  complex : Int → Type u
  differential : ∀ n, complex n → complex (n + 1)
  isComplex : ∀ n x, differential (n + 1) (differential n x) = x

def CechComplex.cohomology (C : CechComplex R I M) (n : Int) : Type u := C.complex n

def cechCohomology (R : CommutativeRing) (f : R.carrier) (M : Type u) (n : Int) : Type u := M

/-! ## Alternating Cech Complex -/

structure AlternatingCechComplex (R : CommutativeRing) (f : R.carrier) (M : Type u) where
  altComplex : Int → Type u
  altDiff : ∀ n, altComplex n → altComplex (n + 1)

def AlternatingCechComplex.cohomology (C : AlternatingCechComplex R f M) (n : Int) : Type u := C.altComplex n

/-! ## Koszul Complex -/

structure KoszulComplex (R : CommutativeRing) (x : R.carrier) (M : Type u) where
  kComplex : Int → Type u
  kDifferential : ∀ n, kComplex n → kComplex (n + 1)

def KoszulComplex.cohomology (K : KoszulComplex R x M) (n : Int) : Type u := K.kComplex n

def koszulCohomology (R : CommutativeRing) (x : R.carrier) (M : Type u) (n : Int) : Type u := M

/-! ## Injective and Flat Resolutions -/

structure InjectiveResolution (R : CommutativeRing) (M : Type u) where
  resolution : Int → Type u
  augmentation : M → resolution 0
  isInjective : Prop

structure FlatResolution (R : CommutativeRing) (M : Type u) where
  resolution : Int → Type u
  augmentation : resolution 0 → M
  isFlat : Prop

/-! ## Direct Limit Construction -/

structure DirectLimit (R : CommutativeRing) (F : Nat → Type u) where
  colimit : Type u
  inclusions : ∀ n, F n → colimit
  universalProperty : Prop

def directLimitCohomology (R : CommutativeRing) (I : R.carrier) (M : Nat → Type u) (n : Int) : Type u :=
  localCohomology I (M 0) n

end MiniLocalCohomology
