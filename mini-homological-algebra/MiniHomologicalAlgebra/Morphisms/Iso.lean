/-
# MiniHomologicalAlgebra.Morphisms.Iso

Isomorphisms: chain complex isomorphisms, homotopy equivalences,
derived equivalences, Morita equivalences.
-/

import MiniHomologicalAlgebra.Morphisms.Hom
import MiniMathKernel

open MiniMathKernel
open MiniHomologicalAlgebra

/-! ## Chain complex isomorphism -/

structure ChainComplexIso (R : CommRing) (C D : ChainComplex R) where
  forward : ChainMapStructure R C D
  backward : ChainMapStructure R D C
  forwardBackward : ∀ (n : ℤ) (x : D.modules n),
    forward.map n (backward.map n x) = x
  backwardForward : ∀ (n : ℤ) (x : C.modules n),
    backward.map n (forward.map n x) = x

/-! ## Homotopy equivalence -/

structure HomotopyEquivalence (R : CommRing) (C D : ChainComplex R) where
  forward : ChainMapStructure R C D
  backward : ChainMapStructure R D C
  homotopyFB : ChainHomotopy R C C
    (ChainMapStructure.mk (fun n x => backward.map n (forward.map n x)) ?_)
    (ChainMapStructure.mk (fun n x => x) ?_)
  homotopyBF : ChainHomotopy R D D
    (ChainMapStructure.mk (fun n x => forward.map n (backward.map n x)) ?_)
    (ChainMapStructure.mk (fun n x => x) ?_)

/-! ## Derived equivalence -/

structure DerivedEquivalence (R S : CommRing) where
  functor : DerivedCategory R → DerivedCategory S
  quasiInverse : DerivedCategory S → DerivedCategory R
  isEquivalence : Prop
  preservesTriangulated : Prop

/-! ## Morita equivalence for derived categories -/

structure DerivedMoritaEquivalence (R S : CommRing) where
  equivalence : DerivedEquivalence R S
  fromModuleCategory : Type u → DerivedCategory R
  preservesTensorProduct : Prop
  preservesHom : Prop

/-! ## Quasi-isomorphism category -/

structure QuasiIsomorphismCategory (R : CommRing) where
  objects : Type (u + 1)
  hom : objects → objects → Type u
  quasIsos : ∀ (C D : objects), hom C D → Prop
  localizationAway : ∀ (C D : objects), QuasiIsomorphism R C D

/-! ## #eval tests -/

#eval "Morphisms.Iso: ChainComplexIso, HomotopyEquivalence, DerivedEquivalence"
#eval "Morphisms.Iso: DerivedMoritaEquivalence, QuasiIsomorphismCategory"
