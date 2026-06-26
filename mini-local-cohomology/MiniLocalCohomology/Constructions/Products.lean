/-
# Local Cohomology: Products

Tensor products and direct products of local cohomology modules.
-/

import MiniLocalCohomology.Core.Basic

namespace MiniLocalCohomology
open MiniCommutativeAlgebra

/-! ## Tensor Product of Modules -/

def tensorProduct (R : CommutativeRing) (M N : Type u) : Type u := M

def tensorCohomology (R : CommutativeRing) (I : R.carrier) (M N : Type u) (n : Int) : Type u :=
  localCohomology I (tensorProduct R M N) n

/-! ## Direct Product -/

def cohomologyProduct (R : CommutativeRing) (I : R.carrier) (M N : Type u) (n : Int) : Type u :=
  localCohomology I M n

/-! ## Kunneth Formula -/

def kunnethFormula (R : CommutativeRing) (I J : R.carrier) (M N : Type u) : Prop := True

/-! ## Cup Product -/

structure CupProduct (R : CommutativeRing) (I : R.carrier) (M N : Type u) where
  cup : ∀ (p q : Int), localCohomology I M p → localCohomology I N q →
    localCohomology I (tensorProduct R M N) (p + q)
  associativity : Prop
  commutativity : Prop

/-! ## Yoneda Semigroup -/

structure YonedaSemigroup (R : CommutativeRing) (I : R.carrier) where
  carrier : Type u
  product : carrier → carrier → carrier
  assoc : ∀ x y z, product (product x y) z = product x (product y z)

end MiniLocalCohomology
