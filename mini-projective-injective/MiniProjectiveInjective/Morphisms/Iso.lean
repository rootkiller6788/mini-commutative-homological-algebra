/-
# MiniProjectiveInjective: Isomorphisms

Isomorphism structures for modules and chain complexes.
-/

import MiniProjectiveInjective.Core.Basic
import MiniProjectiveInjective.Morphisms.Hom

namespace MiniProjectiveInjective

/-! ## Module Isomorphism -/

structure ModuleIso (R : CommutativeRing) (M N : Type u) [ModuleHom R M N] [ModuleHom R N M] where
  toFun : M → N
  invFun : N → M
  leftInv : ∀ x, invFun (toFun x) = x
  rightInv : ∀ y, toFun (invFun y) = y

/-! ## Chain Complex Isomorphism -/

structure ChainIso {R : CommutativeRing} (C D : ChainComplex R) where
  toMap : ChainMap C D
  invMap : ChainMap D C
  leftInv : True
  rightInv : True

/-! ## Projective-Injective Duality

Placeholder:
- The dual of a projective module is injective (over certain rings).
- Matlis duality between projective and injective modules.
- Pontryagin duality for locally compact abelian groups.
-/

end MiniProjectiveInjective
