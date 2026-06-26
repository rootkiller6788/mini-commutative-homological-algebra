/-
# Spectral Sequence Isomorphisms

Isomorphisms of spectral sequences, the isomorphism relation,
and structural properties of invertible morphisms.

An isomorphism is a morphism f : E → F with a two-sided inverse
g : F → E such that g ∘ f = id_E and f ∘ g = id_F.
-/

import MiniSpectralSequence.Core.Basic
import MiniSpectralSequence.Core.Objects
import MiniSpectralSequence.Core.Category
import MiniSpectralSequence.Morphisms.Hom

namespace MiniSpectralSequence

open MiniCommutativeAlgebra

/-! ## Isomorphism structure -/

/-- An isomorphism of spectral sequences: a morphism f with a
two-sided inverse g such that f ∘ g = id and g ∘ f = id. -/
structure SpectralSequenceIso (E F : SpectralSequence) where
  forward : SpectralSequenceMap E F
  backward : SpectralSequenceMap F E
  left_inv : SpectralSequenceMap.comp backward forward = SpectralSequenceMap.id E
  right_inv : SpectralSequenceMap.comp forward backward = SpectralSequenceMap.id F

/-- The identity isomorphism id : E ≅ E. -/
def SpectralSequenceIso.id (E : SpectralSequence) : SpectralSequenceIso E E where
  forward := SpectralSequenceMap.id E
  backward := SpectralSequenceMap.id E
  left_inv := rfl
  right_inv := rfl

/-- The inverse (symmetry) of an isomorphism: if E ≅ F then F ≅ E. -/
def SpectralSequenceIso.symm {E F : SpectralSequence}
    (phi : SpectralSequenceIso E F) : SpectralSequenceIso F E where
  forward := phi.backward
  backward := phi.forward
  left_inv := phi.right_inv
  right_inv := phi.left_inv

/-- Composition of isomorphisms: E ≅ F and F ≅ G imply E ≅ G. -/
def SpectralSequenceIso.comp {E F G : SpectralSequence}
    (psi : SpectralSequenceIso F G) (phi : SpectralSequenceIso E F) :
    SpectralSequenceIso E G where
  forward := SpectralSequenceMap.comp psi.forward phi.forward
  backward := SpectralSequenceMap.comp phi.backward psi.backward
  left_inv := by
    simp [SpectralSequenceMap.comp_assoc, psi.left_inv, phi.left_inv]
  right_inv := by
    simp [SpectralSequenceMap.comp_assoc, psi.right_inv, phi.right_inv]

/-- Two spectral sequences are isomorphic if there exists an isomorphism. -/
def areIsomorphic (E F : SpectralSequence) : Prop :=
  Nonempty (SpectralSequenceIso E F)

/-- Isomorphic is an equivalence relation: reflexivity. -/
theorem isomorphic_refl (E : SpectralSequence) : areIsomorphic E E :=
  Nonempty.intro (SpectralSequenceIso.id E)

/-- Isomorphic is an equivalence relation: symmetry. -/
theorem isomorphic_symm {E F : SpectralSequence}
    (h : areIsomorphic E F) : areIsomorphic F E := by
  obtain ⟨phi⟩ := h; exact ⟨phi.symm⟩

/-- Isomorphic is an equivalence relation: transitivity. -/
theorem isomorphic_trans {E F G : SpectralSequence}
    (h1 : areIsomorphic E F) (h2 : areIsomorphic F G) : areIsomorphic E G := by
  obtain ⟨phi⟩ := h1; obtain ⟨psi⟩ := h2; exact ⟨psi.comp phi⟩

/-- The isomorphism class of a spectral sequence. -/
def isomorphismClass (E : SpectralSequence) : Set SpectralSequence :=
  λ F => areIsomorphic E F

/-! ## Induced isomorphisms on pages -/

