/-
# Examples Tests -- MiniProjectiveInjective

Additional example-based tests.
-/

import MiniProjectiveInjective

open MiniProjectiveInjective

/-! ## Projective Module Example -/

example (R : CommutativeRing) : isProjective R := by
  trivial

/-! ## Injective Module Example -/

example (R : CommutativeRing) : isInjective (PUnit : Type u) := by
  trivial

/-! ## Flat Module Example -/

example (R : CommutativeRing) : isFlat (PUnit : Type u) := by
  trivial

/-! ## Resolution Construction -/

example (R : CommutativeRing) (M : Type u) : ProjectiveResolution M where
  complex := {
    modules := fun _ => PUnit
    differential := fun _ _ => ()
    d_squared := fun _ _ => rfl
  }
  augmentation := PUnit

example (R : CommutativeRing) (M : Type u) : InjectiveResolution M where
  complex := {
    modules := fun _ => PUnit
    differential := fun _ _ => ()
    d_squared := fun _ _ => rfl
  }
  augmentation := PUnit

/-! ## Dimension Examples -/

#eval projectiveDimension (C := Type u) (M := PUnit)
#eval injectiveDimension (C := Type u) (M := PUnit)

/-! ## Homomorphism Composition -/

example (R : CommutativeRing) (M N P : Type u) : ModuleHom R M P :=
  ModuleHom.comp
    ({ map := fun _ => Classical.choice (by exact inferInstance : Nonempty P), isLinear := trivial } : ModuleHom R N P)
    ({ map := id, isLinear := trivial } : ModuleHom R M N)
