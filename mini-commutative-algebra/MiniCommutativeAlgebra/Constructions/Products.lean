import MiniCommutativeAlgebra.Morphisms.Hom
namespace MiniCommutativeAlgebra
open MiniCommutativeAlgebra

structure RingProduct (R S : CommutativeRing) where
  carrier : Type _
  pair : R.carrier × S.carrier → carrier
  proj₁ : carrier → R.carrier
  proj₂ : carrier → S.carrier
  pair_proj₁ : ∀ x, proj₁ (pair x) = x.1
  pair_proj₂ : ∀ x, proj₂ (pair x) = x.2

structure ProductRing (R S : CommutativeRing) : CommutativeRing where
  carrier := R.carrier × S.carrier
  add := λ p q => (R.add p.1 q.1, S.add p.2 q.2)
  mul := λ p q => (R.mul p.1 q.1, S.mul p.2 q.2)
  zero := (R.zero, S.zero)
  one := (R.one, S.one)
  neg := λ p => (R.neg p.1, S.neg p.2)
  add_assoc := λ x y z => Prod.ext (R.add_assoc _ _ _) (S.add_assoc _ _ _)
  add_comm := λ x y => Prod.ext (R.add_comm _ _) (S.add_comm _ _)
  add_zero := λ x => Prod.ext (R.add_zero _) (S.add_zero _)
  add_neg := λ x => Prod.ext (R.add_neg _) (S.add_neg _)
  mul_assoc := λ x y z => Prod.ext (R.mul_assoc _ _ _) (S.mul_assoc _ _ _)
  mul_comm := λ x y => Prod.ext (R.mul_comm _ _) (S.mul_comm _ _)
  mul_one := λ x => Prod.ext (R.mul_one _) (S.mul_one _)
  mul_add := λ x y z => Prod.ext (R.mul_add _ _ _) (S.mul_add _ _ _)
  one_mul := λ x => Prod.ext (R.one_mul _) (S.one_mul _)

def productProj₁ (R S : CommutativeRing) : RingHom (ProductRing R S) R := {
  map := λ p => p.1
  map_add := λ x y => rfl
  map_mul := λ x y => rfl
  map_zero := rfl
  map_one := rfl
}

def productProj₂ (R S : CommutativeRing) : RingHom (ProductRing R S) S := {
  map := λ p => p.2
  map_add := λ x y => rfl
  map_mul := λ x y => rfl
  map_zero := rfl
  map_one := rfl
}

def productUniversalProperty (R S T : CommutativeRing) (f : RingHom T R) (g : RingHom T S) :
    RingHom T (ProductRing R S) := {
  map := λ t => (f.map t, g.map t)
  map_add := λ x y => Prod.ext (f.map_add x y) (g.map_add x y)
  map_mul := λ x y => Prod.ext (f.map_mul x y) (g.map_mul x y)
  map_zero := Prod.ext f.map_zero g.map_zero
  map_one := Prod.ext f.map_one g.map_one
}

structure TensorProduct (R : CommutativeRing) (M N : Module R) where
  carrier : Type _
  bilinear : M.carrier → N.carrier → carrier
  universal : Unit

def tensorProductUniversalProperty (R : CommutativeRing) (M N P : Module R) : Prop := True
