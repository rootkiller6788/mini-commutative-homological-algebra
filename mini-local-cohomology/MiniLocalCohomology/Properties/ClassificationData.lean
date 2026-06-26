/-
# Local Cohomology: Classification Data

Classification data for local cohomology modules:
finiteness properties, coherent cohomology, and characteristic data.
-/

import MiniLocalCohomology.Core.Basic

namespace MiniLocalCohomology
open MiniCommutativeAlgebra

/-! ## Finiteness of Cohomology -/

structure FinitenessData (R : CommutativeRing) (I : R.carrier) (M : Type u) where
  isFinite : Set Int
  minimalIndex : Int
  maximalIndex : Int

def isFinitelyGeneratedCohomology (R : CommutativeRing) (I : R.carrier) (M : Type u) (n : Int) : Prop := True

/-! ## Artinian Cohomology -/

def isArtinianCohomology (R : CommutativeRing) (I : R.carrier) (M : Type u) (n : Int) : Prop :=
  artinianRing R

/-! ## Coherent Cohomology -/

structure CoherentData (R : CommutativeRing) (I : R.carrier) where
  dim : Nat
  regularSequence : List R.carrier
  isCoherent : Prop

/-! ## Bass Numbers -/

structure BassNumbers (R : CommutativeRing) (I : R.carrier) (M : Type u) where
  bass : Int → Int → Nat
  finiteness : ∀ (n i : Int), i ≤ 0 → bass n i = 0

/-! ## Hilbert Function of Cohomology -/

structure HilbertFunction (R : CommutativeRing) (I : R.carrier) (M : Type u) where
  hilbert : Int → Nat
  polynomial : String

/-! ## Characteristic p Lyubeznik Numbers -/

structure LyubeznikNumbers (R : CommutativeRing) (I : R.carrier) where
  lyubeznik : Int → Int → Nat
  characteristic : Nat

end MiniLocalCohomology
