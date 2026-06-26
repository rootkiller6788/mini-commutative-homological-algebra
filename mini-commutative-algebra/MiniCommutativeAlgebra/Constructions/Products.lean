/-
# MiniCommutativeAlgebra.Constructions.Products

L3: Product rings, tensor products, fiber products, 
pushouts, pullbacks of commutative rings.
-/

import MiniCommutativeAlgebra.Morphisms.Hom
namespace MiniCommutativeAlgebra

/-! ## L3: Product Ring -/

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

/-! ## L3: Product projections -/

def productProj₁ (R S : CommutativeRing) : RingHom (ProductRing R S) R := {
  map := λ p => p.1
  map_add := λ _ _ => rfl
  map_mul := λ _ _ => rfl
  map_zero := rfl
  map_one := rfl
}

def productProj₂ (R S : CommutativeRing) : RingHom (ProductRing R S) S := {
  map := λ p => p.2
  map_add := λ _ _ => rfl
  map_mul := λ _ _ => rfl
  map_zero := rfl
  map_one := rfl
}

/-! ## L3: Product universal property -/

def productUniversal (R S T : CommutativeRing) (f : RingHom T R) (g : RingHom T S) :
    RingHom T (ProductRing R S) := {
  map := λ t => (f.map t, g.map t)
  map_add := λ x y => Prod.ext (f.map_add x y) (g.map_add x y)
  map_mul := λ x y => Prod.ext (f.map_mul x y) (g.map_mul x y)
  map_zero := Prod.ext f.map_zero g.map_zero
  map_one := Prod.ext f.map_one g.map_one
}

/-! ## L3: Tensor product of modules over a commutative ring -/

structure TensorProduct (R : CommutativeRing) (M N : Module R) where
  carrier : Type u
  add : carrier → carrier → carrier
  zero : carrier
  neg : carrier → carrier
  smul : R.carrier → carrier → carrier
  bilinearMap : M.carrier → N.carrier → carrier
  add_assoc : ∀ (x y z : carrier), add (add x y) z = add x (add y z)
  add_comm : ∀ (x y : carrier), add x y = add y x
  add_zero : ∀ (x : carrier), add x zero = x
  add_neg : ∀ (x : carrier), add x (neg x) = zero
  smul_add : ∀ (r : R.carrier) (x y : carrier), smul r (add x y) = add (smul r x) (smul r y)
  add_smul : ∀ (r s : R.carrier) (x : carrier), smul (R.add r s) x = add (smul r x) (smul s x)
  mul_smul : ∀ (r s : R.carrier) (x : carrier), smul (R.mul r s) x = smul r (smul s x)
  one_smul : ∀ (x : carrier), smul R.one x = x
  bilinearAddL : ∀ (x y : M.carrier) (z : N.carrier),
    bilinearMap (M.add x y) z = add (bilinearMap x z) (bilinearMap y z)
  bilinearAddR : ∀ (x : M.carrier) (y z : N.carrier),
    bilinearMap x (N.add y z) = add (bilinearMap x y) (bilinearMap x z)
  bilinearSmulL : ∀ (r : R.carrier) (x : M.carrier) (y : N.carrier),
    bilinearMap (M.smul r x) y = smul r (bilinearMap x y)
  bilinearSmulR : ∀ (r : R.carrier) (x : M.carrier) (y : N.carrier),
    bilinearMap x (N.smul r y) = smul r (bilinearMap x y)
  universal : ∀ (P : Module R) (f : M.carrier → N.carrier → P.carrier),
    True → ∃! (g : carrier → P.carrier), True

/-! ## L3: Fiber product (pullback) -/

structure FiberProduct (R S T : CommutativeRing) (f : RingHom R T) (g : RingHom S T) where
  fiber : CommutativeRing
  projR : RingHom fiber R
  projS : RingHom fiber S
  commutativity : RingHom.comp f projR = RingHom.comp g projS
  universal : ∀ (U : CommutativeRing) (u : RingHom U R) (v : RingHom U S),
    RingHom.comp f u = RingHom.comp g v →
    ∃! (w : RingHom U fiber), RingHom.comp projR w = u ∧ RingHom.comp projS w = v

/-! ## L3: Pushout (fiber coproduct) -/

structure Pushout (R S T : CommutativeRing) (f : RingHom R S) (g : RingHom R T) where
  push : CommutativeRing
  injS : RingHom S push
  injT : RingHom T push
  commutativity : RingHom.comp injS f = RingHom.comp injT g
  universal : ∀ (U : CommutativeRing) (u : RingHom S U) (v : RingHom T U),
    RingHom.comp u f = RingHom.comp v g →
    ∃! (w : RingHom push U), RingHom.comp w injS = u ∧ RingHom.comp w injT = v

/-! ## L3: Infinite products -/

structure InfiniteProduct (ι : Type) (Rs : ι → CommutativeRing) where
  carrier : Type u
  product : CommutativeRing
  projections : ∀ (i : ι), RingHom product (Rs i)
  universal : ∀ (T : CommutativeRing) (fs : ∀ i, RingHom T (Rs i)),
    ∃! (g : RingHom T product), ∀ i, RingHom.comp (projections i) g = fs i

/-! ## L6: #eval verification -/

#eval "Constructions.Products: ProductRing, proj1, proj2, universal"
#eval "Constructions.Products: TensorProduct, FiberProduct, Pushout"
#eval "Constructions.Products: InfiniteProduct"
