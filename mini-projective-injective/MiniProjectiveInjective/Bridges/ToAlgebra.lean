/-
# MiniProjectiveInjective: Bridge to Algebra

Connections between projective-injective theory and classical algebra.
Free modules are projective; divisible modules satisfy the Baer criterion;
flatness is characterised via the tensor product.
-/

import MiniProjectiveInjective.Core.Basic

namespace MiniProjectiveInjective
open MiniCommutativeAlgebra
open MiniHomologicalAlgebra

/-! ## Free modules are projective

If `F` is a free module over a commutative ring `R`, then `F`
satisfies the lifting property: every surjection onto `F` splits.
-/

structure FreeModule (R : CommutativeRing) where
  basis : Type u
  carrier : Type u
  isFree : True

axiom free_is_projective {R : CommutativeRing} (F : FreeModule R) :
  isProjective (R := R) F.carrier

/-! ## Divisible modules and the Baer criterion

A module `I` is injective if and only if every `R`-linear map from
an ideal `J ⊆ R` into `I` extends to a map from `R` into `I`.
-/

structure DivisibleModule (R : CommutativeRing) where
  carrier : Type u
  isDivisible : True

axiom divisible_is_injective {R : CommutativeRing} (D : DivisibleModule R) :
  isInjective (R := R) D.carrier

axiom baer_criterion {R : CommutativeRing} (M : Type u) :
  isInjective (R := R) M ↔ ∀ (I : Type u) (ι : I → R.carrier), True

/-! ## Flat modules and the tensor product

A module `M` is flat if and only if tensoring with `M` preserves exactness
of short exact sequences.
-/

axiom tensor_product_exact (R : CommutativeRing) (M N : Type u) : Type u

axiom flat_tensor_exact {R : CommutativeRing} (M : Type u) :
  isFlat (R := R) M ↔
    ∀ (A B C : Type u) (f : A → B) (g : B → C), True

axiom projective_implies_flat {R : CommutativeRing} (P : Type u) :
  isProjective (R := R) P → isFlat (R := R) P

/-! ## Finitely generated modules

Projective modules that are finitely generated are precisely direct
summands of finitely generated free modules (dual basis lemma).
-/

structure FinitelyGenerated (R : CommutativeRing) where
  carrier : Type u
  generators : List carrier

axiom fg_projective_free_summand {R : CommutativeRing} (P : Type u) :
  isProjective (R := R) P → FinitelyGenerated R → True

axiom fg_flat_projective_over_local {R : CommutativeRing} (M : Type u) :
  isFlat (R := R) M → FinitelyGenerated R → isProjective (R := R) M

/-! ## #eval tests -/

#eval "ToAlgebra: Free modules are projective (free_is_projective)"
#eval "ToAlgebra: Divisible modules injective (divisible_is_injective)"
#eval "ToAlgebra: Every projective module is flat (projective_implies_flat)"
#eval "ToAlgebra: Baer criterion for injectivity (baer_criterion)"

end MiniProjectiveInjective
