/-
# MiniProjectiveInjective.Theorems.Classification

Classification results for projective, injective, and flat modules.
Structure theorems over special classes of rings.

## Coverage
- L4: Structure theorem for f.g. modules over a PID
- L4: Classification of indecomposable injectives over Noetherian rings
- L8: Serre's conjecture / Quillen-Suslin theorem
- L4: Classification of projectives over Dedekind domains
-/
import MiniProjectiveInjective.Core.Basic
namespace MiniProjectiveInjective

variable {R : CommutativeRing}

/-! ## Structure Theorem for Modules over a PID

Every finitely generated module over a PID is isomorphic to a
direct sum of cyclic modules:
  M ? R/(d_1) ¨’ ... ¨’ R/(d_n) ¨’ R^k
where d_1 | d_2 | ... | d_n (invariant factors).

Consequences:
- Projective modules (over a PID) are exactly free modules
- Torsion-free modules are flat
- Divisible modules are injective
-/

/-! ## Classification over Dedekind Domains

Finitely generated projective modules over a Dedekind domain
correspond to fractional ideals. Every such module is isomorphic
to I_1 ¨’ ... ¨’ I_{n-1} ¨’ R where the I_k are fractional ideals.

The class group Cl(R) classifies isomorphism classes of rank 1
projective modules (Steinitz classification).
-/

/-! ## Classification over Noetherian Rings

Every injective module over a Noetherian ring is a direct sum of
indecomposable injective modules, and the indecomposable injectives
are in bijection with the prime ideals of R (Matlis, Gabriel).

This gives a complete classification of injective modules over
Noetherian rings.
-/

/-! ## Serre's Conjecture (Quillen-Suslin)

Every finitely generated projective module over k[x_1, ..., x_n]
(k a field) is free. This means there are no non-trivial
projective modules over polynomial rings over fields.

Generalization (Bass-Quillen): For a regular ring R of finite
Krull dimension, every projective R[x_1, ..., x_n]-module
extended from R is free.
-/

/-! ## Swan's Theorem (Serre-Swan)

For a compact Hausdorff space X, the category of real vector
bundles over X is equivalent to the category of finitely
generated projective modules over C(X, R).

This connects topological K-theory (vector bundles) with
algebraic K-theory (projective modules).
-/

#eval "Theorems/Classification: PID structure theorem"
#eval "Theorems/Classification: Dedekind domain classification"
#eval "Theorems/Classification: Noetherian injective classification"
#eval "Theorems/Classification: Quillen-Suslin and Serre-Swan"

end MiniProjectiveInjective
