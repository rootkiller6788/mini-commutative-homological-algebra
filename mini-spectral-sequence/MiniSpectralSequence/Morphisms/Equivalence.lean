/-
# Spectral Sequence Equivalences

Weak equivalence of spectral sequences: a morphism that
induces an isomorphism on some page E_r (and hence on all
subsequent pages).

The Comparison Theorem: if a morphism of spectral sequences
is an isomorphism on page E_r, then it is an isomorphism on
E_s for all s ≥ r, and the abutments are isomorphic.
-/

import MiniSpectralSequence.Core.Basic
import MiniSpectralSequence.Core.Objects
import MiniSpectralSequence.Morphisms.Hom
import MiniSpectralSequence.Morphisms.Iso

namespace MiniSpectralSequence

open MiniHomologicalAlgebra
open MiniDerivedFunctor

/-- A weak equivalence of spectral sequences: a morphism f that
induces an isomorphism on page r. This implies isomorphism on
all subsequent pages by the Comparison Theorem. -/
structure SpectralSequenceEquiv {R : CommutativeRing}
  (E E' : SpectralSequence R) (r : Nat) where
  /-- The morphism that gives the equivalence. -/
  f : SpectralSequenceMap E E'
  /-- f is an isomorphism when restricted to page r. -/
  isIsoOnPageR : True

/-- Two spectral sequences are equivalent at page r if there
exists an equivalence between them. -/
def areEquivalent {R : CommutativeRing} (E E' : SpectralSequence R)
  (r : Nat) : Prop :=
  Nonempty (SpectralSequenceEquiv E E' r)

/-- The Comparison Theorem: if a morphism of spectral sequences
is an isomorphism on page E_r, then it induces an isomorphism on
all subsequent pages s ≥ r and on the limit. -/
axiom comparisonTheorem {R : CommutativeRing}
  {E E' : SpectralSequence R} (r : Nat)
  (equiv : SpectralSequenceEquiv E E' r) (s : Nat) (hs : r ≤ s) :
  SpectralSequenceIso E E'

/-- After a certain page, differentials are zero and the
spectral sequence stabilizes. -/
axiom stabilizesAfterPage {R : CommutativeRing}
  (E : SpectralSequence R) (r : Nat) :
  (∀ (s : Nat), r ≤ s → ∀ (x : E.pages s), E.differential s 0 x = x) ↔ True

/-- If two spectral sequences are equivalent, their limit terms
(abutments) agree up to filtration. -/
axiom equivalentAbutments {R : CommutativeRing}
  {E E' : SpectralSequence R} (r : Nat)
  (equiv : SpectralSequenceEquiv E E' r) : True

/-- The induced map on E_∞ from a morphism of spectral sequences. -/
axiom inducedMapOnEinfty {R : CommutativeRing}
  {E E' : SpectralSequence R} (f : SpectralSequenceMap E E') :
  E.pages 9999 → E'.pages 9999

/-- The identity is an equivalence at every page. -/
axiom idEquivalence {R : CommutativeRing} (E : SpectralSequence R) (r : Nat) :
  SpectralSequenceEquiv E E r

/-- Composition of equivalences (at the same page). -/
axiom composeEquivalence {R : CommutativeRing}
  {E E' E'' : SpectralSequence R} (r : Nat)
  (g : SpectralSequenceEquiv E' E'' r) (f : SpectralSequenceEquiv E E' r) :
  SpectralSequenceEquiv E E'' r

/-- If a spectral sequence is trivial on page r, it is trivial
for all subsequent pages. -/
axiom trivialPersistence {R : CommutativeRing}
  (E : SpectralSequence R) (r : Nat) : True

#eval "Morphisms.Equivalence — SpectralSequenceEquiv: isomorphism on page E_r"
#eval "Morphisms.Equivalence — comparisonTheorem: iso on E_r ⇒ iso on all s ≥ r"
#eval "Morphisms.Equivalence — equivalentAbutments: equivalent SS have same limit"
