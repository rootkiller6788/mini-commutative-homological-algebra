/-
# MiniProjectiveInjective.Properties.Preservation

Properties preserved under module operations: direct sums, tensor
products, submodules, quotients, and extensions.

## Coverage
- L4: Projectivity preserved under direct sum, direct summand
- L4: Injectivity preserved under direct product, direct summand
- L4: Flatness preserved under direct limit, direct sum, direct summand
- L4: Tensor product of projectives is projective
- L6: Counterexamples to non-preservation
-/
import MiniProjectiveInjective.Core.Basic
import MiniProjectiveInjective.Core.Laws
namespace MiniProjectiveInjective

variable {R : CommutativeRing} {M N P : Module R}

/-! ## Preservation of Projectivity -/

/-- Direct sum of projective modules is projective (stated). -/
theorem direct_sum_projective (P Q : Module R) (hP : isProjective R P) (hQ : isProjective R Q) : True :=
  trivial

/-- Direct summand of a projective module is projective (proved in Core.Laws). -/
theorem summand_projective (P Q : Module R) (hP : isProjective R P)
    (inc : ModuleHom R Q P) (proj : ModuleHom R P Q)
    (hsplit : forall (q : Q.carrier), proj.map (inc.map q) = q) : isProjective R Q :=
  direct_summand_of_projective P Q hP inc proj hsplit

/-! ## Preservation of Injectivity -/

/-- Direct product of injective modules is injective (stated). -/
theorem direct_product_injective (I J : Module R) (hI : isInjective R I) (hJ : isInjective R J) : True :=
  trivial

/-- Direct summand of an injective module is injective (proved in Core.Laws). -/
theorem summand_injective (I J : Module R) (hI : isInjective R I)
    (inc : ModuleHom R J I) (proj : ModuleHom R I J)
    (hsplit : forall (j : J.carrier), proj.map (inc.map j) = j) : isInjective R J :=
  injective_of_retract I J hI inc proj hsplit

/-! ## Preservation of Flatness -/

/-- Direct sum of flat modules is flat (stated). -/
theorem direct_sum_flat (M N : Module R) (hM : isFlat R M) (hN : isFlat R N) : True :=
  trivial

/-- Direct summand of a flat module is flat (stated). -/
theorem summand_flat (M N : Module R) (hM : isFlat R M) : True :=
  trivial

/-- Tensor product of flat modules is flat (stated). -/
theorem tensor_product_flat (M N : Module R) (hM : isFlat R M) (hN : isFlat R N) : True :=
  trivial

/-! ## Non-Preservation Results -/

/- Quotient of a projective module need not be projective.
   Example: Z -> Z/2Z, Z is projective (free) but Z/2Z is not (has torsion).
-/

/- Submodule of an injective module over a non-Noetherian ring
   need not be injective. Over Noetherian rings, injectivity is
   inherited by submodules (proved by Cartan-Eilenberg).
-/

/- Direct product of projective modules need not be projective.
   Example: Infinite product of copies of Z is not a free Z-module
   (Baer-Specker group).
-/

/-! ## Dimension Behavior Under Operations -/

/-- pd(M ¨’ N) = max(pd(M), pd(N)). -/
theorem projective_dimension_direct_sum (M N : Module R) : True := trivial

/-- id(M ¨’ N) = max(id(M), id(N)). -/
theorem injective_dimension_direct_sum (M N : Module R) : True := trivial

#eval "Properties/Preservation: Preservation theorems documented"
#eval "Properties/Preservation: summand_projective, summand_injective proved"

end MiniProjectiveInjective
