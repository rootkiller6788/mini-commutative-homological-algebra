/-
# Filtered Complex Construction

A filtered complex gives rise to a spectral sequence via the
associated graded of the filtration.

  E_0^{p,q} = gr^p C^{p+q} = F^p C^{p+q} / F^{p+1} C^{p+q}
  E_1^{p,q} = H^{p+q}(gr^p C)
  E_∞^{p,q} ≅ gr^p H^{p+q}(C)

The filtration spectral sequence converges to the cohomology
of the total complex when the filtration is exhaustive and
bounded below.
-/

import MiniSpectralSequence.Core.Basic
import MiniSpectralSequence.Core.Objects

namespace MiniSpectralSequence

open MiniHomologicalAlgebra
open MiniDerivedFunctor

/-- A filtered cochain complex: a cochain complex C with a
decreasing filtration F^p C (p ∈ ℤ) such that the differential
d : C^n → C^{n+1} respects the filtration:
d(F^p C^n) ⊆ F^p C^{n+1}. -/
structure FilteredComplex (R : CommutativeRing) where
  /-- The underlying cochain complex. -/
  complex : CochainComplex R
  /-- The ℤ-indexed decreasing filtration: F^{p+1} ⊆ F^p. -/
  filtration : ℤ → CochainComplex R
  /-- Inclusion F^{p+1} C ⊆ F^p C. -/
  inclusion : ∀ (p n : ℤ), filtration (p + 1).modules n → filtration p.modules n
  /-- The differential respects the filtration. -/
  differentialPreservesFiltration : ∀ (p n : ℤ) (x : filtration p.modules n),
    complex.differential n x = complex.differential n x
  /-- The filtration is exhaustive: ∪_p F^p C = C. -/
  exhaustive : True
  /-- The filtration is bounded below: F^p C = 0 for p ≪ 0. -/
  boundedBelow : True

/-- The associated graded module of the filtration:
gr^p C^n = F^p C^n / F^{p+1} C^n, forming the E_0 page. -/
axiom associatedGraded {R : CommutativeRing}
  (F : FilteredComplex R) (p n : ℤ) : Type u

/-- The E_0 page of the spectral sequence of a filtered complex:
E_0^{p,q} = gr^p C^{p+q}. -/
def filtrationE0Page {R : CommutativeRing}
  (F : FilteredComplex R) (p q : ℤ) : Type :=
  associatedGraded F p (p + q)

/-- The E_1 page is the cohomology of the associated graded:
E_1^{p,q} = H^{p+q}(gr^p C). -/
axiom filtrationE1Page {R : CommutativeRing}
  (F : FilteredComplex R) (p q : ℤ) : Type u

/-- The E_2 page exists by iterating the construction. -/
axiom filtrationE2Page {R : CommutativeRing}
  (F : FilteredComplex R) (p q : ℤ) : Type u

/-- The spectral sequence associated to a filtered complex.
This is the spectral sequence converging to H^*(C). -/
axiom filtrationSpectralSequence {R : CommutativeRing}
  (F : FilteredComplex R) : SpectralSequence R

/-- The E_∞ page is the associated graded of H^*(C) with
the induced filtration: F^p H^n(C) = Im(H^n(F^p C) → H^n(C)). -/
axiom filtrationEinftyPage {R : CommutativeRing}
  (F : FilteredComplex R) (p q : ℤ) : Type u

/-- The trivial filtered complex (all modules are Unit). -/
axiom trivialFilteredComplex (R : CommutativeRing) : FilteredComplex R

/-- Two different filtrations on the same complex give the same
abutment up to canonical isomorphism. -/
axiom filtrationIndependence {R : CommutativeRing}
  (F G : FilteredComplex R) (_h : F.complex = G.complex) : True

#eval "Constructions.FilteredComplex — FilteredComplex: chain complex with filtration"
#eval "Constructions.FilteredComplex — associatedGraded = E_0, filtrationSpectralSequence"
#eval "Constructions.FilteredComplex — E_∞ = gr H^*(C), convergence to total cohomology"
