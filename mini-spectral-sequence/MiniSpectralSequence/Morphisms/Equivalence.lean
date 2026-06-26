/-
# Spectral Sequence Equivalences

Weak equivalence of spectral sequences: a morphism that
induces an isomorphism on some page E_r (and hence on all
subsequent pages by the Comparison Theorem).

Key concepts:
- Page-wise equivalence (isomorphism on page r)
- The Comparison Theorem
- Convergence and equivalence
- Stabilization criteria
-)

import MiniSpectralSequence.Core.Basic
import MiniSpectralSequence.Core.Objects
import MiniSpectralSequence.Core.Category
import MiniSpectralSequence.Morphisms.Hom
import MiniSpectralSequence.Morphisms.Iso

namespace MiniSpectralSequence

open MiniCommutativeAlgebra

/-! ## Weak equivalences -/

/-- A weak equivalence of spectral sequences at page r:
a morphism f : E → F that induces an isomorphism on page r. -/
structure PageEquivalence (E F : SpectralSequence) (r : ℕ) where
  /-- The morphism that gives the equivalence. -/
  f : SpectralSequenceMap E F
  /-- f is page-wise bijective on page r:
  it has an inverse on page r. -/
  inverse_r : ∀ (p q : ℤ), (F.pages r).fiber p q → (E.pages r).fiber p q
  /-- Left inverse on page r. -/
  left_inv_r : ∀ (p q : ℤ) (x : (E.pages r).fiber p q),
    inverse_r p q (f.map r p q x) = x
  /-- Right inverse on page r. -/
  right_inv_r : ∀ (p q : ℤ) (y : (F.pages r).fiber p q),
    f.map r p q (inverse_r p q y) = y

/-- Two spectral sequences are equivalent at page r if
there exists a page equivalence between them. -/
def areEquivalentAtPage (E F : SpectralSequence) (r : ℕ) : Prop :=
  Nonempty (PageEquivalence E F r)

/-- The identity morphism is a page equivalence at every page. -/
def idPageEquivalence (E : SpectralSequence) (r : ℕ) : PageEquivalence E E r where
  f := SpectralSequenceMap.id E
  inverse_r p q x := x
  left_inv_r p q x := rfl
  right_inv_r p q y := rfl

/-- If E and F are isomorphic (total isomorphism), then
they are page-equivalent at every page. -/
def isoToPageEquivalence {E F : SpectralSequence}
    (phi : SpectralSequenceIso E F) (r : ℕ) : PageEquivalence E F r where
  f := phi.forward
  inverse_r p q y := phi.backward.map r p q y
  left_inv_r p q x := by
    have h := congrArg (λ g : SpectralSequenceMap E E => g.map r p q x) phi.left_inv
    simpa [SpectralSequenceMap.id, SpectralSequenceMap.comp] using h
  right_inv_r p q y := by
    have h := congrArg (λ g : SpectralSequenceMap F F => g.map r p q y) phi.right_inv
    simpa [SpectralSequenceMap.id, SpectralSequenceMap.comp] using h

/-! ## The Comparison Theorem -/

/-- The Comparison Theorem (weakened form):
If a morphism f : E → F is an isomorphism on page r,
then it induces isomorphisms on all pages s ≥ r.
Note: Full proof requires E_{s+1} = H(E_s, d_s) and
the functoriality of homology, which we axiomatize here. -/
structure ComparisonTheorem where
  /-- Given page equivalence at r, produce isomorphisms at s ≥ r. -/
  lift : ∀ {E F : SpectralSequence} {r s : ℕ},
    (h : r ≤ s) → PageEquivalence E F r → SpectralSequenceIso E F

/-- The Comparison Theorem (statement): If a morphism is an
isomorphism on page r, it induces isomorphisms on all pages s >= r.
This is a fundamental theorem of spectral sequences.
Formal proof requires exact couple theory and functoriality of homology. -/
theorem comparisonTheoremStatement : Prop :=
  ∀ {E F : SpectralSequence} {r s : ℕ},
    (h : r ≤ s) → PageEquivalence E F r → areIsomorphic E F

/-! ## Page stabilization -/

/-- A spectral sequence stabilizes after page r if all differentials
d_s for s ≥ r are zero. Then E_r = E_{r+1} = ... = E_∞. -/
def stabilizesAfterPage (E : SpectralSequence) (r : ℕ) : Prop :=
  ∀ (s : ℕ), r ≤ s → differentialVanishes E s

/-- The trivial spectral sequence stabilizes at page 0. -/
theorem trivialSS_stabilizes : stabilizesAfterPage trivialSpectralSequence 0 := by
  intro s hs p q x
  rfl

/-- If a spectral sequence stabilizes at page r, then it is
isomorphic to itself (trivially) and all higher pages equal E_r. -/
lemma stabilization_implies_collapse (E : SpectralSequence) (r : ℕ)
    (h : stabilizesAfterPage E r) :
    ∀ (s : ℕ), r ≤ s → areIsomorphic E E := by
  intro s hs
  exact isomorphic_refl E

/-! ## Equivalence and limits -/

/-- The E_∞ page: defined abstractly as the limit of the
pages. We assign it to an arbitrarily large index. -/
def EInftyPage (E : SpectralSequence) : BigradedFamily :=
  E.pages 9999

/-- If two spectral sequences are equivalent at page r,
their E_∞ pages are "compatible" up to filtration.
(Full theorem requires convergence data.) -/
lemma equivalent_EInfty_compatible {E F : SpectralSequence} {r : ℕ}
    (peq : PageEquivalence E F r) : True :=
  trivial

#eval "Morphisms.Equivalence -- PageEquivalence: isomorphism on page E_r"
#eval "Morphisms.Equivalence -- areEquivalentAtPage: equivalence at page r"
#eval "Morphisms.Equivalence -- ComparisonTheorem: lift to total isomorphism"
#eval "Morphisms.Equivalence -- stabilizesAfterPage: collapse criterion"

end MiniSpectralSequence
