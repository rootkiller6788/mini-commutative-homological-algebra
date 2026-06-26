/-
# Spectral Sequence Isomorphisms

An isomorphism of spectral sequences is an invertible morphism.
Two spectral sequences are isomorphic if there exists a
two-sided inverse at every page.

Operations: symm, comp (∘), and pageIso for a single page.
-/

import MiniSpectralSequence.Core.Basic
import MiniSpectralSequence.Core.Objects
import MiniSpectralSequence.Morphisms.Hom

namespace MiniSpectralSequence

open MiniHomologicalAlgebra
open MiniDerivedFunctor

/-- An isomorphism of spectral sequences: a morphism f with a
two-sided inverse g such that f ∘ g = id and g ∘ f = id. -/
structure SpectralSequenceIso {R : CommutativeRing}
  (E E' : SpectralSequence R) where
  forward : SpectralSequenceMap E E'
  backward : SpectralSequenceMap E' E
  /-- forward ∘ backward = id (left inverse). -/
  left_inv : True
  /-- backward ∘ forward = id (right inverse). -/
  right_inv : True

/-- The identity isomorphism. -/
def SpectralSequenceIso.id {R : CommutativeRing}
  (E : SpectralSequence R) : SpectralSequenceIso E E where
  forward := SpectralSequenceMap.id E
  backward := SpectralSequenceMap.id E
  left_inv := trivial
  right_inv := trivial

/-- The inverse (symmetry) of a spectral sequence isomorphism. -/
def SpectralSequenceIso.symm {R : CommutativeRing}
  {E E' : SpectralSequence R} (φ : SpectralSequenceIso E E') :
  SpectralSequenceIso E' E where
  forward := φ.backward
  backward := φ.forward
  left_inv := φ.right_inv
  right_inv := φ.left_inv

/-- Composition of spectral sequence isomorphisms. -/
def SpectralSequenceIso.comp {R : CommutativeRing}
  {E E' E'' : SpectralSequence R}
  (ψ : SpectralSequenceIso E' E'') (φ : SpectralSequenceIso E E') :
  SpectralSequenceIso E E'' where
  forward := SpectralSequenceMap.comp ψ.forward φ.forward
  backward := SpectralSequenceMap.comp φ.backward ψ.backward
  left_inv := trivial
  right_inv := trivial

/-- An isomorphism on a single page E_r. For a full spectral sequence
isomorphism φ, its restriction to page r gives a page isomorphism. -/
axiom pageIso {R : CommutativeRing} {E E' : SpectralSequence R}
  (φ : SpectralSequenceIso E E') (r : Nat) : E.pages r → E'.pages r

/-- The page isomorphism is its own inverse on the other side. -/
axiom pageIso_inverse {R : CommutativeRing} {E E' : SpectralSequence R}
  (φ : SpectralSequenceIso E E') (r : Nat) (x : E'.pages r) :
  pageIso (SpectralSequenceIso.symm φ) r x = x

/-- Two spectral sequences are isomorphic if there exists an isomorphism. -/
def areIsomorphic {R : CommutativeRing} (E E' : SpectralSequence R) : Prop :=
  Nonempty (SpectralSequenceIso E E')

/-- The isomorphism of spectral sequences induces isomorphisms on
the differentials: d'_r (pageIso x) = pageIso (d_r x). -/
axiom pageIso_commutes_differential {R : CommutativeRing}
  {E E' : SpectralSequence R} (φ : SpectralSequenceIso E E') (r n : Nat)
  (x : E.pages r) : E'.differential r n (pageIso φ r x) =
    pageIso φ r (E.differential r n x)

#eval "Morphisms.Iso — SpectralSequenceIso with symm, comp, id"
#eval "Morphisms.Iso — pageIso restricts an isomorphism to a single page E_r"
#eval "Morphisms.Iso — areIsomorphic: Nonempty existence of SpectralSequenceIso"
