/-
# MiniHomologicalAlgebra.Morphisms.Hom

Morphisms: chain maps, chain homotopies, quasi-isomorphisms,
derived functors (Ext, Tor).
-/

import MiniHomologicalAlgebra.Constructions.Universal
import MiniMathKernel

open MiniMathKernel
open MiniHomologicalAlgebra

/-! ## Chain map with commutation condition -/

structure ChainMapStructure (R : CommRing) (C D : ChainComplex R) where
  map : ∀ (n : ℤ), C.modules n → D.modules n
  commutes : ∀ (n : ℤ) (x : C.modules (n + 1)),
    map n (C.differential (n + 1) x) = D.differential (n + 1) (map (n + 1) x)

/-! ## Chain homotopy -/

structure ChainHomotopy (R : CommRing) (C D : ChainComplex R) (f g : ChainMapStructure R C D) where
  homotopy : ∀ (n : ℤ), C.modules n → D.modules (n + 1)
  relation : ∀ (n : ℤ) (x : C.modules n),
    f.map n x - g.map n x = D.differential (n + 1) (homotopy n x) + homotopy (n - 1) (C.differential n x)

/-! ## Quasi-isomorphism -/

structure QuasiIsomorphism (R : CommRing) (C D : ChainComplex R) where
  chainMap : ChainMapStructure R C D
  inducesIsoOnHomology : ∀ (n : ℤ), homology R C n → homology R D n
  isIsomorphism : Prop

/-! ## Derived functor -/

structure LeftDerivedFunctor (R S : Type) (F : R → S) where
  L_nF : ℤ → ChainComplex R → ChainComplex S
  exactness : ∀ (n : ℤ) (C : ChainComplex R), homology R C n = PUnit → homology S (L_nF n C) n = PUnit
  functoriality : ∀ (n : ℤ) (C D : ChainComplex R) (f : ChainMapStructure R C D),
    ChainMapStructure S (L_nF n C) (L_nF n D)

structure RightDerivedFunctor (R S : Type) (F : R → S) where
  R_nF : ℤ → CochainComplex R → CochainComplex S
  exactness : ∀ (n : ℤ) (C : CochainComplex R), cohomology R C n = PUnit → cohomology S (R_nF n C) n = PUnit
  functoriality : ∀ (n : ℤ) (C D : CochainComplex R) (f : cochainMap C D),
    cochainMap (R_nF n C) (R_nF n D)

/-! ## Ext group -/

structure ExtGroup (R : CommRing) (A B : Type u) where
  Ext_n : ℤ → Type u
  vanishNegative : ∀ (n : ℤ), n < 0 → Ext_n n = PUnit
  ext0IsHom : Ext_n 0 = (A → B)
  longExactSequenceProperty : Prop

/-! ## Tor group -/

structure TorGroup (R : CommRing) (A B : Type u) where
  Tor_n : ℤ → Type u
  vanishNegative : ∀ (n : ℤ), n < 0 → Tor_n n = PUnit
  tor0IsTensor : Tor_n 0 = (A ⊗ B)
  longExactSequenceProperty : Prop

/-! ## Hyper-derived functors -/

structure HyperDerivedFunctor (R : CommRing) where
  functor : Type u → Type u
  hyperCohomology : ChainComplex R → ℤ → Type u

/-! ## #eval tests -/

#eval "Morphisms.Hom: ChainMapStructure, ChainHomotopy, QuasiIsomorphism"
#eval "Morphisms.Hom: LeftDerivedFunctor, RightDerivedFunctor"
#eval "Morphisms.Hom: ExtGroup, TorGroup, HyperDerivedFunctor"
