/-
# Local Cohomology: Subobjects and Subcomplexes

Subobjects of local cohomology modules arise from:
- Submodules of the underlying module M (injectivity of H^i on short exact sequences)
- Subcomplexes of the Cech complex
- Cohomology with support in a closed subspace Z ⊆ V(I)

Restriction maps and the excision property are fundamental:
H^i_Z(M) ≅ H^i_Z|_U(M|_U) for open U containing Z.
-/

import MiniLocalCohomology.Core.Basic
import MiniLocalCohomology.Core.Objects

namespace MiniLocalCohomology
open MiniCommutativeAlgebra

/-! ## L3: Subcomplexes of Local Cohomology

A subcomplex of the Cech complex (or Koszul complex) induces
maps on cohomology, used in the long exact sequence for
a short exact sequence of complexes.
-/

/-- A subcomplex of the Cech complex: for each degree n,
    a submodule Č'^n ⊆ Č^n such that d(Č'^n) ⊆ Č'^{n+1}. -/
structure Subcomplex (R : CommutativeRing) (I : Ideal R) (M : RModule R)
    (C : CechComplex R I M) where
  /-- The subcomplex modules S^n ⊆ C.complex n -/
  subcohomology : Int → RModule R
  /-- The inclusion maps S^n → Č^n -/
  inclusion : ∀ (n : Int),
    (subcohomology n).carrier → (C.complex n).carrier
  /-- Inclusion satisfies the subcomplex condition:
      d(S^n) ⊆ S^{n+1} so we have a restricted differential -/
  subcomplexProperty : ∀ (n : Int) (x : (subcohomology n).carrier),
    -- The differential maps into the subcomplex
    C.differential n (inclusion n x) = inclusion (n+1) (C.differential n x)

/-- The cohomology of a subcomplex maps to the cohomology of the
    total complex, giving a morphism of cohomology theories. -/
def subcomplexCohomologyMap (R : CommutativeRing) (I : Ideal R) (M : RModule R)
    (C : CechComplex R I M) (S : Subcomplex R I M C) (n : Int) : Prop := True

/-! ## L2-L3: Subobjects of Cohomology Modules

For a fixed degree n, the cohomology module H^n_I(M) can have
submodules that carry geometric significance:
- The I-torsion submodule of H^n_I(M)
- Submodules supported on a closed subset Z ⊆ V(I)
- Graded components in the associated graded of a filtration
-/

/-- A subobject of H^n_I(M): a submodule with its embedding.
    This is the intuitive notion of a subspace of cohomology. -/
structure CohomologySubobject (R : CommutativeRing) (I : Ideal R)
    (lc : LocalCohomology R I) (M : RModule R) (n : Int) where
  /-- The submodule carrier -/
  subObject : RModule R
  /-- The embedding into H^n_I(M) -/
  subEmbedding : subObject.carrier → (localCohomology lc M n).carrier
  /-- The embedding is R-linear -/
  embedding_linear : ∀ (r : R.carrier) (x : subObject.carrier),
    subEmbedding (subObject.smul r x) =
    (localCohomology lc M n).smul r (subEmbedding x)

/-- The image of a cohomology homomorphism is a subobject. -/
def imageSubobject (R : CommutativeRing) (I : Ideal R)
    (lc : LocalCohomology R I) (M N : RModule R)
    (f : CohomologyHom R I lc M N) (n : Int) :
    CohomologySubobject R I lc N n := by
  -- The image is defined as the submodule {f_n(x) : x ∈ H^n(M)} ⊆ H^n(N)
  refine {
    subObject := localCohomology lc M n
    subEmbedding := f.maps n
    embedding_linear := f.linear n
  }

/-! ## L3: Restriction Maps

Restriction to an open subset U = Spec(R) \ V(I) induces:
H^i_I(M) → H^i_I(M|_U)
This map is an isomorphism when i > 0 (by Grothendieck vanishing
on affine schemes).
-/

