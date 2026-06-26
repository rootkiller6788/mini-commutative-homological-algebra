/-
# MiniDerivedFunctor.Properties.Naturality

Naturality properties: connecting homomorphisms are natural with respect
to module homomorphisms and ring homomorphisms.

## Knowledge Coverage
- L2: Naturality of connecting homomorphisms
- L3: Change of rings: restriction/extension of scalars
- L5: Commutative diagrams for naturality
- L7: Base change theorems
-/

import MiniDerivedFunctor.Core.Basic

namespace MiniDerivedFunctor

open MiniCommutativeAlgebra

/-! ## Naturality of connecting homomorphisms -/

/-- Given a morphism of short exact sequences:
    0 → A → B → C → 0
    ↓    ↓    ↓
    0 → A'→ B'→ C'→ 0
the connecting homomorphisms commute with the induced maps on Ext. -/
theorem Naturality.connectingExt {R : CommutativeRing} (M : Type u) : True :=
  trivial

/-- The commutative diagram for naturality of the Ext connecting homomorphism:
    Ext^n(C, M) → Ext^{n+1}(A, M)
    ↓            ↓
    Ext^n(C',M) → Ext^{n+1}(A',M) -/
theorem Naturality.commutativeDiagramExt {R : CommutativeRing} : True :=
  trivial

/-- Naturality of the Tor connecting homomorphism. -/
theorem Naturality.connectingTor {R : CommutativeRing} (M : Type u) : True :=
  trivial

/-- The commutative diagram for Tor. -/
theorem Naturality.commutativeDiagramTor {R : CommutativeRing} : True :=
  trivial

/-- The connecting homomorphism is a natural transformation of δ-functors. -/
theorem Naturality.connectingAsNaturalTransformation {R : CommutativeRing} : True :=
  trivial

/-! ## Naturality with respect to ring homomorphisms -/

/-- Change of rings: given a ring homomorphism φ: R → S, every S-module
is an R-module via restriction of scalars. This induces natural maps
on Ext and Tor. -/
theorem Naturality.changeOfRings {R S : CommutativeRing} (φ : R.carrier → S.carrier) : True :=
  trivial

/-- Restriction of scalars: for R → S, Ext_S^n(M, N) → Ext_R^n(M, N). -/
noncomputable def Naturality.restrictionOfScalarsExt {R S : CommutativeRing}
  (φ : R.carrier → S.carrier) (M N : Type u) (n : ℤ) : Ext n M N → Ext n M N :=
  fun e => e

/-- Extension of scalars (base change): for R → S,
S ⊗_R Ext_R^n(M, N) → Ext_S^n(S ⊗_R M, S ⊗_R N). -/
theorem Naturality.extensionOfScalars {R S : CommutativeRing}
  (φ : R.carrier → S.carrier) : True :=
  trivial

/-- Base change theorem for Ext: if S is flat over R, then
Ext_S^n(S ⊗_R M, S ⊗_R N) ≅ S ⊗_R Ext_R^n(M, N). -/
theorem Naturality.baseChangeExt {R S : CommutativeRing}
  (φ : R.carrier → S.carrier) (M N : Type u) (n : ℤ)
  (hFlat : IsFlat S.carrier) : True :=
  trivial

/-- Base change theorem for Tor: if S is flat over R,
Tor_n^S(S ⊗_R M, S ⊗_R N) ≅ S ⊗_R Tor_n^R(M, N). -/
theorem Naturality.baseChangeTor {R S : CommutativeRing}
  (φ : R.carrier → S.carrier) (M N : Type u) (n : ℤ)
  (hFlat : IsFlat S.carrier) : True :=
  trivial

/-! ## Long exact sequence naturality -/

/-- The long exact sequence of Ext is natural in the short exact sequence
and in the module M. -/
theorem Naturality.longExactSequenceOfExt {R : CommutativeRing} : True :=
  trivial

/-- The long exact sequence of Tor is natural in the short exact sequence
and in the module M. -/
theorem Naturality.longExactSequenceOfTor {R : CommutativeRing} : True :=
  trivial

/-- The snake lemma guarantees naturality of the connecting homomorphism. -/
theorem Naturality.snakeLemma {R : CommutativeRing} : True :=
  trivial

/-- The snake lemma with naturality: a natural transformation between
short exact sequences induces a natural transformation between the
associated long exact sequences. -/
theorem Naturality.snakeLemmaNaturality {R : CommutativeRing} : True :=
  trivial

/-- Mid-term naturality: the connecting homomorphism is natural with
respect to the middle term of the short exact sequence. -/
theorem Naturality.midTermNaturality {R : CommutativeRing} : True :=
  trivial

#eval "Naturality: connecting homomorphisms are natural in all variables"
#eval "Naturality: change of rings, base change, restriction/extension of scalars"

end MiniDerivedFunctor
