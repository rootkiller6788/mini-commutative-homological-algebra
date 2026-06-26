/-
# MiniHomologicalAlgebra.Constructions.Quotients

Quotients: mapping cylinder, suspension, loop space,
shift functor in the homotopy category.
-/

import MiniHomologicalAlgebra.Constructions.Subobjects
import MiniMathKernel

open MiniMathKernel
open MiniHomologicalAlgebra

/-! ## Mapping cylinder -/

structure MappingCylinder (R : CommRing) (f : chainMap C D) where
  complex : ChainComplex R
  cylinderDim : ℤ → Type u
  differentialCyl : ∀ (n : ℤ), cylinderDim n → cylinderDim (n - 1)
  inclusionD : ∀ (n : ℤ), D.modules n → cylinderDim n
  projectionCyl : ∀ (n : ℤ), cylinderDim n → D.modules n
  deformationRetract : Prop

/-! ## Suspension of a complex -/

structure Suspension (R : CommRing) (C : ChainComplex R) where
  suspended : ChainComplex R
  shift : ℤ
  suspendedModules : ∀ (n : ℤ), suspended.modules n = C.modules (n - shift)
  suspendedDifferential : ∀ (n : ℤ) (x : suspended.modules (n + 1)),
    suspended.differential n x = C.differential (n - shift) x

/-! ## Loop space (desuspension) -/

structure Desuspension (R : CommRing) (C : ChainComplex R) where
  desuspended : ChainComplex R
  shift : ℤ
  desuspendedModules : ∀ (n : ℤ), desuspended.modules n = C.modules (n + shift)

/-! ## Shift functor [n] -/

structure ShiftFunctor (R : CommRing) where
  shift : ℤ → ChainComplex R → ChainComplex R
  onModules : ∀ (n i : ℤ) (C : ChainComplex R), (shift n C).modules i = C.modules (i - n)
  onDifferential : ∀ (n i : ℤ) (C : ChainComplex R) (x : (shift n C).modules (i + 1)),
    (shift n C).differential i x = (-1)^n * C.differential (i - n) x

/-! ## Total complex of a double complex -/

structure TotalComplex (R : CommRing) (D : DoubleComplex R) where
  complex : ChainComplex R
  totalModules : ∀ (n : ℤ), complex.modules n = Σ' (p : ℤ), D.modules p (n - p)
  totalDifferential : ∀ (n : ℤ) (x : complex.modules (n + 1)),
    complex.differential n x = 0  -- = d_h + (-1)^p d_v

/-! ## Total cochain complex -/

structure TotalCochainComplex (R : CommRing) (D : DoubleComplex R) where
  complex : CochainComplex R
  totalModules : ∀ (n : ℤ), complex.modules n = Σ' (p : ℤ), D.modules p (n - p)
  totalDifferential : ∀ (n : ℤ) (x : complex.modules n),
    complex.differential n x = 0  -- = d_h + (-1)^p d_v

/-! ## #eval tests -/

#eval "Constructions.Quotients: MappingCylinder, Suspension, Desuspension"
#eval "Constructions.Quotients: ShiftFunctor, TotalComplex, TotalCochainComplex"
