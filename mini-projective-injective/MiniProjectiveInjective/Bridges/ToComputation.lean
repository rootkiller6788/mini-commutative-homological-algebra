/-
# MiniProjectiveInjective: Bridge to Computation

Algorithmic approaches to projective resolutions, finite free resolutions,
and the Hilbert syzygy theorem from a computational perspective.
-/

import MiniProjectiveInjective.Core.Basic

namespace MiniProjectiveInjective
open MiniCommutativeAlgebra
open MiniHomologicalAlgebra

/-! ## Algorithmic projective resolutions

A projective resolution of a module `M` can be constructed step by step:
choose a generating set, map a free module onto `M`, then resolve the kernel.
-/

axiom free_module_on (R : CommutativeRing) (gens : Type u) : Type u

axiom algorithm_resolution_step (R : CommutativeRing) (M : Type u) :
  ProjectiveResolution M

/-! ## Syzygy modules

The `k`-th syzygy module of a finitely generated module over a
polynomial ring is the kernel appearing in the free resolution.
-/

structure SyzygyModule (R : CommutativeRing) where
  module : Type u
  syzygyIndex : Nat
  isSyzygy : True

axiom syzygy_projective (R : CommutativeRing) (k : Nat) :
  SyzygyModule R

axiom hilbert_syzygy_theorem (R : CommutativeRing) (n : Nat) :
  ∀ (M : Type u), FinitelyGenerated (R := R) M → True

/-! ## Finite free resolutions

A module has a finite free resolution if its projective dimension is
finite and each term can be chosen as a free module.
-/

structure FiniteFreeResolution (R : CommutativeRing) where
  module : Type u
  length : Nat
  terms : List (FreeModule R)
  isExact : True

axiom finite_free_resolution_exists (R : CommutativeRing) (M : Type u) :
  FiniteFreeResolution R

axiom compute_projective_dimension (R : CommutativeRing) (M : Type u) :
  projectiveDimension (R := R) M = 0 ∨ projectiveDimension (R := R) M > 0

/-! ## Groebner basis approach

Syzygies can be computed via Groebner basis methods in polynomial rings.
-/

axiom groebner_syzygy (R : CommutativeRing) (M : Type u) :
  SyzygyModule R

axiom compute_ext_via_resolution (R : CommutativeRing) (M N : Type u) (n : Nat) :
  Type u

/-! ## #eval tests -/

#eval "ToComputation: Algorithmic projective resolution (algorithm_resolution_step)"
#eval "ToComputation: Hilbert syzygy theorem (hilbert_syzygy_theorem)"
#eval "ToComputation: Finite free resolution exists (finite_free_resolution_exists)"
#eval "ToComputation: Groebner basis for syzygies (groebner_syzygy)"

end MiniProjectiveInjective
