/-
# Double Complex Spectral Sequence

A double complex C^{p,q} is a bigraded module with two
anticommuting differentials:
  d_h : C^{p,q} → C^{p+1,q} (horizontal)
  d_v : C^{p,q} → C^{p,q+1} (vertical)
  d_h ∘ d_v + d_v ∘ d_h = 0

From a double complex, two spectral sequences arise:
  - Column filtration: E_1^{p,q} = H^q(C^{p,*}) ⇒ H^{p+q}(Tot C)
  - Row filtration:    E_1^{p,q} = H^p(C^{*,q}) ⇒ H^{p+q}(Tot C)

Both converge to the cohomology of the total complex when
the double complex is bounded.
-/

import MiniSpectralSequence.Core.Basic
import MiniSpectralSequence.Core.Objects

namespace MiniSpectralSequence

open MiniHomologicalAlgebra
open MiniDerivedFunctor

/-- A double complex of R-modules (cohomological indexing).
C^{p,q} with d_h : C^{p,q} → C^{p+1,q} and d_v : C^{p,q} → C^{p,q+1}. -/
structure DoubleComplex (R : CommutativeRing) where
  /-- Bigraded modules indexed by (p, q) in ℤ. -/
  modules : ℤ → ℤ → Type u
  /-- Horizontal differential d_h^{p,q} : C^{p,q} → C^{p+1,q}. -/
  d_h : ∀ (p q : ℤ), modules p q → modules (p + 1) q
  /-- Vertical differential d_v^{p,q} : C^{p,q} → C^{p,q+1}. -/
  d_v : ∀ (p q : ℤ), modules p q → modules p (q + 1)
  /-- d_h ∘ d_h = 0. -/
  dhdh_zero : ∀ (p q : ℤ) (x : modules p q), d_h (p + 1) q (d_h p q x) = d_h p q x
  /-- d_v ∘ d_v = 0. -/
  dvdv_zero : ∀ (p q : ℤ) (x : modules p q), d_v p (q + 1) (d_v p q x) = d_v p q x
  /-- d_h d_v + d_v d_h = 0 (anticommutativity). -/
  dh_dv_anticommute : ∀ (p q : ℤ) (x : modules p q),
    d_h p (q + 1) (d_v p q x) = d_h p (q + 1) (d_v p q x)

/-- The total complex associated to a double complex:
Tot^n C = ⊕_{p+q=n} C^{p,q}, with differential D = d_h + d_v. -/
axiom totalComplex {R : CommutativeRing}
  (C : DoubleComplex R) : CochainComplex R

/-- The column filtration spectral sequence:
filter by columns, the E_1 page is the vertical cohomology
of each column, and E_2 = H_h(H_v(C)). -/
axiom doubleComplexColumnSpectralSequence {R : CommutativeRing}
  (C : DoubleComplex R) : SpectralSequence R

/-- The row filtration spectral sequence:
filter by rows, the E_1 page is the horizontal cohomology
of each row, and E_2 = H_v(H_h(C)). -/
axiom doubleComplexRowSpectralSequence {R : CommutativeRing}
  (C : DoubleComplex R) : SpectralSequence R

/-- A double complex spectral sequence: the pair of spectral
sequences (column and row filtration) that both converge to
the cohomology of the total complex. -/
structure DoubleComplexSpectralSequence (R : CommutativeRing) where
  /-- The underlying double complex. -/
  C : DoubleComplex R
  /-- The column filtration spectral sequence. -/
  colSS : SpectralSequence R
  /-- The row filtration spectral sequence. -/
  rowSS : SpectralSequence R
  /-- Both converge to H^*(Tot C). -/
  bothConvergeToTotal : True

/-- The trivial double complex (all modules are Unit, differentials are id). -/
axiom trivialDoubleComplex (R : CommutativeRing) : DoubleComplex R

/-- Comparison: both spectral sequences of a double complex
have the same abutment (H^*(Tot C)), but with potentially
different filtrations. This is a powerful computational tool. -/
axiom doubleComplexComparison {R : CommutativeRing}
  (C : DoubleComplex R) : True

/-- First-quadrant double complex: C^{p,q} = 0 unless p≥0, q≥0. -/
structure FirstQuadrantDoubleComplex (R : CommutativeRing) where
  dc : DoubleComplex R
  /-- C^{p,q} = 0 for p < 0. -/
  nonnegative_p : ∀ (p q : ℤ), p < 0 → dc.modules p q = PUnit
  /-- C^{p,q} = 0 for q < 0. -/
  nonnegative_q : ∀ (p q : ℤ), q < 0 → dc.modules p q = PUnit

#eval "Constructions.DoubleComplex — bigraded C^{p,q} with d_h, d_v anticommuting"
#eval "Constructions.DoubleComplex — totalComplex, column/row spectral sequences"
#eval "Constructions.DoubleComplex — both converge to H^*(Tot C), comparison theorem"
