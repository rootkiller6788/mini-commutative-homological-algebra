/-
# MiniProjectiveInjective.Core.Laws

Axioms and laws governing projective, injective, and flat modules.
-/

import MiniProjectiveInjective.Core.Basic
import MiniProjectiveInjective.Core.Objects

namespace MiniProjectiveInjective

/-! ## Projective Module Laws

Placeholder for projective module axioms:
- Lifting property: for every epimorphism f : B → C and g : P → C,
  there exists h : P → B such that f ∘ h = g.
- Projective modules are direct summands of free modules.
- Every free module is projective.
-/

/-! ## Injective Module Laws

Placeholder for injective module axioms:
- Extension property: for every monomorphism f : A → B and g : A → I,
  there exists h : B → I such that h ∘ f = g.
- Baer's criterion: a module is injective iff every homomorphism from
  an ideal extends to the whole ring.
- Every module embeds in an injective module.
-/

/-! ## Flat Module Laws

Placeholder for flat module axioms:
- M is flat iff the tensor product functor - ⊗ M is exact.
- Every projective module is flat.
- Over a principal ideal domain, flat iff torsion-free.
-/

/-! ## Dimension Laws

Placeholder for dimension axioms:
- projectiveDim(M) ≤ n iff there exists a projective resolution of length ≤ n.
- injectiveDim(M) ≤ n iff there exists an injective resolution of length ≤ n.
- globalDim(R) = sup {projectiveDim(M) | M is an R-module}.
-/

end MiniProjectiveInjective
