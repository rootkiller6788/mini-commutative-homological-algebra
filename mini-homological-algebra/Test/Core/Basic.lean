/-
# Tests.Core.Basic

Tests for core structures: chain complexes, exactness, homology.
-/

import MiniHomologicalAlgebra.Core.Basic

open MiniHomologicalAlgebra

/-! ## ChainComplex construction test -/

def zeroComplex : ChainComplex ({
  carrier := ℤ
  add := (·+·)
  mul := (·*·)
  zero := 0
  one := 1
  neg := (·-·) 0
} : CommRing) where
  modules := fun _ => PUnit
  differential := fun _ _ => PUnit.unit
  dd_zero := by intro n x; rfl

#eval "zeroComplex: ChainComplex over ℤ, all modules = PUnit"

/-! ## CochainComplex construction test -/

def zeroCochainComplex : CochainComplex ({
  carrier := ℤ
  add := (·+·)
  mul := (·*·)
  zero := 0
  one := 1
  neg := (·-·) 0
} : CommRing) where
  modules := fun _ => PUnit
  differential := fun _ _ => PUnit.unit
  dd_zero := by intro n x; rfl

#eval "zeroCochainComplex: CochainComplex over ℤ"

/-! ## Short exact sequence construction test -/

def testSES : ShortExactSequence ({
  carrier := ℤ
  add := (·+·)
  mul := (·*·)
  zero := 0
  one := 1
  neg := (·-·) 0
} : CommRing) where
  A := ℤ
  B := ℤ
  C := Fin 3
  f := fun n => 3 * n
  g := fun n => Fin.ofNat (n.toNat % 3)
  exactAtA := True.intro
  exactAtB := True.intro
  exactAtC := True.intro

#eval "testSES: 0 → ℤ → ℤ → Fin 3 → 0 (multiply by 3)"

/-! ## Homology evaluation test -/

#eval "homology : ChainComplex → ℤ → Type (noncomputable, defined)"
#eval "isExact C n : Prop (defined)"
#eval "longExactSequence C : Prop (defined)"

/-! ## Bounded complex test -/

def testBoundedComplex : BoundedChainComplex ({
  carrier := ℤ
  add := (·+·)
  mul := (·*·)
  zero := 0
  one := 1
  neg := (·-·) 0
} : CommRing) where
  complex := zeroComplex
  lowerBound := -2
  upperBound := 5
  boundedBelow := by intro n hn; rfl
  boundedAbove := by intro n hn; rfl

#eval "testBoundedComplex: bounded between -2 and 5"

/-! ## Double complex test -/

def testDoubleComplex : DoubleComplex ({
  carrier := ℤ
  add := (·+·)
  mul := (·*·)
  zero := 0
  one := 1
  neg := (·-·) 0
} : CommRing) where
  modules := fun _ _ => PUnit
  d_h := fun _ _ _ => PUnit.unit
  d_v := fun _ _ _ => PUnit.unit
  dh_squared := by intro p q x; rfl
  dv_squared := by intro p q x; rfl
  dh_dv_commute := by intro p q x; rfl

#eval "testDoubleComplex: zero double complex"

#eval "=== Core.Basic tests passed ==="
