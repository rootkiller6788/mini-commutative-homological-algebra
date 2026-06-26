/-
# Spectral Sequence: Category Structure

The category of spectral sequences: objects are spectral sequences,
morphisms are families of maps f_r : E_r → F_r commuting with
differentials.

We prove that this forms a category: identity, composition,
associativity, and identity laws.
-/

import MiniSpectralSequence.Core.Basic
import MiniSpectralSequence.Core.Laws

namespace MiniSpectralSequence

open MiniCommutativeAlgebra

/-! ## Category of spectral sequences -/

/-- A morphism f : E → F of spectral sequences.
For each page r and bidegree (p,q), f_r^{p,q} : E_r^{p,q} → F_r^{p,q}
commutes with the differentials:
  f_r ∘ d_r^E = d_r^F ∘ f_r,
and maps zero to zero (homomorphism of abelian group objects). -/
structure SpectralSequenceMap (E F : SpectralSequence) where
  /-- The r-th page map f_r : E_r → F_r. -/
  map : ∀ (r : ℕ) (p q : ℤ), (E.pages r).fiber p q → (F.pages r).fiber p q
  /-- f preserves zero. -/
  map_zero : ∀ (r : ℕ) (p q : ℤ),
    map r p q ((E.pages r).zero p q) = (F.pages r).zero p q
  /-- Naturality: f commutes with differentials. -/
  naturality : ∀ (r : ℕ) (p q : ℤ) (x : (E.pages r).fiber p q),
    map r (p - (r : ℤ)) (q + (r : ℤ) - 1) (E.d r p q x)
    = F.d r p q (map r p q x)

/-- The identity morphism id_E : E → E. -/
def SpectralSequenceMap.id (E : SpectralSequence) : SpectralSequenceMap E E where
  map _ _ _ x := x
  map_zero _ _ _ := rfl
  naturality _ _ _ _ := rfl

/-- Composition g ∘ f : E → G of f : E → F and g : F → G. -/
def SpectralSequenceMap.comp {E F G : SpectralSequence}
    (g : SpectralSequenceMap F G) (f : SpectralSequenceMap E F) :
    SpectralSequenceMap E G where
  map r p q x := g.map r p q (f.map r p q x)
  map_zero r p q := by
    rw [f.map_zero r p q, g.map_zero r p q]
  naturality r p q x := by
    calc
      g.map r (p - (r : ℤ)) (q + (r : ℤ) - 1)
          (f.map r (p - (r : ℤ)) (q + (r : ℤ) - 1) (E.d r p q x))
          = g.map r (p - (r : ℤ)) (q + (r : ℤ) - 1)
              (F.d r p q (f.map r p q x)) := by
        rw [f.naturality r p q x]
      _ = G.d r p q (g.map r p q (f.map r p q x)) :=
        g.naturality r p q (f.map r p q x)

/-- Composition is associative. -/
theorem SpectralSequenceMap.comp_assoc {E F G H : SpectralSequence}
    (h : SpectralSequenceMap G H) (g : SpectralSequenceMap F G)
    (f : SpectralSequenceMap E F) :
    SpectralSequenceMap.comp (SpectralSequenceMap.comp h g) f
    = SpectralSequenceMap.comp h (SpectralSequenceMap.comp g f) :=
  rfl

/-- Identity is left unit for composition. -/
theorem SpectralSequenceMap.id_comp {E F : SpectralSequence}
    (f : SpectralSequenceMap E F) :
    SpectralSequenceMap.comp (SpectralSequenceMap.id F) f = f :=
  rfl

/-- Identity is right unit for composition. -/
theorem SpectralSequenceMap.comp_id {E F : SpectralSequence}
    (f : SpectralSequenceMap E F) :
    SpectralSequenceMap.comp f (SpectralSequenceMap.id E) = f :=
  rfl

/-! ## Constant morphisms -/

/-- The zero morphism 0 : E → F that maps every fiber element to zero. -/
def zeroMap (E F : SpectralSequence) : SpectralSequenceMap E F where
  map r p q _ := (F.pages r).zero p q
  map_zero r p q := rfl
  naturality r p q x := by
    simp [F.d_zero r p q, F.d_zero r (p - (r : ℤ)) (q + (r : ℤ) - 1)]

/-- The zero morphism composed with any morphism is zero. -/
theorem zeroMap_comp {E F G : SpectralSequence} (f : SpectralSequenceMap F G) :
    SpectralSequenceMap.comp f (zeroMap E F) = zeroMap E G :=
  rfl

/-- Any morphism composed with zero is zero. -/
theorem comp_zeroMap {E F G : SpectralSequence} (f : SpectralSequenceMap E F) :
    SpectralSequenceMap.comp (zeroMap F G) f = zeroMap E G :=
  rfl

/-! ## Page-wise maps -/

/-- A morphism is determined by its action on a specific page r. -/
lemma morphism_eq_on_pages {E F : SpectralSequence}
    (f g : SpectralSequenceMap E F) (h : ∀ r p q x, f.map r p q x = g.map r p q x) :
    f = g := by
  cases f; cases g; simp [h]

/-- Restrict a morphism to page r. -/
def SpectralSequenceMap.restrict {E F : SpectralSequence}
    (f : SpectralSequenceMap E F) (r : ℕ) : ∀ (p q : ℤ),
    (E.pages r).fiber p q → (F.pages r).fiber p q :=
  f.map r

/-- Restriction commutes with the differential. -/
lemma restrict_naturality {E F : SpectralSequence}
    (f : SpectralSequenceMap E F) (r : ℕ) (p q : ℤ)
    (x : (E.pages r).fiber p q) :
    f.restrict r (p - (r : ℤ)) (q + (r : ℤ) - 1) (E.d r p q x)
    = F.d r p q (f.restrict r p q x) :=
  f.naturality r p q x

/-! ## Category structure (typeclass-free) -/

/-- Objects of the category SS. -/
def SSCat : Type (u+1) := SpectralSequence

/-- Morphisms of the category SS. -/
def SSHom (E F : SSCat) : Type u := SpectralSequenceMap E F

/-- Identity in SS. -/
def SSId (E : SSCat) : SSHom E E := SpectralSequenceMap.id E

/-- Composition in SS. -/
def SSComp {E F G : SSCat} (g : SSHom F G) (f : SSHom E F) : SSHom E G :=
  SpectralSequenceMap.comp g f

/-- The category axioms hold. -/
theorem SSCat_category :
    (∀ {E F G H : SSCat} (h : SSHom G H) (g : SSHom F G) (f : SSHom E F),
      SSComp (SSComp h g) f = SSComp h (SSComp g f)) ∧
    (∀ {E F : SSCat} (f : SSHom E F), SSComp (SSId F) f = f) ∧
    (∀ {E F : SSCat} (f : SSHom E F), SSComp f (SSId E) = f) := by
  refine ⟨?_, ?_, ?_⟩
  · intro E F G H h g f; exact SpectralSequenceMap.comp_assoc h g f
  · intro E F f; exact SpectralSequenceMap.id_comp f
  · intro E F f; exact SpectralSequenceMap.comp_id f

#eval "Core.Category — SpectralSequenceMap: morphisms of spectral sequences"
#eval "Core.Category — id, comp, comp_assoc, id_comp, comp_id"
#eval "Core.Category — zeroMap: constant zero morphism"
#eval "Core.Category — SSCat, SSHom, SSId, SSComp: category structure"

end MiniSpectralSequence
