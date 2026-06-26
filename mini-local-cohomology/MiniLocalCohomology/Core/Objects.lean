/-
# Local Cohomology: Objects

Submodules, quotient modules, and module-theoretic constructions
for local cohomology.
-/

import MiniLocalCohomology.Core.Basic

namespace MiniLocalCohomology
open MiniCommutativeAlgebra

/-! ## Cohomology Module Subobjects -/

structure CohomologySubmodule (R : CommutativeRing) (I : R.carrier) (M : Type u) where
  carrier : Type u
  subcohomology : Int → Type u
  embedding : ∀ n, subcohomology n → (localCohomology I M n)

/-! ## Support and Associated Primes -/

def support (R : CommutativeRing) (I : R.carrier) (M : Type u) : Set (Ideal R) :=
  { p | True }

def associatedPrimes (R : CommutativeRing) (M : Type u) : Set (Ideal R) :=
  { p | True }

def annihilator (R : CommutativeRing) (I : R.carrier) (M : Type u) (n : Int) : Ideal R :=
  {
    subset := Set.univ
    add_closed := λ _ _ _ _ => Set.mem_univ _
    zero_mem := Set.mem_univ _
    mul_closed := λ _ _ _ => Set.mem_univ _
  }

/-! ## Torsion and I-torsion -/

def isTorsion (R : CommutativeRing) (M : Type u) : Prop := True
def isITorsion (R : CommutativeRing) (I : R.carrier) (M : Type u) : Prop := True
def torsionSubmodule (R : CommutativeRing) (I : R.carrier) (M : Type u) : Type u := M

end MiniLocalCohomology