/-- An isomorphism of spectral sequences induces a family of
fiber-wise isomorphisms on each page. -/
def pageIsoFromTotal {E F : SpectralSequence}
    (phi : SpectralSequenceIso E F) (r : ℕ) (p q : ℤ) :
    (E.pages r).fiber p q → (F.pages r).fiber p q :=
  phi.forward.map r p q

/-- The inverse of the induced page isomorphism. -/
def pageIsoFromTotal_inv {E F : SpectralSequence}
    (phi : SpectralSequenceIso E F) (r : ℕ) (p q : ℤ) :
    (F.pages r).fiber p q → (E.pages r).fiber p q :=
  phi.backward.map r p q

/-- The induced page maps are inverses (left). -/
theorem pageIso_left_inv {E F : SpectralSequence}
    (phi : SpectralSequenceIso E F) (r : ℕ) (p q : ℤ)
    (x : (E.pages r).fiber p q) :
    pageIsoFromTotal_inv phi r p q (pageIsoFromTotal phi r p q x) = x := by
  have h := congrArg (λ f : SpectralSequenceMap E E => f.map r p q x) phi.left_inv
  simpa [pageIsoFromTotal, pageIsoFromTotal_inv,
    SpectralSequenceMap.id, SpectralSequenceMap.comp] using h

/-- The induced page maps are inverses (right). -/
theorem pageIso_right_inv {E F : SpectralSequence}
    (phi : SpectralSequenceIso E F) (r : ℕ) (p q : ℤ)
    (y : (F.pages r).fiber p q) :
    pageIsoFromTotal phi r p q (pageIsoFromTotal_inv phi r p q y) = y := by
  have h := congrArg (λ f : SpectralSequenceMap F F => f.map r p q y) phi.right_inv
  simpa [pageIsoFromTotal, pageIsoFromTotal_inv,
    SpectralSequenceMap.id, SpectralSequenceMap.comp] using h

/-- The induced page maps commute with differentials. -/
theorem pageIso_commutes_diff {E F : SpectralSequence}
    (phi : SpectralSequenceIso E F) (r : ℕ) (p q : ℤ)
    (x : (E.pages r).fiber p q) :
    pageIsoFromTotal phi r (p - (r : ℤ)) (q + (r : ℤ) - 1) (E.d r p q x)
    = F.d r p q (pageIsoFromTotal phi r p q x) :=
  phi.forward.naturality r p q x

/-! ## Induced page isomorphisms preserve zero -/

/-- The induced page map sends the zero element to the zero element. -/
theorem pageIso_zero {E F : SpectralSequence}
    (phi : SpectralSequenceIso E F) (r : ℕ) (p q : ℤ) :
    pageIsoFromTotal phi r p q ((E.pages r).zero p q)
    = (F.pages r).zero p q :=
  phi.forward.map_zero r p q

/-- The inverse induced page map sends zero to zero. -/
theorem pageIso_inv_zero {E F : SpectralSequence}
    (phi : SpectralSequenceIso E F) (r : ℕ) (p q : ℤ) :
    pageIsoFromTotal_inv phi r p q ((F.pages r).zero p q)
    = (E.pages r).zero p q :=
  phi.backward.map_zero r p q

/-! ## Trivial isomorphism -/

/-- The trivial spectral sequence is isomorphic to itself. -/
def trivialSSIso : SpectralSequenceIso trivialSpectralSequence trivialSpectralSequence :=
  SpectralSequenceIso.id trivialSpectralSequence

/-- The trivial isomorphism class contains the trivial spectral sequence. -/
lemma trivial_in_own_class : isomorphismClass trivialSpectralSequence trivialSpectralSequence :=
  isomorphic_refl trivialSpectralSequence

#eval "Morphisms.Iso -- SpectralSequenceIso with symm, comp, id"
#eval "Morphisms.Iso -- areIsomorphic: equivalence relation"
#eval "Morphisms.Iso -- pageIsoFromTotal: induced fiber-wise isomorphisms"

end MiniSpectralSequence
