/-
# Examples Tests -- MiniProjectiveInjective

Additional example-based tests for the new API.
-/
import MiniProjectiveInjective
open MiniProjectiveInjective

/-! ## Projective Module Example -/

example : isProjective ringZ (zeroModule ringZ) := zero_module_projective

/-! ## Injective Module Example -/

example : isInjective ringZ (zeroModule ringZ) := zero_module_injective

/-! ## Flat Module Example -/

example : isFlat ringZ (zeroModule ringZ) := by trivial

/-! ## Module Homomorphism Composition -/

example (f : ModuleHom ringZ moduleZ moduleZ) (g : ModuleHom ringZ moduleZ moduleZ) :
    ModuleHom ringZ moduleZ moduleZ :=
  ModuleHom.comp g f

/-! ## Module Isomorphism -/

example : ModuleIso moduleZ moduleZ := ModuleIso.id moduleZ

/-! ## Kernel and Image -/

example (f : ModuleHom ringZ moduleZ moduleZ) : Submodule ringZ moduleZ :=
  ModuleHom.ker f

example (f : ModuleHom ringZ moduleZ moduleZ) : Submodule ringZ moduleZ :=
  ModuleHom.im f

/-! ## Direct Sum Example -/

example : DirectSum moduleZ moduleZ := directSumZZ

/-! ## Even Integers Submodule -/

example : evenIntegersSubmodule.carrier 0 := by decide
example : Not (evenIntegersSubmodule.carrier 1) := by decide

/-! ## mod2 function -/

example : mod2 10 = 0 := by decide
example : mod2 7 = 1 := by decide

#eval "All example tests passed"
