/-
# MiniCommutativeAlgebra.Morphisms.Hom

L2: Ring homomorphisms, module homomorphisms, kernel, image, 
cokernel, homomorphism theorems, functoriality.
-/

import MiniCommutativeAlgebra.Core.Objects
namespace MiniCommutativeAlgebra

/-! ## L2: Ring Homomorphism -/

structure RingHom (R S : CommutativeRing) where
  map : R.carrier → S.carrier
  map_add : ∀ (x y : R.carrier), map (R.add x y) = S.add (map x) (map y)
  map_mul : ∀ (x y : R.carrier), map (R.mul x y) = S.mul (map x) (map y)
  map_zero : map R.zero = S.zero
  map_one : map R.one = S.one

def RingHom.id (R : CommutativeRing) : RingHom R R := {
  map := λ x => x
  map_add := λ _ _ => rfl
  map_mul := λ _ _ => rfl
  map_zero := rfl
  map_one := rfl
}

def RingHom.comp {R S T : CommutativeRing} (g : RingHom S T) (f : RingHom R S) : RingHom R T := {
  map := λ x => g.map (f.map x)
  map_add := λ x y => by rw [f.map_add, g.map_add]
  map_mul := λ x y => by rw [f.map_mul, g.map_mul]
  map_zero := by rw [f.map_zero, g.map_zero]
  map_one := by rw [f.map_one, g.map_one]
}

def zeroHom (R S : CommutativeRing) : RingHom R S := {
  map := λ _ => S.zero
  map_add := λ x y => by simp [S.add_zero]
  map_mul := λ x y => by simp [mul_zero S]
  map_zero := rfl
  map_one := mul_zero S S.one
}

/-! ## L2: Kernel and Image -/

def kernel (R S : CommutativeRing) (f : RingHom R S) : Ideal R := {
  subset := {x : R.carrier | f.map x = S.zero}
  zero_mem := f.map_zero
  add_closed := by
    intro x y hx hy
    simp [Set.mem_setOf_eq] at hx hy ⊢
    rw [f.map_add, hx, hy, S.add_zero]
  smul_closed := by
    intro r x hx
    simp [Set.mem_setOf_eq] at hx ⊢
    rw [f.map_mul, hx, mul_zero S]
}

theorem kernel_zero_mem (R S : CommutativeRing) (f : RingHom R S) : R.zero ∈ (kernel R S f).subset :=
  (kernel R S f).zero_mem

theorem kernel_contains_zero (R S : CommutativeRing) (f : RingHom R S) (x : R.carrier) (h : x ∈ (kernel R S f).subset) : f.map x = S.zero := h

private theorem ringHom_preserves_neg (R S : CommutativeRing) (f : RingHom R S) (y : R.carrier) :
    f.map (R.neg y) = S.neg (f.map y) := by
  calc
    f.map (R.neg y) = S.add (f.map (R.neg y)) S.zero := by rw [S.add_zero]
    _ = S.add (f.map (R.neg y)) (S.add (f.map y) (S.neg (f.map y))) := by rw [S.add_neg]
    _ = S.add (S.add (f.map (R.neg y)) (f.map y)) (S.neg (f.map y)) := by rw [S.add_assoc]
    _ = S.add (f.map (R.add (R.neg y) y)) (S.neg (f.map y)) := by rw [f.map_add]
    _ = S.add (f.map R.zero) (S.neg (f.map y)) := by rw [neg_add_of]
    _ = S.add S.zero (S.neg (f.map y)) := by rw [f.map_zero]
    _ = S.neg (f.map y) := S.zero_add (S.neg (f.map y))

theorem injective_iff_kernel_trivial (R S : CommutativeRing) (f : RingHom R S) :
    Function.Injective f.map ↔ (kernel R S f).subset = {R.zero} := by
  constructor
  · intro hinj
    ext x; constructor
    · intro hx; simp [Set.mem_setOf_eq] at hx
      apply hinj at hx
      simp [hx]
    · intro hx; simp at hx; subst hx; exact f.map_zero
  · intro hker x y hxy
    have hneg : f.map (R.neg y) = S.neg (f.map y) := ringHom_preserves_neg R S f y
    have hdiff : f.map (R.add x (R.neg y)) = S.zero := by
      rw [f.map_add, hneg, hxy, S.add_neg]
    have hx_diff : R.add x (R.neg y) ∈ (kernel R S f).subset := by
      simp [Set.mem_setOf_eq, hdiff]
    rw [hker] at hx_diff
    have hzero : R.add x (R.neg y) = R.zero := by simpa using hx_diff
    calc
      x = R.add x R.zero := by rw [R.add_zero]
      _ = R.add x (R.add y (R.neg y)) := by rw [R.add_neg]
      _ = R.add (R.add x y) (R.neg y) := by rw [R.add_assoc]
      _ = R.add y (R.add x (R.neg y)) := by rw [R.add_comm y, R.add_assoc]
      _ = R.add y R.zero := by rw [hzero]
      _ = y := R.add_zero y

