/-
# MiniProjectiveInjective: Universal Constructions

Universal constructions for projective and injective objects.
-/

import MiniProjectiveInjective.Core.Basic

namespace MiniProjectiveInjective

/-! ## Universal Property of Projective Modules

Placeholder for universal properties:
- P is projective iff Hom(P, -) preserves exactness.
- The universal property: a module P is projective iff for every
  epimorphism α : M → N and homomorphism β : P → N, there exists
  γ : P → M such that α ∘ γ = β.
-/

/-! ## Universal Property of Injective Modules

Placeholder for universal properties:
- I is injective iff Hom(-, I) preserves exactness.
- The universal property: a module I is injective iff for every
  monomorphism α : M → N and homomorphism β : M → I, there exists
  γ : N → I such that γ ∘ α = β.
-/

/-! ## Universal Property of Flat Modules

Placeholder for universal properties:
- M is flat iff - ⊗ M preserves exactness.
- Colimit of flat modules is flat (Lazard's theorem).
-/

/-! ## Universal Property of Resolutions

Placeholder for universal properties of resolutions:
- Projective resolution as initial object in the homotopy category.
- Injective resolution as terminal object in the homotopy category.
-/

end MiniProjectiveInjective
