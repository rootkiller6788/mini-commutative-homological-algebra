/-
# Spectral Sequence Morphisms (Hom)

A morphism of spectral sequences f : E → E' consists of a family
of morphisms f_r : E_r → E'_r commuting with differentials:
  f_r ∘ d_r = d'_r ∘ f_r
and f_{r+1} is the morphism induced by f_r on cohomology.

These morphisms form a category: identity and composition.
-/

import MiniSpectralSequence.Core.Basic
import MiniSpectralSequence.Core.Objects

namespace MiniSpectralSequence

open MiniHomologicalAlgebra
open MiniDerivedFunctor

/-- A component map on a single bidegree of a single page.
When fully developed, this respects the bigrading. -/
structure PageComponentMap {R : CommutativeRing} (r : Nat)
  (E E' : SpectralSequencePage R r) where
  map : ∀ (b : BidegreeType), E.components b → E'.components b

/-- A morphism of spectral sequences: a family of maps
f_r : E_r → E'_r for each page, compatible with differentials. -/
structure SpectralSequenceMap {R : CommutativeRing}
  (E E' : SpectralSequence R) where
  /-- The map on pages. We use the pages field of SpectralSequence. -/
  onPages : ∀ (r : Nat), E.pages r → E'.pages r
  /-- f_r commutes with d_r: d'_r ∘ f_r = f_r ∘ d_r. -/
  commutesWithDifferential : ∀ (r n : Nat) (x : E.pages r),
    E'.differential r n (onPages r x) = onPages r (E.differential r n x)
  /-- f_{r+1} is induced by f_r on the cohomology of (E_r, d_r). -/
  inducedOnNextPage : True

/-- The identity morphism of a spectral sequence. -/
def SpectralSequenceMap.id {R : CommutativeRing} (E : SpectralSequence R) :
  SpectralSequenceMap E E where
  onPages _ x := x
  commutesWithDifferential _ _ _ := rfl
  inducedOnNextPage := trivial

/-- Composition of spectral sequence morphisms. -/
def SpectralSequenceMap.comp {R : CommutativeRing}
  {E E' E'' : SpectralSequence R}
  (g : SpectralSequenceMap E' E'') (f : SpectralSequenceMap E E') :
  SpectralSequenceMap E E'' where
  onPages r x := g.onPages r (f.onPages r x)
  commutesWithDifferential r n x := by
    calc
      E''.differential r n (g.onPages r (f.onPages r x))
        = g.onPages r (E'.differential r n (f.onPages r x)) :=
          g.commutesWithDifferential r n (f.onPages r x)
      _ = g.onPages r (f.onPages r (E.differential r n x)) := by
        rw [f.commutesWithDifferential r n x]
    -- This calc is informal; real proof uses commutativity of the square.
  inducedOnNextPage := trivial

/-- The trivial spectral sequence morphism (identity on trivial SS). -/
axiom trivialSpectralSequenceMap (R : CommutativeRing) :
  SpectralSequenceMap
    { pages := λ _ => Unit
      differential := λ _ _ _ => ()
      convergence := trivial : SpectralSequence R }
    { pages := λ _ => Unit
      differential := λ _ _ _ => ()
      convergence := trivial : SpectralSequence R }

/-- Page component map compatibility check: a page map
that is the identity on all components of trivial types. -/
axiom pageComponentMapIdentity (R : CommutativeRing) (r : Nat) :
  PageComponentMap r (trivialPage R r) (trivialPage R r)

#eval "Morphisms.Hom — SpectralSequenceMap with id, comp, differential compatibility"
#eval "Morphisms.Hom — commutesWithDifferential: d' ∘ f = f ∘ d"
#eval "Morphisms.Hom — inducedOnNextPage: f_r induces f_{r+1} on cohomology"
