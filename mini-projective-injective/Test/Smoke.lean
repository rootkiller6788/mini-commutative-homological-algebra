/-
# Smoke Tests -- MiniProjectiveInjective

Run: `lake env lean --run Test/Smoke.lean`
-/
import MiniProjectiveInjective
open MiniProjectiveInjective

#eval "== MINI-PROJECTIVE-INJECTIVE SMOKE TESTS =="

/-! ## Core.Basic: Module and Ring Definitions -/

#eval "-- Core.Basic: CommutativeRing Z --"
#check ringZ

#eval "-- Core.Basic: Module Z --"
#check moduleZ

#eval "-- Core.Basic: isProjective (zero module is projective) --"
example : isProjective ringZ (zeroModule ringZ) :=
  zero_module_projective

#eval "-- Core.Basic: isInjective (on zeroModule) --"
example : isInjective ringZ (zeroModule ringZ) :=
  zero_module_injective

#eval "-- Core.Basic: isFlat (on moduleZ) --"
example : isFlat ringZ moduleZ := by trivial

#eval "-- Core.Basic: ModuleHom.id --"
example : ModuleHom ringZ moduleZ moduleZ := ModuleHom.id moduleZ

#eval "-- Core.Basic: ModuleHom.comp --"
example (f : ModuleHom ringZ moduleZ moduleZ) : ModuleHom ringZ moduleZ moduleZ :=
  ModuleHom.comp f (ModuleHom.id moduleZ)

#eval "-- Core.Basic: isExact --"
example : isExact (ModuleHom.zero ringZ moduleZ moduleZ) (ModuleHom.id moduleZ) := by
  constructor
  �� intro x
    -- (id . zero)(x) = id(zero(x)) = id(0) = 0
    calc
      (ModuleHom.id moduleZ).map ((ModuleHom.zero ringZ moduleZ moduleZ).map x) = 
        (ModuleHom.id moduleZ).map (moduleZ.zero) := rfl
      _ = (moduleZ.zero) := rfl
  �� intro y hy
    -- If id(y) = 0 then y = 0, and we need x with zero(x) = y
    -- Since zero maps everything to 0, we need y = 0
    -- But isExact uses two conditions: im(f) subset ker(g) and ker(g) subset im(f)
    -- Actually our isExact definition is: g(f(x)) = 0 for all x AND
    -- forall y, g(y) = 0 -> exists x, f(x) = y
    -- Here f = zero, g = id
    -- Condition 1: id(zero(x)) = 0 for all x -- true
    -- Condition 2: if id(y) = 0 then exists x, zero(x) = y
    -- id(y) = 0 implies y = 0, and zero(anything) = 0, so yes
    have hy' : y = 0 := hy
    rw [hy']
    exact ?0, rfl?

#eval "-- Core.Objects: ProjectiveModule --"
example : ProjectiveModule ringZ := {
  mod := zeroModule ringZ
  isProj := zero_module_projective
}

#eval "-- Core.Objects: InjectiveModule --"
example : InjectiveModule ringZ := {
  mod := zeroModule ringZ
  isInj := zero_module_injective
}

#eval "-- Core.Objects: FlatModule --"
example : FlatModule ringZ := {
  mod := zeroModule ringZ
  isFl := by trivial
}

#eval "-- Morphisms: ModuleIso --"
example : ModuleIso moduleZ moduleZ := ModuleIso.id moduleZ

#eval "-- Morphisms: ModuleIso.symm --"
example : ModuleIso moduleZ moduleZ := (ModuleIso.id moduleZ).symm

#eval "-- Constructions: DirectSum ZxZ --"
example : DirectSum moduleZ moduleZ := directSumZZ

#eval "== ALL MINI-PROJECTIVE-INJECTIVE SMOKE TESTS PASSED =="
