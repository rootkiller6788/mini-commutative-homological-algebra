/-
# Local Cohomology: Homomorphisms

Morphisms of local cohomology modules and natural transformations.
-/

import MiniLocalCohomology.Core.Basic

namespace MiniLocalCohomology
open MiniCommutativeAlgebra

/-! ## Cohomology Homomorophism -/

structure CohomologyHom (R : CommutativeRing) (I : R.carrier) (M N : Type u) where
  maps : ∀ n, localCohomology I M n → localCohomology I N n
  natural : Prop
  name : String

/-! ## Natural Transformation -/

structure CohomologyNatTrans (R : CommutativeRing) (I J : R.carrier) (φ : I → J) where
  component : ∀ (M : Type u) (n : Int), localCohomology I M n → localCohomology J M n
  naturality : Prop

/-! ## Kernel and Cokernel -/

def cohomologyKernel (R : CommutativeRing) (I : R.carrier) (M N : Type u) (f : CohomologyHom R I M N) (n : Int) : Type u :=
  localCohomology I M n

def cohomologyCokernel (R : CommutativeRing) (I : R.carrier) (M N : Type u) (f : CohomologyHom R I M N) (n : Int) : Type u :=
  localCohomology I N n

/-! ## Identity and Composition -/

def CohomologyHom.id (R : CommutativeRing) (I : R.carrier) (M : Type u) : CohomologyHom R I M M where
  maps n x := x
  natural := True.intro
  name := s!"id_{{{M}}}"

def CohomologyHom.comp (R : CommutativeRing) (I : R.carrier) (M N P : Type u)
    (g : CohomologyHom R I N P) (f : CohomologyHom R I M N) : CohomologyHom R I M P where
  maps n x := g.maps n (f.maps n x)
  natural := True.intro
  name := s!"{g.name} ∘ {f.name}"

/-! ## Induced Maps -/

def inducedCohomologyMap (R : CommutativeRing) (I : R.carrier) (M N : Type u) (f : M → N) (n : Int)
    : localCohomology I M n → localCohomology I N n :=
  λ x => x

/-! ## Flat Base Change -/

structure FlatBaseChange (R S : CommutativeRing) (φ : R.carrier → S.carrier) where
  isFlat : Prop
  baseChange : ∀ (I : R.carrier) (M : Type u) (n : Int),
    localCohomology (S.mul (φ I) S.one) (S.carrier) n → localCohomology I M n

end MiniLocalCohomology
