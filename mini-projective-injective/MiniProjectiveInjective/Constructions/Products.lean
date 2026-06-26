/-
# MiniProjectiveInjective: Products

Direct sum and direct product constructions for projective/injective modules.
-/

import MiniProjectiveInjective.Core.Basic

namespace MiniProjectiveInjective

/-! ## Direct Sum -/

structure DirectSum (R : CommutativeRing) (M N : Type u) where
  carrier : Type u
  inl : M → carrier
  inr : N → carrier
  universal : True

/-! ## Direct Product -/

structure DirectProduct (R : CommutativeRing) (M N : Type u) where
  carrier : Type u
  fst : carrier → M
  snd : carrier → N
  universal : True

/-! ## Preservation Under Direct Sum

Placeholder for theorems:
- Direct sum of projective modules is projective.
- Direct product of injective modules is injective.
-/

end MiniProjectiveInjective
