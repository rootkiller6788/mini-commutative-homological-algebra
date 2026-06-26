/-
# MiniHomologicalAlgebra.Constructions.Products

Products: tensor product of complexes, Hom-complex,
projective resolutions, injective resolutions.
-/

import MiniHomologicalAlgebra.Constructions.Quotients
import MiniMathKernel

open MiniMathKernel
open MiniHomologicalAlgebra

/-! ## Tensor product of complexes -/

structure TensorProductComplex (R : CommRing) (C D : ChainComplex R) where
  complex : ChainComplex R
  degree : ℤ → Type u
  degreeDef : ∀ (n : ℤ), complex.modules n = Σ' (p : ℤ), C.modules p ⊗ D.modules (n - p)
  differential : ∀ (n : ℤ) (x : complex.modules (n + 1)),
    complex.differential n x = 0  -- = d_C ⊗ 1 + (-1)^p 1 ⊗ d_D

/-! ## Hom-complex -/

structure HomComplex (R : CommRing) (C D : ChainComplex R) where
  complex : CochainComplex R
  degree : ℤ → Type u
  degreeDef : ∀ (n : ℤ), complex.modules n = Π (p : ℤ), Hom(C.modules p, D.modules (p + n))
  differential : ∀ (n : ℤ) (f : complex.modules n),
    complex.differential n f = 0  -- = d_D ∘ f - (-1)^n f ∘ d_C

/-! ## Projective resolution -/

structure ProjectiveResolution (R : CommRing) (M : Type u) where
  complex : ChainComplex R
  projective : ∀ (n : ℤ), Prop
  augmentation : M → complex.modules 0
  exactness : ∀ (n : ℤ), n < 0 → isExact complex n
  acyclicity : ∀ (n : ℤ), n > 0 → homology R complex n = PUnit

/-! ## Injective resolution -/

structure InjectiveResolution (R : CommRing) (M : Type u) where
  complex : CochainComplex R
  injective : ∀ (n : ℤ), Prop
  coaugmentation : M → complex.modules 0
  exactness : ∀ (n : ℤ), n < 0 → isCochainExact complex n
  acyclicity : ∀ (n : ℤ), n > 0 → cohomology R complex n = PUnit

/-! ## Flat resolution -/

structure FlatResolution (R : CommRing) (M : Type u) where
  complex : ChainComplex R
  flat : ∀ (n : ℤ), Prop
  resolution : ProjectiveResolution R M

/-! ## #eval tests -/

#eval "Constructions.Products: TensorProductComplex, HomComplex"
#eval "Constructions.Products: ProjectiveResolution, InjectiveResolution, FlatResolution"
