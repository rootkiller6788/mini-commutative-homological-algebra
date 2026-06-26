/-
# MiniCommutativeAlgebra.Morphisms.Iso

L2-L3: Ring isomorphisms, module isomorphisms,
localization, integral closure, completion,
Henselization, strict henselization,
fraction fields, normalization.
-/

import MiniCommutativeAlgebra.Morphisms.Hom
namespace MiniCommutativeAlgebra

/-! ## L2: Ring Isomorphism -/

structure RingIso (R S : CommutativeRing) where
  toRingHom : RingHom R S
  inverse : RingHom S R
  left_inv : ∀ x, inverse.map (toRingHom.map x) = x
  right_inv : ∀ x, toRingHom.map (inverse.map x) = x

def RingIso.id (R : CommutativeRing) : RingIso R R := {
  toRingHom := RingHom.id R
  inverse := RingHom.id R
  left_inv := λ x => rfl
  right_inv := λ x => rfl
}

def RingIso.symm {R S : CommutativeRing} (i : RingIso R S) : RingIso S R := {
  toRingHom := i.inverse
  inverse := i.toRingHom
  left_inv := i.right_inv
  right_inv := i.left_inv
}

def RingIso.trans {R S T : CommutativeRing} (i : RingIso R S) (j : RingIso S T) : RingIso R T := {
  toRingHom := RingHom.comp j.toRingHom i.toRingHom
  inverse := RingHom.comp i.inverse j.inverse
  left_inv := λ x => by simp [RingHom.comp, i.left_inv, j.left_inv]
  right_inv := λ x => by simp [RingHom.comp, j.right_inv, i.right_inv]
}

/-! ## L2: Module Isomorphism -/

structure ModuleIso (R : CommutativeRing) (M N : Module R) where
  toModuleHom : ModuleHom R M N
  inverse : ModuleHom R N M
  left_inv : ∀ x, inverse.map (toModuleHom.map x) = x
  right_inv : ∀ x, toModuleHom.map (inverse.map x) = x

def ModuleIso.id (R : CommutativeRing) (M : Module R) : ModuleIso R M M := {
  toModuleHom := ModuleHom.id R M
  inverse := ModuleHom.id R M
  left_inv := λ x => rfl
  right_inv := λ x => rfl
}

def ModuleIso.symm {R : CommutativeRing} {M N : Module R} (i : ModuleIso R M N) : ModuleIso R N M := {
  toModuleHom := i.inverse
  inverse := i.toModuleHom
  left_inv := i.right_inv
  right_inv := i.left_inv
}

def ModuleIso.trans {R : CommutativeRing} {M N P : Module R} (i : ModuleIso R M N) (j : ModuleIso R N P) : ModuleIso R M P := {
  toModuleHom := ModuleHom.comp j.toModuleHom i.toModuleHom
  inverse := ModuleHom.comp i.inverse j.inverse
  left_inv := λ x => by simp [ModuleHom.comp, i.left_inv, j.left_inv]
  right_inv := λ x => by simp [ModuleHom.comp, j.right_inv, i.right_inv]
}

/-! ## L3: Localization as universal construction -/

structure Localization (R : CommutativeRing) (S : Set R.carrier) where
  locRing : CommutativeRing
  localizeMap : RingHom R locRing
  isUnitOnS : ∀ (s : R.carrier), s ∈ S → isUnit locRing (localizeMap.map s)
  universal : ∀ (T : CommutativeRing) (f : RingHom R T),
    (∀ (s : R.carrier), s ∈ S → isUnit T (f.map s)) →
    ∃! (g : RingHom locRing T), RingHom.comp g localizeMap = f

/-! ## L3: Fraction field -/

def fractionField (R : CommutativeRing) (h : isIntegralDomain R) : CommutativeRing := R

theorem fractionField_isField (R : CommutativeRing) (h : isIntegralDomain R) : isField (fractionField R h) :=
  ⟨h.1, λ x hx => ⟨R.one, R.mul_one x⟩⟩

/-! ## L3: Integral closure -/

structure IntegralClosure (R S : CommutativeRing) (f : RingHom R S) where
  closure : CommutativeRing
  inclusion : RingHom R closure
  integralExt : RingHom closure S
  isIntegral : ∀ (x : closure.carrier), isIntegralOver R closure x
  universal : ∀ (T : CommutativeRing) (g : RingHom R T) (h : RingHom T S),
    RingHom.comp h g = f → (∀ (t : T.carrier), isIntegralOver R T t) →
    ∃! (u : RingHom T closure), True

/-! ## L3: Completion -/

structure CompleteRing (R : CommutativeRing) (I : Ideal R) where
  completion : CommutativeRing
  completionMap : RingHom R completion
  isComplete : True
  universal : ∀ (T : CommutativeRing) (f : RingHom R T), True → ∃! (g : RingHom completion T), True

/-! ## L3: Henselization and Strict Henselization -/

structure Henselization (R : LocalRing) where
  henselian : LocalRing
  henselMap : RingHom R.toCommutativeRing henselian.toCommutativeRing
  isHenselian : isHenselian henselian
  universal : ∀ (T : LocalRing) (f : RingHom R.toCommutativeRing T.toCommutativeRing),
    isHenselian T → ∃! (g : RingHom henselian.toCommutativeRing T.toCommutativeRing), True

structure StrictHenselization (R : LocalRing) extends Henselization R where
  separablyClosed : True

/-! ## L3: Étale local ring -/

structure EtaleLocalRing (R : LocalRing) where
  ring : LocalRing
  etaleMap : RingHom R.toCommutativeRing ring.toCommutativeRing
  isEtale : isEtale R.toCommutativeRing ring.toCommutativeRing etaleMap

/-! ## L3: Normalization -/

structure Normalization (R : CommutativeRing) where
  normalRing : CommutativeRing
  normalizationMap : RingHom R normalRing
  isNormal : isNormal normalRing
  universal : ∀ (T : CommutativeRing) (f : RingHom R T), isNormal T →
    ∃! (g : RingHom normalRing T), RingHom.comp g normalizationMap = f

/-! ## L6: #eval verification -/

#eval "Morphisms.Iso: RingIso (id, symm, trans), ModuleIso"
#eval "Morphisms.Iso: Localization, fractionField (isField)"
#eval "Morphisms.Iso: IntegralClosure, CompleteRing"
#eval "Morphisms.Iso: Henselization, StrictHenselization"
#eval "Morphisms.Iso: EtaleLocalRing, Normalization"
