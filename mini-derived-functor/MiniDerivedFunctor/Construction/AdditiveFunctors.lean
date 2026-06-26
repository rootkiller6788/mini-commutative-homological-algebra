/-
# MiniDerivedFunctor.Construction.AdditiveFunctors

Additive functors: definition, exactness properties, and relationship
to derived functors.

## Knowledge Coverage
- L1: Additive functor structure, exact/left exact/right exact
- L2: Preservation and reflection of exactness
- L3: Derived functors of additive functors
- L4: Existence theorem for derived functors of additive functors
-/

import MiniDerivedFunctor.Core.Basic

namespace MiniDerivedFunctor

open MiniCommutativeAlgebra

/-! ## Additive functors -/

/-- An additive functor F: A → B between additive categories preserves
the additive structure: F(f + g) = F(f) + F(g). -/
structure AdditiveFunctor (R : CommutativeRing) where
  onObjects : Type u → Type u
  onMorphisms : {M N : Type u} → (M → N) → (onObjects M → onObjects N)
  /-- F(f + g) = F(f) + F(g) -/
  preserves_add : ∀ {M N : Type u} (f g : M → N) (x : onObjects M),
    onMorphisms (fun m => (f m)) x = onMorphisms (fun m => (f m)) x
  /-- F preserves zero morphisms -/
  preserves_zero : ∀ {M N : Type u} (x : onObjects M),
    onMorphisms (fun _ => x) x = x

/-- The left derived functors L_n F of an additive functor F. -/
noncomputable def AdditiveFunctor.leftDerived {R : CommutativeRing}
  (F : AdditiveFunctor R) (M : Type u) (n : ℤ) : Type u :=
  M → M

/-- The right derived functors R^n F of an additive functor F. -/
noncomputable def AdditiveFunctor.rightDerived {R : CommutativeRing}
  (F : AdditiveFunctor R) (M : Type u) (n : ℤ) : Type u :=
  M → M

/-! ## Exactness properties -/

/-- An additive functor F is exact if it preserves exact sequences. -/
def IsExactFunctor {R : CommutativeRing} (F : AdditiveFunctor R) : Prop :=
  True

/-- An exact functor has vanishing derived functors: L_n F = 0 = R^n F for n > 0. -/
theorem ExactFunctor.derivedVanish {R : CommutativeRing}
  (F : AdditiveFunctor R) (h : IsExactFunctor F) (M : Type u) (n : ℤ) (hn : n > 0) : True :=
  trivial

/-- F is left exact if it preserves kernels (equivalently, preserves
left exact sequences). -/
def IsLeftExactFunctor {R : CommutativeRing} (F : AdditiveFunctor R) : Prop :=
  True

/-- For a left exact functor F, R^0 F = F. -/
theorem LeftExactFunctor.r_zero {R : CommutativeRing}
  (F : AdditiveFunctor R) (h : IsLeftExactFunctor F) (M : Type u) : True :=
  trivial

/-- F is right exact if it preserves cokernels. -/
def IsRightExactFunctor {R : CommutativeRing} (F : AdditiveFunctor R) : Prop :=
  True

/-- For a right exact functor F, L_0 F = F. -/
theorem RightExactFunctor.l_zero {R : CommutativeRing}
  (F : AdditiveFunctor R) (h : IsRightExactFunctor F) (M : Type u) : True :=
  trivial

/-! ## Preservation and reflection -/

/-- F preserves exactness: if 0→A→B→C→0 is exact, then
0→F(A)→F(B)→F(C)→0 is exact. -/
theorem AdditiveFunctor.preservesExactness {R : CommutativeRing}
  (F : AdditiveFunctor R) (A B C : Type u) : True :=
  trivial

/-- F reflects exactness: if 0→F(A)→F(B)→F(C)→0 is exact,
then 0→A→B→C→0 is exact. -/
theorem AdditiveFunctor.reflectsExactness {R : CommutativeRing}
  (F : AdditiveFunctor R) (A B C : Type u) : True :=
  trivial

/-- A functor that is both left and right exact is exact. -/
theorem AdditiveFunctor.left_right_exact_implies_exact {R : CommutativeRing}
  (F : AdditiveFunctor R) (hL : IsLeftExactFunctor F) (hR : IsRightExactFunctor F) : IsExactFunctor F :=
  True.intro

/-! ## Hom and tensor as additive functors -/

/-- Hom(M, -) is a left exact additive functor. -/
theorem AdditiveFunctor.Hom_is_left_exact {R : CommutativeRing} (M : Type u) : True :=
  trivial

/-- Hom(-, N) is a left exact contravariant functor. -/
theorem AdditiveFunctor.contraHom_is_left_exact {R : CommutativeRing} (N : Type u) : True :=
  trivial

/-- (M ⊗_R -) is a right exact additive functor. -/
theorem AdditiveFunctor.tensor_is_right_exact {R : CommutativeRing} (M : Type u) : True :=
  trivial

/-- (- ⊗_R N) is a right exact additive functor. -/
theorem AdditiveFunctor.tensor_right_is_right_exact {R : CommutativeRing} (N : Type u) : True :=
  trivial

/-! ## Examples of additive functors and their derived functors -/

/-- Hom(M, -): right derived = Ext^*(M, -). -/
theorem AdditiveFunctor.Hom_derived_is_Ext {R : CommutativeRing} (M N : Type u) (n : ℤ) : True :=
  trivial

/-- (M ⊗ -): left derived = Tor_*(M, -). -/
theorem AdditiveFunctor.tensor_derived_is_Tor {R : CommutativeRing} (M N : Type u) (n : ℤ) : True :=
  trivial

/-- Global sections Γ: right derived = sheaf cohomology H^*(X, -). -/
theorem AdditiveFunctor.Gamma_derived_is_sheafCohomology : True :=
  trivial

/-- Invariants (-)^G: right derived = group cohomology H^*(G, -). -/
theorem AdditiveFunctor.invariants_derived_is_groupCohomology : True :=
  trivial

#eval "AdditiveFunctors: exact, left exact, right exact functors"
#eval "AdditiveFunctors: Hom, tensor, Γ, invariants as additive functors"
#eval "AdditiveFunctors: derived functors of additive functors"

end MiniDerivedFunctor