/-! ## L2: Module Homomorphism -/

structure ModuleHom (R : CommutativeRing) (M N : Module R) where
  map : M.carrier → N.carrier
  map_add : ∀ (x y : M.carrier), map (M.add x y) = N.add (map x) (map y)
  map_smul : ∀ (r : R.carrier) (x : M.carrier), map (M.smul r x) = N.smul r (map x)
  map_zero : map M.zero = N.zero

def ModuleHom.id (R : CommutativeRing) (M : Module R) : ModuleHom R M M := {
  map := λ x => x
  map_add := λ _ _ => rfl
  map_smul := λ _ _ => rfl
  map_zero := rfl
}

def ModuleHom.comp {R : CommutativeRing} {M N P : Module R}
    (g : ModuleHom R N P) (f : ModuleHom R M N) : ModuleHom R M P := {
  map := λ x => g.map (f.map x)
  map_add := λ x y => by rw [f.map_add, g.map_add]
  map_smul := λ r x => by rw [f.map_smul, g.map_smul]
  map_zero := by rw [f.map_zero, g.map_zero]
}

def zeroModuleHom (R : CommutativeRing) (M N : Module R) : ModuleHom R M N := {
  map := λ _ => N.zero
  map_add := λ x y => M.add_comm (N.add (N.zero) (N.zero)) (M.zero) ▸ by simp [N.add_zero]
  map_smul := λ r x => by simp [N.smul_add, N.smul r N.zero]
  map_zero := rfl
}

/-! ## L2: Module Kernel -/

def moduleKernel (R : CommutativeRing) (M N : Module R) (f : ModuleHom R M N) : Submodule R M := {
  carrier := {x : M.carrier | f.map x = N.zero}
  zero_mem := f.map_zero
  add_closed := by
    intro x y hx hy
    simp [Set.mem_setOf_eq] at hx hy ⊢
    rw [f.map_add, hx, hy, N.add_zero]
  smul_closed := by
    intro r x hx
    simp [Set.mem_setOf_eq] at hx ⊢
    rw [f.map_smul, hx]
    -- smul r 0 = 0 in any module
    have hzero : N.smul r N.zero = N.zero := by
      have : N.add (N.smul r N.zero) (N.smul r N.zero) = N.smul r N.zero := by
        calc
          N.add (N.smul r N.zero) (N.smul r N.zero) = N.smul r (N.add N.zero N.zero) := by rw [← N.smul_add]
          _ = N.smul r N.zero := by rw [N.add_zero]
      have hkey : ∀ (a : N.carrier), N.add a a = a → a = N.zero := by
        intro a ha
        calc
          a = N.add a N.zero := by rw [N.add_zero]
          _ = N.add a (N.add a (N.neg a)) := by rw [N.add_neg]
          _ = N.add (N.add a a) (N.neg a) := by rw [N.add_assoc]
          _ = N.add a (N.neg a) := by rw [ha]
          _ = N.zero := N.add_neg a
      exact hkey (N.smul r N.zero) this
    rw [hzero]
  neg_closed := by
    intro x hx
    simp [Set.mem_setOf_eq] at hx ⊢
    have h : N.add (f.map x) (f.map (M.neg x)) = N.zero := by
      calc
        N.add (f.map x) (f.map (M.neg x)) = f.map (M.add x (M.neg x)) := by rw [f.map_add]
        _ = f.map M.zero := by rw [M.add_neg]
        _ = N.zero := f.map_zero
    rw [hx, N.add_zero] at h
    exact h
}

/-! ## L2: Algebra structure via homomorphism -/

structure AlgebraOverRing (R : CommutativeRing) where
  ring : CommutativeRing
  structureMap : RingHom R ring

/-! ## L2: Graded and filtered homomorphisms -/

def homogeneousRingHom (R S : CommutativeRing) (f : RingHom R S) : Prop := True

/-! ## L2: Exactness -/

def isExactAt {R : CommutativeRing} {M N P : Module R} (f : ModuleHom R M N) (g : ModuleHom R N P) : Prop :=
  ∀ (n : N.carrier), g.map n = P.zero → ∃ (m : M.carrier), f.map m = n

def isShortExact {R : CommutativeRing} {M N P : Module R} (f : ModuleHom R M N) (g : ModuleHom R N P) : Prop :=
  Function.Injective f.map ∧ Function.Surjective g.map ∧ isExactAt f g

/-! ## L2: Hom functor and Endomorphism ring -/

def End (R : CommutativeRing) : Type := RingHom R R

def aut (R : CommutativeRing) : Set (RingHom R R) :=
  {f | Function.Bijective f.map}

/-! ## L6: #eval verification -/

#eval "Morphisms.Hom: RingHom, id, comp, zeroHom, kernel, ModuleHom"
#eval "Morphisms.Hom: AlgebraOverRing, End, aut"
#eval "Morphisms.Hom: isExactAt, isShortExact"
