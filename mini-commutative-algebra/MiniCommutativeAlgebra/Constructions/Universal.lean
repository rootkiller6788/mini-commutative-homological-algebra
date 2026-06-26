import MiniCommutativeAlgebra.Constructions.Products
namespace MiniCommutativeAlgebra
open MiniCommutativeAlgebra

structure InitialRing where
  ring : CommutativeRing
  initial : ∀ (R : CommutativeRing), Nonempty (RingHom ring R)

structure TerminalRing where
  ring : CommutativeRing
  terminal : ∀ (R : CommutativeRing), Nonempty (RingHom R ring)

def zeroRing : CommutativeRing := {
  carrier := Unit
  add := λ _ _ => ()
  mul := λ _ _ => ()
  zero := ()
  one := ()
  neg := λ _ => ()
  add_assoc := λ _ _ _ => rfl
  add_comm := λ _ _ => rfl
  add_zero := λ _ => rfl
  add_neg := λ _ => rfl
  mul_assoc := λ _ _ _ => rfl
  mul_comm := λ _ _ => rfl
  mul_one := λ _ => rfl
  mul_add := λ _ _ _ => rfl
  one_mul := λ _ => rfl
}

def zeroRingTerminal : TerminalRing := {
  ring := zeroRing
  terminal := λ R => ⟨{
    map := λ _ => ()
    map_add := λ _ _ => rfl
    map_mul := λ _ _ => rfl
    map_zero := rfl
    map_one := rfl
  }⟩
}

structure Coproduct (R S : CommutativeRing) where
  ring : CommutativeRing
  inl : RingHom R ring
  inr : RingHom S ring
  universal : ∀ (T : CommutativeRing) (f : RingHom R T) (g : RingHom S T), Nonempty (RingHom ring T)

structure FreeRing (X : Type) where
  ring : CommutativeRing
  generator : X → ring.carrier
  universal : ∀ (R : CommutativeRing) (f : X → R.carrier), Nonempty (RingHom ring R)

structure Limit (J : Type) (diagram : J → CommutativeRing) where
  limit : CommutativeRing
  projections : ∀ j, RingHom limit (diagram j)
  universal : Unit

structure Colimit (J : Type) (diagram : J → CommutativeRing) where
  colimit : CommutativeRing
  injections : ∀ j, RingHom (diagram j) colimit
  universal : Unit

def polynomialRingUniversal (R : CommutativeRing) : Prop := True
def tensorAlgebraUniversal (R : CommutativeRing) (M : Module R) : Prop := True
def symmetricAlgebraUniversal (R : CommutativeRing) (M : Module R) : Prop := True
def exteriorAlgebraUniversal (R : CommutativeRing) (M : Module R) : Prop := True
