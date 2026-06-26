/-
# MiniProjectiveInjective.Bridges.ToGeometry

Geometric interpretations: projective modules as vector bundles
(Swan's theorem), locally free sheaves, Serre's theorem on
projective space, and homological dimensions as smoothness invariants.

## Coverage
- L8: Swan's theorem: vector bundles = projective modules
- L8: Locally free sheaves and Serre's theorem
- L8: Smoothness and global dimension
- L8: Flabby sheaves and injective resolutions
-/
import MiniProjectiveInjective.Core.Basic
namespace MiniProjectiveInjective

/-! ## L8: Swan's Theorem (Vector Bundles = Projective Modules)

For a compact Hausdorff space X, the category of real vector
bundles over X is equivalent to the category of finitely generated
projective modules over C(X, R).

This is the topological precursor to Serre's algebraic geometry
version. The correspondence:
- Vector bundle E -> X  <->  ¦£(E) (sections) as projective C(X)-module
- Whitney sum ¨’  <->  direct sum of modules
- Tensor product ?  <->  tensor product of modules

This links topological K-theory (Grothendieck group of vector
bundles) with algebraic K-theory (Grothendieck group of projective
modules).
-/

/-! ## L8: Locally Free Sheaves (Serre's Theorem)

On an affine algebraic variety X = Spec(R), a coherent sheaf F
is locally free (a vector bundle in algebraic geometry) iff the
corresponding R-module M = ¦£(X, F) is finitely generated projective.

Serre's theorem (1955): For R = k[x_0, ..., x_n]/I (homogeneous
coordinate ring of a projective variety), there is an equivalence
between coherent sheaves on Proj(R) and graded R-modules modulo
finite length modules.

This is the foundation of modern algebraic geometry via sheaf theory.
-/

/-! ## L8: Smoothness and Global Dimension

A Noetherian local ring R is regular (corresponds to a smooth point
in algebraic geometry) iff its global dimension is finite, in which
case gldim(R) = Krull dim(R).

This is the Auslander-Buchsbaum-Serre theorem, connecting:
- Homological algebra (global dimension)
- Commutative algebra (regular local rings)
- Algebraic geometry (smoothness)

For the polynomial ring k[x_1, ..., x_n], gldim = n, corresponding
to the fact that affine n-space A^n is smooth of dimension n.
-/

/-! ## L8: Flabby Sheaves and Godement Resolutions

In sheaf theory, injective objects correspond to flabby sheaves
(sheaves F where F(U) -> F(V) is surjective for all inclusions V ? U).

Every sheaf embeds into a flabby sheaf (the Godement sheaf),
giving rise to the canonical flabby (Godement) resolution.
This is the sheaf-theoretic analogue of injective resolutions
in module categories.
-/

/-! ## L8: De Rham and Dolbeault Resolutions

The de Rham complex ¦¸^0 -> ¦¸^1 -> ... on a smooth manifold
is a resolution of the constant sheaf R by fine sheaves.
Since fine sheaves are acyclic for the global sections functor,
this gives a concrete acyclic resolution for computing
sheaf cohomology.

This connects homological algebra (resolutions) with differential
geometry (de Rham cohomology) and complex geometry (Dolbeault
cohomology).
-/

#eval "Bridges/ToGeometry: Swan theorem (vector bundles = projective)"
#eval "Bridges/ToGeometry: Serre theorem (locally free sheaves)"
#eval "Bridges/ToGeometry: Smoothness = finite global dimension"
#eval "Bridges/ToGeometry: Flabby sheaves and Godement resolutions"

end MiniProjectiveInjective
