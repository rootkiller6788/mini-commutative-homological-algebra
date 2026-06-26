/-
# MiniProjectiveInjective.Bridges.ToTopology

Topological connections: CW complexes as free resolutions, covering
spaces as projective covers, cohomological dimension, and sheaf
cohomology.

## Coverage
- L8: CW complexes and cellular chain complexes (free resolutions)
- L8: Covering spaces and projective modules
- L8: Cohomological dimension of groups (Eilenberg-Ganea)
- L8: Sheaf cohomology and injective dimension
-/
import MiniProjectiveInjective.Core.Basic
namespace MiniProjectiveInjective

/-! ## L8: CW Complexes and Free Resolutions

A CW complex X is built by attaching cells of increasing dimension:
X^(0) ? X^(1) ? ... ? X.

The cellular chain complex C_*(X) is a free abelian group in each
degree (free on the n-cells), making it a free resolution of Z
over the group ring Z[¦Ð_1(X)] when X is a K(G,1) space.

The analogy:
- CW complex cells <-> free generators
- Cellular boundary maps <-> differentials
- Homology of the chain complex <-> singular homology
-/

/-! ## L8: Covering Spaces and Projective Modules

A covering space p: Y -> X induces a module structure:
¦£(Y) (continuous sections) is a projective module over C(X).

The group of deck transformations acts freely, mirroring the
dual basis lemma: existence of a "dual basis" of maps ¦£(Y) -> C(X)
witnessing projectivity.

This is a topological manifestation of the correspondence
between fiber bundles and projective modules (Swan's theorem
in the principal bundle / covering space context).
-/

/-! ## L8: Cohomological Dimension of Groups

The cohomological dimension cd(G) of a group G is the length
of the shortest projective resolution of the trivial ZG-module Z:

cd(G) = min{n | exists projective resolution of Z of length n}

When G is torsion-free, cd(G) equals the geometric dimension
gd(G) (minimal dimension of a K(G,1) CW complex), by the
Eilenberg-Ganea theorem.

Examples:
- cd(Z) = 1 (the circle S^1 is a K(Z,1))
- cd(Z^n) = n (the n-torus is a K(Z^n,1))
- cd(F_n) = 1 (free groups, graphs are K(F_n,1))
-/

/-! ## L8: Sheaf Cohomology and Injective Dimension

For a topological space X with structure sheaf O_X, the
cohomology groups H^i(X, F) are computed via injective
resolutions of sheaves F.

The cohomological dimension of X is:
dim_{coh}(X) = max{i | exists sheaf F with H^i(X, F) ¡Ù 0}

For a smooth manifold of dimension n, dim_{coh}(X) = n,
and sheaf cohomology coincides with singular cohomology
(for constant sheaves), de Rham cohomology, and Cech
cohomology (for nice spaces).
-/

/-! ## L8: Verdier Duality and Grothendieck's Six Operations

In the derived category of sheaves on a locally compact space,
Verdier duality provides a dualizing complex ¦Ø_X and an
adjunction:
RHom(Rf_! F, G) ? RHom(F, f^! G)

Projective and injective resolutions in the sheaf category
are essential for defining the six operations (f^*, f_*, f_!, f^!,
?, RHom) that form the backbone of modern sheaf theory.
-/

#eval "Bridges/ToTopology: CW complexes = free resolutions"
#eval "Bridges/ToTopology: Covering spaces = projective modules"
#eval "Bridges/ToTopology: Cohomological dimension = geometric dimension"
#eval "Bridges/ToTopology: Sheaf cohomology via injective resolutions"

end MiniProjectiveInjective