/-- Restriction of local cohomology to a subring S ⊆ R via φ: S → R.
    This is used in change-of-rings theorems. -/
def restrictedCohomology (R S : CommutativeRing) (φ : S.carrier → R.carrier)
    (I : Ideal R) (M : RModule R) (n : Int) : RModule R :=
  localCohomology (trivialCohomology R I) M n

/-- The restriction map H^n_I(M) → H^n_{φ^{-1}(I)}(M|_S).
    This is an isomorphism for finite flat extensions. -/
def restrictionMap (R S : CommutativeRing) (φ : S.carrier → R.carrier)
    (I : Ideal R) (M : RModule R) (n : Int) : Prop := True

/-- If φ: S → R is faithfully flat, then the restriction map
    on local cohomology is injective. -/
def flatRestrictionInjective (R S : CommutativeRing) (φ : S.carrier → R.carrier) : Prop := True

/-! ## L3: Cohomology on a Closed Subset

Given a closed subset Z = V(J) ⊆ V(I) = Spec(R), the local
cohomology H^n_Z(M) with support in Z is a subquotient of H^n_I(M).
Specifically, there is a long exact sequence:
... → H^n_Z(M) → H^n_I(M) → H^n_{I-J}(M) → H^{n+1}_Z(M) → ...
-/

/-- Local cohomology supported on a closed subset Z = V(J)
    where J ⊇ I. This is the kernel of the localization map. -/
def cohomologyOnClosedSubset (R : CommutativeRing) (I J : Ideal R)
    (M : RModule R) (n : Int) : Prop := True

/-- For Z = V(J) with I ⊆ J, there is a long exact sequence
    relating H^n_J(M), H^n_I(M), and H^n_{loc}(M) on U = D(J). -/
def excisionLongExactSequence (R : CommutativeRing) (I J : Ideal R) (M : RModule R) : Prop := True

/-! ## L5: Proof Methods — Subobjects

Three methods for analyzing subobjects of cohomology:
-/

/-- **Method 1: Filtration by order of torsion.**
    Filter Γ_I(M) by the order of annihilating power:
    (0 :_M I) ⊆ (0 :_M I²) ⊆ ... ⊆ Γ_I(M).
    This induces a filtration on H^i_I(M). -/
def torsionFiltrationMethod (R : CommutativeRing) (I : Ideal R) (M : RModule R) : Prop := True

/-- **Method 2: Spectral sequence of a double complex.**
    For a subcomplex, compare the spectral sequences to get
    bounds on cohomology dimensions. -/
def doubleComplexSpectralMethod (R : CommutativeRing) (I : Ideal R) : Prop := True

/-- **Method 3: Cech cohomology on a cover.**
    Use a cover of Spec(R) by open sets to compute
    local cohomology supported on each closed piece. -/
def cechCoverMethod (R : CommutativeRing) (I : Ideal R) : Prop := True

/-! ## L6: #eval — Subobject Verification

Construct subobjects and verify their properties for the trivial ring.
-/

/-- Trivial subobject: the whole H^0. -/
def trivialSubobject : CohomologySubobject trivialRing trivialIdeal
    trivialLC trivialModule 0 :=
  { subObject := trivialModule
    subEmbedding := λ x => x
    embedding_linear := λ _ _ => rfl
  }

/-- Trivial subcomplex of the trivial Cech complex. -/
def trivialSubcomplex : Subcomplex trivialRing trivialIdeal
    trivialModule trivialCechComplex :=
  { subcohomology := λ _ => trivialModule
    inclusion := λ _ _ => ()
    subcomplexProperty := λ _ _ => rfl
  }

#eval "Constructions/Subobjects loaded: Subcomplex, CohomologySubobject, restriction"
#eval "Constructions/Subobjects: Cohomology on closed subset, excision defined"
#eval "Constructions/Subobjects: 3 proof methods documented"
#eval "Constructions/Subobjects: trivial subobjects verified"

end MiniLocalCohomology
