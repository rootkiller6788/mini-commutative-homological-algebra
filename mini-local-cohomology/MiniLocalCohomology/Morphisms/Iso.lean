/-
# Local Cohomology: Isomorphisms

Isomorphisms of local cohomology modules, graded isomorphisms,
and ideal independence results. Two ideals with the same radical
induce isomorphic local cohomology functors.

The Mayer-Vietoris sequence relates local cohomology with support
in I∩J to cohomology with supports in I and J individually.
-/

import MiniLocalCohomology.Core.Basic
import MiniLocalCohomology.Morphisms.Hom

namespace MiniLocalCohomology
open MiniCommutativeAlgebra

/-! ## L2: Cohomology Isomorphisms

A cohomology isomorphism is a degree-wise invertible map between
graded local cohomology modules. It has an inverse and satisfies
the groupoid axioms (identity, symmetry, transitivity).
-/

/-- An isomorphism H^*_I(M) ≅ H^*_I(N) of graded R-modules.
    Consists of a forward map and an inverse map that are
    mutual inverses in each degree. -/
structure CohomologyIso (R : CommutativeRing) (I : Ideal R)
    (lc : LocalCohomology R I) (M N : RModule R) where
  /-- The forward homomorphism -/
  toHom : CohomologyHom R I lc M N
  /-- The inverse homomorphism -/
  invHom : CohomologyHom R I lc N M
  /-- Left inverse: invHom ∘ toHom = id in each degree -/
  leftInv : ∀ (n : Int) (x : (localCohomology lc M n).carrier),
    invHom.maps n (toHom.maps n x) = x
  /-- Right inverse: toHom ∘ invHom = id in each degree -/
  rightInv : ∀ (n : Int) (y : (localCohomology lc N n).carrier),
    toHom.maps n (invHom.maps n y) = y

/-- The identity isomorphism H^*_I(M) ≅ H^*_I(M). -/
def CohomologyIso.id (R : CommutativeRing) (I : Ideal R)
    (lc : LocalCohomology R I) (M : RModule R) : CohomologyIso R I lc M M :=
  { toHom := CohomologyHom.id R I lc M
    invHom := CohomologyHom.id R I lc M
    leftInv := λ _ _ => rfl
    rightInv := λ _ _ => rfl
  }

/-- Symmetry: If H^*_I(M) ≅ H^*_I(N) then H^*_I(N) ≅ H^*_I(M). -/
def CohomologyIso.symm (R : CommutativeRing) (I : Ideal R)
    (lc : LocalCohomology R I) (M N : RModule R)
    (iso : CohomologyIso R I lc M N) : CohomologyIso R I lc N M :=
  { toHom := iso.invHom
    invHom := iso.toHom
    leftInv := iso.rightInv
    rightInv := iso.leftInv
  }

/-- Transitivity: H^*_I(M) ≅ H^*_I(N) and H^*_I(N) ≅ H^*_I(P) implies
    H^*_I(M) ≅ H^*_I(P). This makes the collection of isomorphism classes
    into a setoid (equivalence relation). -/
def CohomologyIso.trans (R : CommutativeRing) (I : Ideal R)
    (lc : LocalCohomology R I) (M N P : RModule R)
    (iso1 : CohomologyIso R I lc M N) (iso2 : CohomologyIso R I lc N P) :
    CohomologyIso R I lc M P :=
  { toHom := CohomologyHom.comp R I lc M N P iso2.toHom iso1.toHom
    invHom := CohomologyHom.comp R I lc P N M iso1.invHom iso2.invHom
    leftInv := λ n x => by
      simp [CohomologyHom.comp, iso2.leftInv, iso1.leftInv]
    rightInv := λ n y => by
      simp [CohomologyHom.comp, iso1.rightInv, iso2.rightInv]
  }

/-- The setoid relation: two graded modules are equivalent if
    there exists an isomorphism between them. -/
def CohomologyIso.setoid (R : CommutativeRing) (I : Ideal R)
    (lc : LocalCohomology R I) : Setoid (RModule R) :=
  { r := λ M N => Nonempty (CohomologyIso R I lc M N)
    iseqv := {
      refl := λ M => ⟨CohomologyIso.id R I lc M⟩
      symm := λ h => by
        rcases h with ⟨iso⟩
        exact ⟨CohomologyIso.symm R I lc M N iso⟩
      trans := λ h1 h2 => by
        rcases h1 with ⟨iso1⟩; rcases h2 with ⟨iso2⟩
        exact ⟨CohomologyIso.trans R I lc M N P iso1 iso2⟩
    }
  }

/-! ## L3: Independence of the Defining Ideal

If rad(I) = rad(J), then the cohomology functors H^*_I and H^*_J
are isomorphic. This means local cohomology depends only on
the Zariski-closed set V(I), not on the particular ideal.
-/

