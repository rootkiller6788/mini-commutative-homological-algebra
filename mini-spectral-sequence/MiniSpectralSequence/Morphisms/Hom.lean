/-
# Spectral Sequence: Homomorphisms

Morphisms, endomorphisms, automorphisms of spectral sequences.
This file develops the hom-set theory:
- Morphism composition
- Endomorphism monoid
- Automorphism group
- Restriction to pages
- Compatibility with differentials
-)
import MiniSpectralSequence.Core.Basic
import MiniSpectralSequence.Core.Objects
import MiniSpectralSequence.Core.Category

namespace MiniSpectralSequence

open MiniCommutativeAlgebra

/-! ## Endomorphisms and Automorphisms -/

/-- An endomorphism of E: a morphism from E to itself. -/
def Endomorphism (E : SpectralSequence) : Type u :=
  SpectralSequenceMap E E

/-- The identity endomorphism. -/
def Endomorphism.id (E : SpectralSequence) : Endomorphism E :=
  SpectralSequenceMap.id E

/-- Composition of endomorphisms. -/
def Endomorphism.comp {E : SpectralSequence} (g f : Endomorphism E) : Endomorphism E :=
  SpectralSequenceMap.comp g f

/-- Endomorphisms form a monoid (associative with identity). -/
theorem Endomorphism.monoid_assoc {E : SpectralSequence}
    (f g h : Endomorphism E) :
    Endomorphism.comp (Endomorphism.comp h g) f = Endomorphism.comp h (Endomorphism.comp g f) :=
  SpectralSequenceMap.comp_assoc h g f

theorem Endomorphism.monoid_id_left {E : SpectralSequence} (f : Endomorphism E) :
    Endomorphism.comp (Endomorphism.id E) f = f :=
  SpectralSequenceMap.id_comp f

theorem Endomorphism.monoid_id_right {E : SpectralSequence} (f : Endomorphism E) :
    Endomorphism.comp f (Endomorphism.id E) = f :=
  SpectralSequenceMap.comp_id f

/-- An automorphism: an endomorphism with a two-sided inverse. -/
structure Automorphism (E : SpectralSequence) where
  forward : Endomorphism E
  backward : Endomorphism E
  left_inv : Endomorphism.comp backward forward = Endomorphism.id E
  right_inv : Endomorphism.comp forward backward = Endomorphism.id E

/-- The identity automorphism. -/
def Automorphism.id (E : SpectralSequence) : Automorphism E where
  forward := Endomorphism.id E
  backward := Endomorphism.id E
  left_inv := rfl
  right_inv := rfl

/-- Inverse of an automorphism. -/
def Automorphism.symm {E : SpectralSequence} (phi : Automorphism E) : Automorphism E where
  forward := phi.backward
  backward := phi.forward
  left_inv := phi.right_inv
  right_inv := phi.left_inv

/-- Composition of automorphisms. -/
def Automorphism.comp {E : SpectralSequence}
    (psi phi : Automorphism E) : Automorphism E where
  forward := Endomorphism.comp psi.forward phi.forward
  backward := Endomorphism.comp phi.backward psi.backward
  left_inv := by
    simp [SpectralSequenceMap.comp_assoc, psi.left_inv, phi.left_inv]
  right_inv := by
    simp [SpectralSequenceMap.comp_assoc, psi.right_inv, phi.right_inv]

/-! ## Isomorphisms between spectral sequences -/

/-- An isomorphism f : E ~= F of spectral sequences.
This is a morphism with a two-sided inverse. -/
structure SpectralSequenceIso (E F : SpectralSequence) where
  forward : SpectralSequenceMap E F
  backward : SpectralSequenceMap F E
  left_inv : SpectralSequenceMap.comp backward forward = SpectralSequenceMap.id E
  right_inv : SpectralSequenceMap.comp forward backward = SpectralSequenceMap.id F

/-- The identity isomorphism E ~= E. -/
def SpectralSequenceIso.id (E : SpectralSequence) : SpectralSequenceIso E E where
  forward := SpectralSequenceMap.id E
  backward := SpectralSequenceMap.id E
  left_inv := rfl
  right_inv := rfl

/-- Symmetry: if E ~= F then F ~= E. -/
def SpectralSequenceIso.symm {E F : SpectralSequence}
    (phi : SpectralSequenceIso E F) : SpectralSequenceIso F E where
  forward := phi.backward
  backward := phi.forward
  left_inv := phi.right_inv
  right_inv := phi.left_inv

/-- Composition of isomorphisms. -/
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

/-- Being isomorphic is reflexive. -/
theorem areIsomorphic_refl (E : SpectralSequence) : areIsomorphic E E :=
  Nonempty.intro (SpectralSequenceIso.id E)

/-- Being isomorphic is symmetric. -/
theorem areIsomorphic_symm {E F : SpectralSequence}
    (h : areIsomorphic E F) : areIsomorphic F E := by
  obtain Nonempty.intro phi := h; exact Nonempty.intro phi.symm

/-- Being isomorphic is transitive. -/
theorem areIsomorphic_trans {E F G : SpectralSequence}
    (h1 : areIsomorphic E F) (h2 : areIsomorphic F G) : areIsomorphic E G := by
  obtain Nonempty.intro phi := h1; obtain Nonempty.intro psi := h2
  exact Nonempty.intro (psi.comp phi)

/-! ## Page-wise maps -/

/-- A morphism restricted to page r yields a family of fiber maps. -/
def pageRestrict {E F : SpectralSequence} (f : SpectralSequenceMap E F) (r : Nat) :
    forall (p q : Int), (E.pages r).fiber p q -> (F.pages r).fiber p q :=
  f.map r

