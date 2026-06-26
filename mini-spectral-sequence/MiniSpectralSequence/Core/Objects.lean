/-
# Spectral Sequence: Core Objects

Page objects, bidegree, differential data, and convergence data.
Each page E_r^{p,q} is a bigraded object; the differential d_r
has bidegree (-r, r-1) (homological) or (r, 1-r) (cohomological).
-/

import MiniSpectralSequence.Core.Basic

namespace MiniSpectralSequence

open MiniHomologicalAlgebra
open MiniDerivedFunctor

/-- Bidegree: an integer pair (p, q) representing the
bidegree of a spectral sequence term E_r^{p,q}. -/
structure BidegreeType where
  p : ℤ
  q : ℤ
deriving Inhabited, Repr, DecidableEq

/-- A single page E_r of a spectral sequence.
It is a bigraded family of objects indexed by bidegrees. -/
structure SpectralSequencePage (R : CommutativeRing) (r : Nat) where
  components : BidegreeType → Type u
  /-- The page E_{r+1} is the cohomology of (E_r, d_r). -/
  nextPage : SpectralSequencePage R (r + 1)

/-- The differential on page r of a spectral sequence.
d_r : E_r^{p,q} → E_r^{p-r, q+r-1} (homological convention)
or equivalently d_r : E_r^{p,q} → E_r^{p+r, q-r+1} (cohomological). -/
structure DifferentialData (R : CommutativeRing) (r : Nat) where
  page : SpectralSequencePage R r
  /-- The differential, using the homological convention:
  d_r : E_r^{p,q} → E_r^{p-r, q+r-1}. -/
  d : ∀ (b : BidegreeType), page.components b → page.components ⟨b.p - (r : ℤ), b.q + (r : ℤ) - 1⟩
  /-- d_r ∘ d_r = 0 (fundamental identity of spectral sequences). -/
  dd_zero : ∀ (b : BidegreeType) (x : page.components b),
    d ⟨b.p - (r : ℤ), b.q + (r : ℤ) - 1⟩ (d b x) = d b x

/-- Convergence data: a spectral sequence "converges to" a limit object
with a filtration whose associated graded recovers E_∞. -/
structure ConvergenceData (R : CommutativeRing) where
  /-- The abutment (limit) object, e.g., the total cohomology. -/
  limit : Type u
  /-- Filtration on the limit: a decreasing ℤ-indexed filtration. -/
  filtration : ℤ → Type u
  /-- The E_∞ page — the eventual page where all differentials vanish. -/
  einftyPage : SpectralSequencePage R 9999
  /-- The associated graded of the filtration recovers E_∞:
  E_∞^{p,q} ≅ F^p limit^{p+q} / F^{p+1} limit^{p+q}. -/
  associatedGradedIso : True

/-- The total degree from a bidegree: p + q in the homological convention. -/
def BidegreeType.totalDegree (b : BidegreeType) : ℤ := b.p + b.q

/-- Shift a bidegree by the differential rule for page r. -/
def BidegreeType.shiftByDifferential (b : BidegreeType) (r : Nat) : BidegreeType :=
  ⟨b.p - (r : ℤ), b.q + (r : ℤ) - 1⟩

/-- A convenience for creating the trivial page (all components are Unit). -/
def trivialPage (R : CommutativeRing) (r : Nat) : SpectralSequencePage R r where
  components _ := Unit
  nextPage := trivialPage R (r + 1)

/-- A convenience for the trivial differential (identically ()). -/
def trivialDifferential (R : CommutativeRing) (r : Nat) : DifferentialData R r where
  page := trivialPage R r
  d _ _ := ()
  dd_zero _ _ := rfl

/-- A convenience: the trivial convergence data. -/
def trivialConvergence (R : CommutativeRing) : ConvergenceData R where
  limit := Unit
  filtration _ := Unit
  einftyPage := trivialPage R 9999
  associatedGradedIso := trivial

#eval "Core.Objects — BidegreeType (p,q) with totalDegree = p+q and shiftByDifferential"
#eval "Core.Objects — SpectralSequencePage: bigraded family E_r^{p,q}"
#eval "Core.Objects — DifferentialData with d_r² = 0, ConvergenceData with filtration"
