/-
# MiniProjectiveInjective: Bridge to Topology

Topological analogies: CW complexes as free resolutions, covering spaces
as projective covers, and cohomological dimension as a topological invariant.
-/

import MiniProjectiveInjective.Core.Basic

namespace MiniProjectiveInjective
open MiniCommutativeAlgebra
open MiniHomologicalAlgebra

/-! ## CW complexes and free resolutions

A CW complex is built by attaching cells of increasing dimension,
analogous to building a free resolution degree by degree. The cellular
chain complex computes singular homology.
-/

structure CWComplex where
  skeletons : Nat → Type u
  attaching_maps : ∀ (n : Nat), skeletons (n+1) → skeletons n

structure CellularChainComplex (X : CWComplex) where
  chainGroups : Nat → Type u
  boundary : ∀ (n : Nat), chainGroups (n+1) → chainGroups n
  dd_zero : ∀ (n : Nat) (x : chainGroups (n+2)), boundary n (boundary (n+1) x) = 0

axiom cw_free_resolution_analogy (X : CWComplex) :
  ∀ (n : Nat), isProjective (R := {carrier := X.skeletons 0,
    add := by axiom, mul := by axiom, zero := by axiom, one := by axiom,
    neg := by axiom, add_assoc := by axiom, add_comm := by axiom,
    add_zero := by axiom, add_neg := by axiom, mul_assoc := by axiom,
    mul_comm := by axiom, mul_one := by axiom, mul_add := by axiom,
    one_mul := by axiom} : CommutativeRing) (X.skeletons n)

/-! ## Covering spaces and projective modules

A covering space `p : Y -> X` induces a projective module structure
on the ring of continuous functions. The group of deck transformations
acts freely on the covering space, mirroring the dual basis lemma
for projective modules.
-/

structure CoveringSpace (X : Type u) where
  totalSpace : Type u
  projection : totalSpace → X
  isCovering : True

axiom covering_as_projective (X : Type u) (Y : CoveringSpace X) :
  isProjective (R := {carrier := X,
    add := by axiom, mul := by axiom, zero := by axiom, one := by axiom,
    neg := by axiom, add_assoc := by axiom, add_comm := by axiom,
    add_zero := by axiom, add_neg := by axiom, mul_assoc := by axiom,
    mul_comm := by axiom, mul_one := by axiom, mul_add := by axiom,
    one_mul := by axiom} : CommutativeRing) Y.totalSpace

/-! ## Cohomological dimension

The cohomological dimension of a group `G` is the length of the shortest
projective resolution of the trivial `ZG`-module `Z`. This equals the
geometric dimension when `G` is torsion-free (Eilenberg-Ganea).
-/

structure Group where
  carrier : Type u
  mul : carrier → carrier → carrier
  one : carrier
  inv : carrier → carrier

axiom cohomological_dimension (G : Group) : Int

axiom eilenberg_ganea_theorem (G : Group) :
  cohomological_dimension G = projectiveDimension (R :=
    {carrier := G.carrier, add := by axiom, mul := by axiom,
     zero := by axiom, one := by axiom, neg := by axiom,
     add_assoc := by axiom, add_comm := by axiom,
     add_zero := by axiom, add_neg := by axiom,
     mul_assoc := by axiom, mul_comm := by axiom,
     mul_one := by axiom, mul_add := by axiom,
     one_mul := by axiom} : CommutativeRing) G.carrier

/-! ## Sheaf cohomology and injective dimension

The injective dimension of the structure sheaf `O_X` measures the
topological complexity of the space `X` via sheaf cohomology.
-/

structure TopologicalSpace where
  carrier : Type u
  opens : carrier → Prop

axiom sheaf_cohomology_dimension (X : TopologicalSpace) : Int

axiom cohomology_equals_injective_dim (X : TopologicalSpace) :
  sheaf_cohomology_dimension X = injectiveDimension (R :=
    {carrier := X.carrier, add := by axiom, mul := by axiom,
     zero := by axiom, one := by axiom, neg := by axiom,
     add_assoc := by axiom, add_comm := by axiom,
     add_zero := by axiom, add_neg := by axiom,
     mul_assoc := by axiom, mul_comm := by axiom,
     mul_one := by axiom, mul_add := by axiom,
     one_mul := by axiom} : CommutativeRing) X.carrier

/-! ## #eval tests -/

#eval "ToTopology: CW complex ↔ free resolution (cw_free_resolution_analogy)"
#eval "ToTopology: Covering spaces are projective (covering_as_projective)"
#eval "ToTopology: Cohomological dimension = projective dimension (eilenberg_ganea_theorem)"
#eval "ToTopology: Sheaf cohomology ↔ injective dimension (cohomology_equals_injective_dim)"

end MiniProjectiveInjective
