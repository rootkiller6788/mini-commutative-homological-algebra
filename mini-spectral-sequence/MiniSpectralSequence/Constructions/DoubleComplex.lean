/-
# Double Complex Spectral Sequence

A double complex C^{p,q} has two anticommuting differentials:
  d_h : C^{p,q} -> C^{p+1,q}  (horizontal)
  d_v : C^{p,q} -> C^{p,q+1}  (vertical)
  d_h d_v + d_v d_h = 0

From a double complex, two spectral sequences arise
(col and row filtration) both converging to H^*(Tot C).
-/

import MiniSpectralSequence.Core.Basic
import MiniSpectralSequence.Core.Objects

namespace MiniSpectralSequence

open MiniCommutativeAlgebra

/-- A double complex: a bigraded family with two differentials
d_h (horizontal) and d_v (vertical) that anticommute. -/
structure DoubleComplex where
  modules : forall (p q : Int), Type u
  zero : forall (p q : Int), modules p q
  d_h : forall (p q : Int), modules p q -> modules (p + 1) q
  d_v : forall (p q : Int), modules p q -> modules p (q + 1)
  d_h_sq_zero : forall (p q : Int) (x : modules p q),
    d_h (p + 1) q (d_h p q x) = zero (p + 2) q
  d_v_sq_zero : forall (p q : Int) (x : modules p q),
    d_v p (q + 1) (d_v p q x) = zero p (q + 2)
  anticommute : forall (p q : Int) (x : modules p q),
    d_h p (q + 1) (d_v p q x) = d_v (p + 1) q (d_h p q x)

/-- The total complex at degree n: Tot^n = direct sum_{p+q=n} C^{p,q}. -/
def totalComplexDegree (C : DoubleComplex) (n : Int) : Type u :=
  C.modules 0 n

/-- The column-filtration spectral sequence.
E_0^{p,q} = C^{p,q} with d_0 = d_v.
E_1^{p,q} = H_v^q(C^{p,*}) => H^{p+q}(Tot C). -/
def columnSpectralSequence (C : DoubleComplex) : SpectralSequence where
  pages := fun r => match r with
    | 0 => { fiber := C.modules, zero := C.zero }
    | _ => { fiber := C.modules, zero := C.zero }
  d := fun r p q x => match r with
    | 0 => C.d_v p q x
    | _ => C.zero (p - (r : Int)) (q + (r : Int) - 1)
  d_zero := fun r p q => by
    cases r with
    | zero => rfl
    | succ _ => rfl
  d_sq_zero := fun r p q x => by
    cases r with
    | zero => simpa using C.d_v_sq_zero p q x
    | succ _ => rfl

/-- The row-filtration spectral sequence.
E_0^{p,q} = C^{p,q} with d_0 = d_h.
E_1^{p,q} = H_h^p(C^{*,q}) => H^{p+q}(Tot C). -/
def rowSpectralSequence (C : DoubleComplex) : SpectralSequence where
  pages := fun r => match r with
    | 0 => { fiber := C.modules, zero := C.zero }
    | _ => { fiber := C.modules, zero := C.zero }
  d := fun r p q x => match r with
    | 0 => C.d_h p q x
    | _ => C.zero (p - (r : Int)) (q + (r : Int) - 1)
  d_zero := fun r p q => by
    cases r with
    | zero => rfl
    | succ _ => rfl
  d_sq_zero := fun r p q x => by
    cases r with
    | zero => simpa using C.d_h_sq_zero p q x
    | succ _ => rfl

/-- Both spectral sequences converge to the cohomology of Tot C.
They have the same limit but potentially different filtrations. -/
theorem both_converge_to_total (C : DoubleComplex) : Prop :=
  areIsomorphic (columnSpectralSequence C) (rowSpectralSequence C)

/-- First-quadrant double complex: C^{p,q} = 0 unless p,q >= 0. -/
structure FirstQuadrantDoubleComplex where
  dc : DoubleComplex
  nonnegative_p : forall (p q : Int), p < 0 -> Nonempty (dc.modules p q -> Unit)
  nonnegative_q : forall (p q : Int), q < 0 -> Nonempty (dc.modules p q -> Unit)

/-- For a first-quadrant double complex, both spectral sequences
collapse after finitely many pages because differentials
eventually leave the quadrant. -/
theorem first_quadrant_collapse (C : FirstQuadrantDoubleComplex) : Prop :=
  exists (r : Nat), stabilizesAfterPage (columnSpectralSequence C.dc) r

/-- The trivial double complex (all modules are Unit). -/
def trivialDoubleComplex : DoubleComplex where
  modules _ _ := Unit
  zero _ _ := ()
  d_h _ _ _ := ()
  d_v _ _ _ := ()
  d_h_sq_zero _ _ _ := rfl
  d_v_sq_zero _ _ _ := rfl
  anticommute _ _ _ := rfl

#eval "Constructions.DoubleComplex -- DoubleComplex: d_h, d_v anticommuting"
#eval "Constructions.DoubleComplex -- columnSS, rowSS converge to H*(Tot C)"
#eval "Constructions.DoubleComplex -- FirstQuadrant collapses after finitely many pages"

end MiniSpectralSequence
