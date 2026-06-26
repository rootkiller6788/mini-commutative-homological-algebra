/-
# MiniHomologicalAlgebra.Properties.Invariants

Invariants: homology groups, Euler characteristic,
projective/injective/global dimension, Betti numbers.
-/

import MiniHomologicalAlgebra.Morphisms.Equivalence
import MiniMathKernel

open MiniMathKernel
open MiniHomologicalAlgebra

/-! ## Homology invariants -/

structure HomologyInvariant (R : CommRing) where
  invariant : ChainComplex R → ℤ → Type u
  homotopyInvariant : ∀ (C D : ChainComplex R) (f g : ChainMapStructure R C D),
    ChainHomotopy R C D f g → invariant C = invariant D
  quasiIsoInvariant : ∀ (C D : ChainComplex R),
    QuasiIsomorphism R C D → invariant C = invariant D

/-! ## Euler characteristic -/

structure EulerCharacteristic (R : CommRing) (C : ChainComplex R) where
  value : ℤ
  formula : value = Σ (n : ℤ), (-1)^n * rank (homology R C n)
  homotopyInvariant : ∀ (D : ChainComplex R), HomotopyEquivalence R C D → value = EulerCharacteristic.mk R D

def eulerPoincareFormula : Axiom :=
  Axiom.mk "eulerPoincare" (Formula.pred 0 [])
    "Σ (-1)^n rank(H_n(C)) = Σ (-1)^n rank(C_n) for a bounded complex of finite-rank modules"

/-! ## Projective dimension -/

structure ProjectiveDimension (R : CommRing) (M : Type u) where
  pd : ℕ → Prop
  finitePD : Prop
  resolutionLength : ∃ (n : ℕ), pd n

/-! ## Injective dimension -/

structure InjectiveDimension (R : CommRing) (M : Type u) where
  id : ℕ → Prop
  finiteID : Prop
  resolutionLength : ∃ (n : ℕ), id n

/-! ## Global dimension -/

structure GlobalDimension (R : CommRing) where
  glDim : ℕ → Prop
  finiteGlobalDim : Prop
  glDimBound : ∃ (n : ℕ), glDim n

/-! ## Betti numbers -/

structure BettiNumbers (R : CommRing) (C : ChainComplex R) where
  betti : ℤ → ℕ
  formula : ∀ (n : ℤ), betti n = rank (homology R C n)
  finiteSum : Prop

/-! ## Hochschild homology -/

structure HochschildHomology (R : CommRing) where
  HH_n : ℤ → Type u
  isCyclic : Prop
  relationToDerived : Prop

/-! ## #eval tests -/

#eval "Properties.Invariants: HomologyInvariant, EulerCharacteristic, eulerPoincareFormula"
#eval "Properties.Invariants: ProjectiveDimension, InjectiveDimension, GlobalDimension"
#eval "Properties.Invariants: BettiNumbers, HochschildHomology"
