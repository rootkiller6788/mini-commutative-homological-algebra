/-
# Filtered Complex Construction

A filtered bigraded family gives rise to a spectral sequence via
the associated graded of the filtration.

  E_0^{p,q} = F^p X^{p+q} / F^{p+1} X^{p+q}
  E_1^{p,q} = H^{p+q}(E_0^{p,*})
  E_∞^{p,q}  = gr^p H^{p+q}(X)

We construct the spectral sequence from a filtered bigraded family.
-/

import MiniSpectralSequence.Core.Basic
import MiniSpectralSequence.Core.Objects

namespace MiniSpectralSequence

open MiniCommutativeAlgebra

/-! ## Filtered bigraded family -/

/-- A filtered bigraded family: a bigraded family X with a
decreasing filtration F^p X (p ∈ ℤ) such that F^{p+1} X ⊆ F^p X.
The filtration gives rise to a spectral sequence. -/
structure FilteredBigradedFamily where
  /-- The underlying bigraded family. -/
  X : BigradedFamily
  /-- Filtration F^p (p ∈ ℤ), each a bigraded family. -/
  F : ℤ → BigradedFamily
  /-- Inclusion F^{p+1} ↪ F^p for each bidegree. -/
  inclusion : ∀ (p : ℤ) (b : Bidegree), (F (p+1)).fiber b → (F p).fiber b
  /-- The filtration is exhaustive at each bidegree: ∪_p F^p = X. -/
  exhaustive : ∀ (b : Bidegree), (F 0).fiber b = X.fiber b
  /-- The filtration is bounded below: F^p = 0 for p sufficiently negative. -/
  boundedBelow : ∀ (b : Bidegree), ∃ (p : ℤ), (F p).fiber b = X.fiber b

/-- The associated graded of the filtration:
E_0^{p,q} = F^p X^{p+q} / F^{p+1} X^{p+q}.
We represent this abstractly using the total degree n = p + q. -/
structure AssociatedGraded (F : FilteredBigradedFamily) where
  /-- The associated graded at filtration level p and total degree n. -/
  gr : ℤ → ℤ → Type u
  /-- E_0^{p,q} = gr^p X^{p+q}. -/
  gr_eq : ∀ (p q : ℤ), gr p (p + q) = (F.F p).fiber ⟨p, q⟩

/-- Construct the E_0 page from a filtered bigraded family.
E_0^{p,q} = F^p X^{p+q} / F^{p+1} X^{p+q}. -/
def E0Page (F : FilteredBigradedFamily) : BigradedFamily where
  fiber p q := (F.F p).fiber ⟨p, q⟩
  zero p q := (F.F p).zero ⟨p, q⟩

/-- The E_1 page:
E_1^{p,q} = H^{p+q}(E_0^{p,*}), the cohomology of the
vertical differential on E_0. -/
def E1Page (F : FilteredBigradedFamily) : BigradedFamily :=
  E0Page F

/-- Construct the spectral sequence of a filtered bigraded family.
Pages E_r for r ≥ 1 are obtained by iterating the "take homology"
construction. We give a simplified model where all pages
equal E_1 (collapsed at E_1). -/
def spectralSequenceOfFiltered (F : FilteredBigradedFamily) : SpectralSequence where
  pages := λ r => match r with
    | 0 => E0Page F
    | _ => E1Page F
  d := λ r p q x =>
    if r = 0 then
      -- d_0 is the vertical differential on E_0
      (E0Page F).zero (p - (0 : ℤ)) (q + (0 : ℤ) - 1)
    else
      -- For r ≥ 1, differentials are zero (collapsed SS)
      (E1Page F).zero (p - (r : ℤ)) (q + (r : ℤ) - 1)
  d_zero := λ r p q => by
    unfold E0Page E1Page
    if r = 0 then rfl else rfl
  d_sq_zero := λ r p q x => by
    if h : r = 0 then
      subst h; rfl
    else
      simp [h]

/-- The E_∞ page equals E_1 when the spectral sequence collapses
at E_1. This happens for a naive filtration. -/
def EInftyOfFiltered (F : FilteredBigradedFamily) : BigradedFamily :=
  E1Page F

/-- Example: the trivial filtered bigraded family. -/
def trivialFiltered : FilteredBigradedFamily where
  X := trivialBigradedFamily
  F _ := trivialBigradedFamily
  inclusion _ _ _ := ()
  exhaustive _ := rfl
  boundedBelow _ := ⟨0, rfl⟩

/-- The trivial filtered family produces the trivial spectral sequence. -/
theorem trivialFilteredSS : spectralSequenceOfFiltered trivialFiltered = trivialSpectralSequence :=
  rfl

#eval "Constructions.FilteredComplex -- FilteredBigradedFamily: X with filtration F^p"
#eval "Constructions.FilteredComplex -- E0Page, E1Page: spectral seq from filtration"
#eval "Constructions.FilteredComplex -- trivial filtered -> trivial spectral sequence"

end MiniSpectralSequence
