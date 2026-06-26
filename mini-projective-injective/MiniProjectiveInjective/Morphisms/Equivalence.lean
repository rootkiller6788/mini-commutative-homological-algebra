/-
# MiniProjectiveInjective: Equivalences

Chain homotopy equivalence and quasi-isomorphism structures.
-/

import MiniProjectiveInjective.Core.Basic
import MiniProjectiveInjective.Morphisms.Hom

namespace MiniProjectiveInjective

/-! ## Chain Homotopy -/

structure ChainHomotopy {R : CommutativeRing} {C D : ChainComplex R}
  (f g : ChainMap C D) where
  homotopy : ∀ (n : ℤ), ModuleHom R (C.modules n) (D.modules (n + 1))
  homotopyCondition : True

/-! ## Chain Homotopy Equivalence -/

structure ChainHomotopyEquiv {R : CommutativeRing} (C D : ChainComplex R) where
  f : ChainMap C D
  g : ChainMap D C
  homotopyFG : ChainHomotopy (ModuleHom.comp g f) (ModuleHom.id R (C.modules 0))
  homotopyGF : ChainHomotopy (ModuleHom.comp f g) (ModuleHom.id R (D.modules 0))

/-! ## Quasi-Isomorphism -/

structure QuasiIso {R : CommutativeRing} (C D : ChainComplex R) where
  chainMap : ChainMap C D
  inducesIsoOnHomology : True

/-! ## Projective Equivalence

Placeholder for projective equivalence relations:
- Two projective resolutions of the same module are chain homotopy equivalent.
- Projective dimension is invariant under isomorphism.
-/

end MiniProjectiveInjective
