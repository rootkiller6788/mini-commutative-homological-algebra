/-
# MiniProjectiveInjective.Bridges.ToComputation

Computational aspects: algorithmic projective resolutions, syzygy
computations via Groebner bases, finite free resolutions, and
computation of Ext and Tor.

## Coverage
- L7: Algorithmic construction of projective resolutions
- L7: Syzygy modules and Hilbert's syzygy theorem
- L7: Groebner basis approach to computing syzygies
- L7: Computing projective dimension via Ext vanishing
-/
import MiniProjectiveInjective.Core.Basic
namespace MiniProjectiveInjective

/-! ## L7: Algorithmic Projective Resolutions

Given a finitely presented module M (with generators and relations),
a projective resolution can be constructed step by step:
1. Choose a generating set and map a free module F_0 onto M
2. Compute the kernel (syzygy module) using Groebner bases
3. Map a free module F_1 onto the kernel
4. Repeat until the syzygy module is projective (e.g., when it
   becomes free, as in Hilbert's syzygy theorem)

This algorithm is implemented in computer algebra systems
(Macaulay2, Singular, Sage) for polynomial rings.
-/

/-! ## L7: Syzygy Modules

The k-th syzygy module Syz_k(M) of a finitely generated module
M over a polynomial ring is the kernel of the k-th differential
in a free resolution.

Hilbert's syzygy theorem: Syz_n(M) is free for any finitely
generated module M over k[x_1, ..., x_n]. This bounds the
projective dimension by n and guarantees termination of the
resolution algorithm.
-/

/-! ## L7: Groebner Basis Method

For modules over polynomial rings k[x_1, ..., x_n], syzygies
can be computed using Groebner basis methods:
1. Represent the module as a quotient F/U where F is free
2. Compute a Groebner basis for U
3. The S-polynomials of the Groebner basis give generators
   for the first syzygy module
4. Iterate to build the full resolution

This is the algorithmic heart of computational homological algebra.
-/

/-! ## L7: Computing Ext and Tor via Resolutions

Ext^n_R(M, N): compute a projective resolution P_* of M,
apply Hom_R(-, N), take cohomology at degree n.

Tor_n^R(M, N): compute a projective resolution P_* of M,
apply - ?_R N, take homology at degree n.

Both are effectively computable when R is a polynomial ring
and M, N are finitely presented, using Groebner basis methods.
-/

/-! ## L7: Betti Numbers

The Betti numbers b_i(M) = rank of the i-th term in a minimal
free resolution of M over a local ring (R, m, k).

These are fundamental invariants computed as:
b_i(M) = dim_k Tor_i^R(M, k)

The Betti numbers encode subtle homological information about
the module and the ring (e.g., the Castelnuovo-Mumford regularity).
-/

#eval "Bridges/ToComputation: Algorithmic resolutions via Groebner bases"
#eval "Bridges/ToComputation: Hilbert syzygy theorem"
#eval "Bridges/ToComputation: Computing Ext and Tor"
#eval "Bridges/ToComputation: Betti numbers"

end MiniProjectiveInjective
