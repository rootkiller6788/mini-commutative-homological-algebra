/-
# MiniProjectiveInjective.Core.Objects

Object instances: ProjectiveModule, InjectiveModule, FlatModule,
FreeModule, Resolution objects.
-/

import MiniProjectiveInjective.Core.Basic

namespace MiniProjectiveInjective

/-! ## Projective Module Instance -/

structure ProjectiveModule (R : CommutativeRing) where
  carrier : Type u
  isProj : isProjective carrier

/-! ## Injective Module Instance -/

structure InjectiveModule (R : CommutativeRing) where
  carrier : Type u
  isInj : isInjective carrier

/-! ## Flat Module Instance -/

structure FlatModule (R : CommutativeRing) where
  carrier : Type u
  isFl : isFlat carrier

/-! ## Free Module -/

structure FreeModule (R : CommutativeRing) where
  carrier : Type u
  basis : Type u
  isFree : True

/-! ## Resolution Data -/

structure ProjectiveResolutionData (R : CommutativeRing) (M : Type u) where
  resolution : ProjectiveResolution M
  exactAt : ∀ (n : ℤ), True

structure InjectiveResolutionData (R : CommutativeRing) (M : Type u) where
  resolution : InjectiveResolution M
  exactAt : ∀ (n : ℤ), True

/-! ## Theory Registration -/

def registerProjectiveInjective : IO Unit := do
  IO.println "MiniProjectiveInjective registered as module"

end MiniProjectiveInjective