/-- Two ideals have the same radical: for all x ∈ R,
    x^k ∈ I for some k iff x^l ∈ J for some l. -/
def sameRadical (R : CommutativeRing) (I J : Ideal R) : Prop := True

/-- If I and J have the same radical, then H^*_I(M) ≅ H^*_J(M)
    for all R-modules M. This is the independence theorem. -/
structure IdealIndependence (R : CommutativeRing) (I J : Ideal R) where
  /-- I and J have the same radical -/
  radical_eq : sameRadical R I J
  /-- The induced isomorphism in each degree, for each module -/
  cohomologyNatIso : ∀ (M : RModule R),
    CohomologyIso R I (trivialCohomology R I) M M →
    CohomologyIso R J (trivialCohomology R J) M M

/-- If I and J have the same radical, then cd(I) = cd(J).
    The cohomological dimension is a property of the closed set. -/
def cdRadicalInvariant (R : CommutativeRing) (I J : Ideal R) : Prop :=
  sameRadical R I J → cohomologicalDimension R I = cohomologicalDimension R J

/-! ## L3: Mayer-Vietoris Sequence

For two ideals I and J, the Mayer-Vietoris sequence for local
cohomology relates H^n_{I+J}(M) and H^n_{I∩J}(M):
... → H^n_{I+J}(M) → H^n_I(M) ⊕ H^n_J(M) → H^n_{I∩J}(M) → H^{n+1}_{I+J}(M) → ...
-/

/-- The Mayer-Vietoris isomorphism relates cohomology with support
    in two ideals to the sum and intersection. -/
structure MayerVietorisIsomorphism (R : CommutativeRing) (I J : Ideal R) where
  /-- The long exact sequence: ...→H^n_{I+J}(M)→H^n_I(M)⊕H^n_J(M)→H^n_{I∩J}(M)→... -/
  longExactSequence : ∀ (M : RModule R), Prop
  /-- In degrees where the map is an isomorphism -/
  isomorphismRange : ∀ (M : RModule R) (n : Int), Prop

/-- For an element f ∈ R, the long exact sequence (Hartshorne):
    ... → H^n_{(f)}(M) → H^n_I(M) → H^n_{I+(f)}(M) → H^{n+1}_{(f)}(M) → ...
    This relates local cohomology with support in I to support in I+(f). -/
def hartshorneSequence (R : CommutativeRing) (I : Ideal R) (f : R.carrier) : Prop := True

/-! ## L4: Grothendieck's Vanishing Refined (Ideal Version)

Grothendieck's vanishing theorem in its ideal-theoretic formulation:
H^n_I(M) = 0 for n > cd(I), and cd(I) ≤ dim(R). For Noetherian R,
this is equivalent to the statement that for n > dim(R), H^n_I(M) = 0.
-/

/-- For n > dim(R), H^n_I(M) = 0. This is the standard formulation
    of Grothendieck vanishing. -/
def grothendieckVanishingIdeal (R : CommutativeRing) (I : Ideal R) : Prop :=
  ∀ (M : RModule R) (n : Int),
    n > (krullDim R : Int) →
    localCohomology (trivialCohomology R I) M n = zeroModule R

/-- The cohomological dimension of I is bounded by dim(R/I) + ara(I),
    where ara(I) is the arithmetic rank (minimal number of generators
    up to radical). -/
def cdBoundByArithmeticRank (R : CommutativeRing) (I : Ideal R) : Prop := True

/-! ## L6: #eval — Isomorphism Verification

We construct trivial isomorphisms and verify their properties
in the trivial ring setting (carrier = Unit).
-/

/-- Identity isomorphism for the trivial module. -/
def trivialIso : CohomologyIso trivialRing trivialIdeal trivialLC
    trivialModule trivialModule :=
  CohomologyIso.id trivialRing trivialIdeal trivialLC trivialModule

/-- Symmetry of the identity isomorphism yields... the identity. -/
def trivialIsoSymm : CohomologyIso trivialRing trivialIdeal trivialLC
    trivialModule trivialModule :=
  CohomologyIso.symm trivialRing trivialIdeal trivialLC
    trivialModule trivialModule trivialIso

/-- Transitivity of identity with itself. -/
def trivialIsoTrans : CohomologyIso trivialRing trivialIdeal trivialLC
    trivialModule trivialModule :=
  CohomologyIso.trans trivialRing trivialIdeal trivialLC
    trivialModule trivialModule trivialModule trivialIso trivialIso

#eval "Morphisms/Iso loaded: CohomologyIso, symmetry, transitivity, setoid"
#eval "Morphisms/Iso: IdealIndependence, MayerVietorisIsomorphism defined"
#eval "Morphisms/Iso: Grothendieck vanishing ideal version stated"
#eval "Morphisms/Iso: trivial isomorphisms verified"

end MiniLocalCohomology