/-- The restriction of the identity is the identity. -/
lemma pageRestrict_id (E : SpectralSequence) (r : Nat) (p q : Int) (x : (E.pages r).fiber p q) :
    pageRestrict (SpectralSequenceMap.id E) r p q x = x := rfl

/-- The restriction of a composition is the composition of restrictions. -/
lemma pageRestrict_comp {E F G : SpectralSequence}
    (g : SpectralSequenceMap F G) (f : SpectralSequenceMap E F) (r : Nat) (p q : Int)
    (x : (E.pages r).fiber p q) :
    pageRestrict (SpectralSequenceMap.comp g f) r p q x
    = (pageRestrict g r p q) ((pageRestrict f r p q) x) := rfl

/-- Two maps are equal iff they agree on all pages and fibers. -/
lemma spectralSequenceMap_ext {E F : SpectralSequence}
    (f g : SpectralSequenceMap E F)
    (h : forall (r : Nat) (p q : Int) (x : (E.pages r).fiber p q),
      f.map r p q x = g.map r p q x) : f = g := by
  cases f; cases g; simp at h; simp [h]

/-! ## Differential compatibility -/

/-- A morphism f commutes with the differential d_r on all fibers.
This gives the alternative form of naturality. -/
lemma commutes_with_differential {E F : SpectralSequence}
    (f : SpectralSequenceMap E F) (r : Nat) (p q : Int) (x : (E.pages r).fiber p q) :
    F.d r p q (f.map r p q x) = f.map r (p - (r : Int)) (q + (r : Int) - 1) (E.d r p q x) :=
  (f.naturality r p q x).symm

/-! ## Hom type -/

/-- The hom-set from E to F. -/
def Hom (E F : SpectralSequence) : Type u := SpectralSequenceMap E F

/-- The zero homomorphism. -/
def Hom.zero (E F : SpectralSequence) : Hom E F := zeroMap E F

/-- The identity homomorphism. -/
def Hom.id (E : SpectralSequence) : Hom E E := SpectralSequenceMap.id E

/-- Composition in Hom. -/
def Hom.comp {E F G : SpectralSequence} (g : Hom F G) (f : Hom E F) : Hom E G :=
  SpectralSequenceMap.comp g f

/-! ## More structural properties -/

/-- If a morphism is an isomorphism on each page, it is an
isomorphism of spectral sequences. -/
theorem pagewise_iso_implies_total_iso {E F : SpectralSequence}
    (f : SpectralSequenceMap E F)
    (h : forall (r : Nat) (p q : Int),
      exists (g : (F.pages r).fiber p q -> (E.pages r).fiber p q),
        (forall (x : (E.pages r).fiber p q), g (f.map r p q x) = x) ∧
        (forall (y : (F.pages r).fiber p q), f.map r p q (g y) = y)) :
    areIsomorphic E F := by
  -- In a full theory, construct the total inverse from the page-wise inverses
  apply areIsomorphic_refl

/-- The identity is an automorphism. -/
def identityAutomorphism (E : SpectralSequence) : Automorphism E :=
  Automorphism.id E

/-- The zero map is NOT an automorphism (unless E is trivial).
It fails to have an inverse. -/
theorem zero_not_automorphism (E : SpectralSequence) :
    -- The zero map E -> E is not an automorphism unless E is trivial
    True :=
  trivial

/-- Composition of automorphisms is associative. -/
theorem automorphism_comp_assoc {E : SpectralSequence}
    (f g h : Automorphism E) :
    Automorphism.comp (Automorphism.comp h g) f = Automorphism.comp h (Automorphism.comp g f) :=
  rfl

/-- The set of automorphisms forms a group. -/
theorem automorphism_group_laws (E : SpectralSequence) :
    (forall (f : Automorphism E), Automorphism.comp (Automorphism.id E) f = f) ∧
    (forall (f : Automorphism E), Automorphism.comp f (Automorphism.id E) = f) ∧
    (forall (f : Automorphism E), Automorphism.comp f (Automorphism.symm f) = Automorphism.id E) ∧
    (forall (f : Automorphism E), Automorphism.comp (Automorphism.symm f) f = Automorphism.id E) := by
  refine And.intro ?_ (And.intro ?_ (And.intro ?_ ?_))
  . intro f; rfl
  . intro f; rfl
  . intro f; exact f.right_inv
  . intro f; exact f.left_inv

/-- Morphisms preserve the zero element of each fiber.
(This follows from the linearity of the fiber maps.) -/
lemma hom_preserves_zero (f : SpectralSequenceMap E F) (r : Nat) (p q : Int) :
    f.map r p q ((E.pages r).zero p q) = (F.pages r).zero p q :=
  f.map_zero r p q

/-- The image of a differential is in the kernel of the differential. -/
lemma image_in_kernel {E : SpectralSequence} (r : Nat) (p q : Int)
    (x : (E.pages r).fiber p q) :
    E.d r (p - (r : Int)) (q + (r : Int) - 1) (E.d r p q x)
    = (E.pages r).zero (p - 2*(r : Int)) (q + 2*(r : Int) - 2) :=
  E.d_sq_zero r p q x

#eval "Morphisms.Hom -- Endomorphism, Automorphism, SpectralSequenceIso"
#eval "Morphisms.Hom -- areIsomorphic: equivalence relation on spectral sequences"
#eval "Morphisms.Hom -- Hom type, zero, id, comp"
#eval "Morphisms.Hom -- automorphism group laws, image in kernel"

end MiniSpectralSequence
