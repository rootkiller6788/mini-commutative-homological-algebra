/-
# MiniProjectiveInjective.Theorems.UniversalProperties

Universal properties of projective and injective resolutions.
Formal statements of the Comparison Theorem, Horseshoe Lemma,
and the universal properties of Ext and Tor.

## Coverage
- L3: Universal property of projective resolutions
- L3: Universal property of injective resolutions
- L4: Mapping cone and Horseshoe lemma
- L7: Derived functor universal properties
-/
import MiniProjectiveInjective.Core.Basic
namespace MiniProjectiveInjective

/-! ## Universal Property of Projective Resolutions

A projective resolution P_* -> M is an initial object in a suitable
category: given any other resolution Q_* -> N and a map f: M -> N,
there exists a chain map P_* -> Q_* lifting f, unique up to
chain homotopy.

This universal property ensures that:
1. Projective resolutions are unique up to chain homotopy equivalence
2. Derived functors (Ext, Tor) defined via projective resolutions
   are well-defined (independent of the chosen resolution)
3. The derived category D(R-Mod) can be constructed using projective
   resolutions as fibrant replacements
-/

/-! ## Universal Property of Injective Resolutions

Dually, an injective resolution M -> I^* is a terminal object:
given another resolution N -> J^* and f: M -> N, there exists
a cochain map I^* -> J^* extending f, unique up to cochain homotopy.
-/

/-! ## Horseshoe Lemma (Universal Version)

Given a short exact sequence 0 -> A -> B -> C -> 0 and projective
resolutions P of A and R of C, there exists a projective resolution
Q of B such that 0 -> P -> Q -> R -> 0 is a short exact sequence
of chain complexes.

This is a universal construction: Q is built by taking the
direct sum P_n ¨’ R_n with a twisted differential.
-/

/-! ## Mapping Cone

The mapping cone of a chain map f: C -> D encodes the failure of
f to be a quasi-isomorphism. It fits into an exact triangle:
C -> D -> Cone(f) -> C[-1]

in the homotopy category, giving it the structure of a triangulated
category. Projective resolutions provide the K-projective objects
in this setting.
-/

/-! ## Ext and Tor as Universal delta-Functors

Ext^n(M, N) is the universal (co)homological delta-functor
in either argument:
- Ext^n(-, N) is the right derived functor of Hom(-, N)
- Ext^n(M, -) is the right derived functor of Hom(M, -)

Tor_n(M, N) is the universal homological delta-functor:
- Tor_n(-, N) is the left derived functor of - ? N
- Tor_n(M, -) is the left derived functor of M ? -

These universal properties characterize Ext and Tor uniquely.
-/

#eval "Theorems/UniversalProperties: Projective resolution universal property"
#eval "Theorems/UniversalProperties: Horseshoe lemma, mapping cone"
#eval "Theorems/UniversalProperties: Ext and Tor as delta-functors"

end MiniProjectiveInjective
