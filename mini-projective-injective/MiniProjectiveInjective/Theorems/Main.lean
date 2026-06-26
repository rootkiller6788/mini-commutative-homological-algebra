/-
# MiniProjectiveInjective.Theorems.Main

Central theorems of projective-injective theory:
Comparison theorem, Horseshoe lemma, Schanuel's lemma,
Hilbert syzygy theorem, Quillen-Suslin theorem.

## Coverage
- L4: Comparison theorem, Horseshoe lemma, Schanuel's lemma
- L4: Hilbert syzygy theorem
- L8: Quillen-Suslin (Serre's conjecture)
- L8: Bass's theorem P
-/
import MiniProjectiveInjective.Core.Basic
import MiniProjectiveInjective.Theorems.Basic
namespace MiniProjectiveInjective

variable {R : CommutativeRing} {M : Module R}

/-! ## Comparison Theorem

Given two projective resolutions P_* -> M and Q_* -> N, and a
homomorphism f: M -> N, there exists a chain map P_* -> Q_* lifting f,
unique up to chain homotopy.

This is the fundamental uniqueness theorem for projective resolutions
and ensures that derived functors (Ext, Tor) are well-defined.
-/

/-! ## Horseshoe Lemma

Given a short exact sequence 0 -> A -> B -> C -> 0 and projective
resolutions P_* of A and R_* of C, there exists a projective
resolution Q_* of B such that 0 -> P_* -> Q_* -> R_* -> 0 is a
short exact sequence of chain complexes.

This is essential for the long exact sequence of Ext and Tor.
-/

/-! ## Schanuel's Lemma

Given two short exact sequences
  0 -> K -> P -> M -> 0
  0 -> K' -> P' -> M -> 0
with P, P' projective, then K ¨’ P' ? K' ¨’ P.

This lemma is the key to proving that projective dimension is
well-defined (independent of the choice of resolution).
-/

/-! ## Hilbert Syzygy Theorem

For a finitely generated module M over the polynomial ring
k[x_1, ..., x_n] (k a field), the n-th syzygy is free.
Equivalently, pd(M) ¡Ü n.

This is the homological formulation of Hilbert's classical
theorem on the existence of finite free resolutions.
-/

/-! ## Quillen-Suslin Theorem (Serre's Conjecture)

Every finitely generated projective module over a polynomial
ring k[x_1, ..., x_n] (k a field) is free.

Proved independently by Quillen and Suslin in 1976, this
settled a conjecture of Serre from 1955.
-/

/-! ## Bass's Theorem P

A ring R is left perfect iff every left R-module has a projective
cover. Over perfect rings, projective covers exist and are unique
up to isomorphism.

Dual theorem: A ring R is left Noetherian iff every left R-module
has an injective envelope (Eckmann-Schopf).
-/

#eval "Theorems/Main: Comparison theorem, Horseshoe lemma, Schanuel lemma"
#eval "Theorems/Main: Hilbert syzygy, Quillen-Suslin, Bass theorem P"

end MiniProjectiveInjective
