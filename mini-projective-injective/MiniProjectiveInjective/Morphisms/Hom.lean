/-
# MiniProjectiveInjective: Module Homomorphisms

Structures and operations for module homomorphisms in the context
of projective, injective, and flat modules.
-/

import MiniProjectiveInjective.Core.Basic

namespace MiniProjectiveInjective

/-! ## ModuleHomomorphism -/

structure ModuleHom (R : CommutativeRing) (M N : Type u) where
  map : M → N
  isLinear : True

/-! ## Identity and Composition -/

def ModuleHom.id (R : CommutativeRing) (M : Type u) : ModuleHom R M M where
  map := id
  isLinear := trivial

def ModuleHom.comp {R : CommutativeRing} {M N P : Type u}
  (g : ModuleHom R N P) (f : ModuleHom R M N) : ModuleHom R M P where
  map := g.map ∘ f.map
  isLinear := trivial

/-! ## Chain Map -/

structure ChainMap {R : CommutativeRing} (C D : ChainComplex R) where
  maps : ∀ (n : ℤ), ModuleHom R (C.modules n) (D.modules n)
  commutes : True

/-! ## Cochain Map -/

structure CochainMap {R : CommutativeRing} (C D : CochainComplex R) where
  maps : ∀ (n : ℤ), ModuleHom R (C.modules n) (D.modules n)
  commutes : True

end MiniProjectiveInjective
