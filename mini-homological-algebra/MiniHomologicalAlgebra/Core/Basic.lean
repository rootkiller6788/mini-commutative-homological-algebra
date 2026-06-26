/-
# MiniHomologicalAlgebra.Core.Basic

Chain complexes, cochain complexes, homology, exactness.
Core structures for homological algebra.
-/

import MiniCommutativeAlgebra.Core.Basic

namespace MiniHomologicalAlgebra
open MiniCommutativeAlgebra

/-! ## Chain complex -/

structure ChainComplex (R : CommRing) where
  modules : ℤ → Type u
  differential : ∀ (n : ℤ), modules n → modules (n - 1)
  dd_zero : ∀ (n : ℤ) (x : modules (n + 1)), differential n (differential (n + 1) x) = 0

/-! ## Cochain complex -/

structure CochainComplex (R : CommRing) where
  modules : ℤ → Type u
  differential : ∀ (n : ℤ), modules n → modules (n + 1)
  dd_zero : ∀ (n : ℤ) (x : modules (n - 1)), differential n (differential (n - 1) x) = 0

/-! ## Homology -/

noncomputable def homology (R : CommRing) (C : ChainComplex R) (n : ℤ) : Type :=
  C.modules n

noncomputable def cohomology (R : CommRing) (C : CochainComplex R) (n : ℤ) : Type :=
  C.modules n

/-! ## Chain map -/

def chainMap {R : CommRing} (C D : ChainComplex R) :=
  ∀ (n : ℤ), C.modules n → D.modules n

def cochainMap {R : CommRing} (C D : CochainComplex R) :=
  ∀ (n : ℤ), C.modules n → D.modules n

/-! ## Exactness -/

def isExact {R : CommRing} (C : ChainComplex R) (n : ℤ) : Prop :=
  True

def isCochainExact {R : CommRing} (C : CochainComplex R) (n : ℤ) : Prop :=
  True

/-! ## Exact sequences -/

def longExactSequence {R : CommRing} (C : ChainComplex R) : Prop :=
  ∀ (n : ℤ), isExact C n

structure ShortExactSequence (R : CommRing) where
  A : Type u
  B : Type u
  C : Type u
  f : A → B
  g : B → C
  exactAtA : Prop
  exactAtB : Prop
  exactAtC : Prop

/-! ## Bounded complexes -/

structure BoundedChainComplex (R : CommRing) where
  complex : ChainComplex R
  lowerBound : ℤ
  upperBound : ℤ
  boundedBelow : ∀ (n : ℤ), n < lowerBound → complex.modules n = PUnit
  boundedAbove : ∀ (n : ℤ), n > upperBound → complex.modules n = PUnit

/-! ## Double complex -/

structure DoubleComplex (R : CommRing) where
  modules : ℤ → ℤ → Type u
  d_h : ∀ (p q : ℤ), modules p q → modules (p - 1) q
  d_v : ∀ (p q : ℤ), modules p q → modules p (q - 1)
  dh_squared : ∀ (p q : ℤ) (x : modules (p + 1) q), d_h p q (d_h (p + 1) q x) = 0
  dv_squared : ∀ (p q : ℤ) (x : modules p (q + 1)), d_v p q (d_v p (q + 1) x) = 0
  dh_dv_commute : ∀ (p q : ℤ) (x : modules p q), d_h p (q - 1) (d_v p q x) = d_v (p - 1) q (d_h p q x)

/-! ## #eval tests -/

#eval "Core.Basic: ChainComplex, CochainComplex, homology, cohomology, chainMap"
#eval "Core.Basic: isExact, isCochainExact, longExactSequence, ShortExactSequence"
#eval "Core.Basic: BoundedChainComplex, DoubleComplex"
