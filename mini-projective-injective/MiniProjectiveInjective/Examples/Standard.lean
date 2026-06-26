/-
# MiniProjectiveInjective: Standard Examples

Standard examples of projective, injective, and flat modules.
-/

import MiniProjectiveInjective.Core.Basic

namespace MiniProjectiveInjective

/-! ## Free Modules Are Projective

Placeholder for the standard theorem that every free module is projective.
Over a field, every module is free, hence projective and injective.
-/

/-! ## Vector Spaces Over a Field

def vectorSpaceProjective (k : CommutativeRing) (V : Type u) : Prop :=
  isProjective V

def vectorSpaceInjective (k : CommutativeRing) (V : Type u) : Prop :=
  isInjective V

/-! ## Z-Modules

Over Z (the integers):
- Z is projective (free, rank 1).
- Q is flat but not projective (not free).
- Q/Z is injective (divisible group).
- Z/nZ is not flat (has torsion).
-/

example (Z : CommutativeRing) : isProjective Z := by
  trivial

/-! ## Polynomial Rings

Placeholder:
- Over k[x], the ideal (x) is projective (principal ideal domain).
- Over k[x,y], the ideal (x,y) is not projective but has projective dimension 1.
-/

end MiniProjectiveInjective
