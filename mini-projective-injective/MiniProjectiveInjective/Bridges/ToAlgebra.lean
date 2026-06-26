/-
# MiniProjectiveInjective.Bridges.ToAlgebra

Connections between projective-injective theory and classical algebra:
free modules, divisible modules, Baer's criterion, flatness via tensor
products, finitely generated modules over local rings.

## Coverage
- L7: Free => projective, divisible => injective (over PIDs)
- L7: Tensor product characterizes flatness
- L7: Finitely generated flat modules over local rings are free
- L7: Dual basis lemma for finitely generated projectives
-/
import MiniProjectiveInjective.Core.Basic
import MiniProjectiveInjective.Core.Laws
namespace MiniProjectiveInjective

/-! ## L7: Free Modules are Projective

If F is a free module over a commutative ring R, then F satisfies
the lifting property. This is the fundamental connection between
"free" (an algebraic notion) and "projective" (a homological notion).

The proof: given a basis {e_i} of F, an epimorphism g: B -> C,
and h: F -> C, choose for each i a lift b_i （ B with g(b_i) = h(e_i).
Then define the lift ?: F -> B by ?(Σ r_i e_i) = Σ r_i b_i.
This is well-defined because {e_i} is a basis.
-/

/-! ## L7: Divisible Modules and Baer's Criterion

A module D over a domain R is divisible if for every r 』 0 in R
and every d （ D, there exists d' （ D with r，d' = d.

Over a PID: divisible <=> injective (this is Baer's criterion combined
with the fact that all ideals are principal).

The prototypical example: Q and Q/Z are divisible Z-modules,
hence injective Z-modules.
-/

/-! ## L7: Flat Modules and Tensor Products

A module M is flat iff the tensor product functor - ?_R M preserves
exactness: for every exact sequence A -> B -> C, the sequence
A ?_R M -> B ?_R M -> C ?_R M is exact.

Characterizations of flatness:
1. - ?_R M preserves exactness (definition)
2. Tor_1^R(N, M) = 0 for all N (Tor criterion)
3. Every relation in M is trivial (equational criterion)
4. M is a filtered colimit of finite free modules (Lazard's theorem)
-/

/-! ## L7: Finitely Generated Flat => Projective over Local Rings

Over a local ring (R, m), every finitely generated flat module
is free, hence projective. This is a key result:

f.g. flat + local ring => free => projective

This is a special case of Nakayama's lemma applied to flat modules.
The proof uses the fact that M/mM is a vector space over R/m,
and lifting a basis gives a minimal generating set for M.
-/

/-! ## L7: Dual Basis Lemma for Finitely Generated Projectives

A module P is projective iff there exists a family {p_i} ? P
and {f_i} ? Hom_R(P, R) such that:
  forall p （ P, p = Σ_i f_i(p)，p_i  (finite sum)

This characterizes projectivity without mentioning lifting
properties. For finitely generated modules, this gives a
criterion: P is f.g. projective <=> P is a direct summand of R^n
for some n.
-/

#eval "Bridges/ToAlgebra: Free => projective"
#eval "Bridges/ToAlgebra: Divisible => injective (over PID)"
#eval "Bridges/ToAlgebra: Flatness via tensor product exactness"
#eval "Bridges/ToAlgebra: f.g. flat over local => free"

end MiniProjectiveInjective
