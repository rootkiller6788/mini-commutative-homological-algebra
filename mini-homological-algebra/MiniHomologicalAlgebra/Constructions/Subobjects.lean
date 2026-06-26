/-
# MiniHomologicalAlgebra.Constructions.Subobjects

Subobjects: subcomplexes, quotient complexes, kernels,
cokernels, images in chain complexes.
-/

import MiniHomologicalAlgebra.Core.Laws
import MiniMathKernel

open MiniMathKernel
open MiniHomologicalAlgebra

/-! ## Subcomplex -/

structure Subcomplex (R : CommRing) (C : ChainComplex R) where
  modules : ℤ → Type u
  inclusion : ∀ (n : ℤ), modules n → C.modules n
  isInjective : ∀ (n : ℤ) (x y : modules n), inclusion n x = inclusion n y → x = y
  closedUnderDifferential : ∀ (n : ℤ) (x : modules (n + 1)), C.differential (n + 1) (inclusion (n + 1) x) = inclusion n (somePreimage (C.differential (n + 1) x))

/-! ## Quotient complex -/

structure QuotientComplex (R : CommRing) (C : ChainComplex R) (S : Subcomplex R C) where
  modules : ℤ → Type u
  projection : ∀ (n : ℤ), C.modules n → modules n
  isSurjective : ∀ (n : ℤ) (y : modules n), ∃ (x : C.modules n), projection n x = y
  differential : ∀ (n : ℤ), modules (n + 1) → modules n
  commutes : ∀ (n : ℤ) (x : C.modules (n + 1)),
    projection n (C.differential (n + 1) x) = differential n (projection (n + 1) x)

/-! ## Kernel complex -/

structure KernelComplex (R : CommRing) (f : ∀ (n : ℤ), ChainComplex R .modules n → ChainComplex R .modules n) where
  modules : ℤ → Type u
  inclusion : ∀ (n : ℤ), modules n → ChainComplex R .modules n
  kernelProperty : ∀ (n : ℤ) (x : modules n), f n (inclusion n x) = 0
  universal : ∀ (n : ℤ) (A : Type u) (g : A → ChainComplex R .modules n),
    (∀ (a : A), f n (g a) = 0) → A → modules n

/-! ## Image complex -/

structure ImageComplex (R : CommRing) (f : ∀ (n : ℤ), ChainComplex R .modules n → ChainComplex R .modules n) where
  modules : ℤ → Type u
  inclusion : ∀ (n : ℤ), modules n → ChainComplex R .modules n
  imageProperty : ∀ (n : ℤ) (y : modules n), ∃ (x : ChainComplex R .modules n), f n x = inclusion n y

/-! ## Cokernel complex -/

structure CokernelComplex (R : CommRing) (f : ∀ (n : ℤ), ChainComplex R .modules n → ChainComplex R .modules n) where
  modules : ℤ → Type u
  projection : ∀ (n : ℤ), ChainComplex R .modules n → modules n
  cokernelProperty : ∀ (n : ℤ) (x : ChainComplex R .modules n), projection n (f n x) = 0
  universal : ∀ (n : ℤ) (B : Type u) (g : ChainComplex R .modules n → B),
    (∀ (x : ChainComplex R .modules n), g (f n x) = 0) → modules n → B

/-! ## Mapping cone -/

structure MappingCone (R : CommRing) (f : chainMap C D) where
  complex : ChainComplex R
  coneDimension : ℤ → Type u
  differentialCone : ∀ (n : ℤ), coneDimension n → coneDimension (n - 1)

/-! ## #eval tests -/

#eval "Constructions.Subobjects: Subcomplex, QuotientComplex, KernelComplex"
#eval "Constructions.Subobjects: ImageComplex, CokernelComplex, MappingCone"
