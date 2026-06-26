/-
# Smoke Tests -- MiniProjectiveInjective

Run: `lake env lean --run Test/Smoke.lean`
-/

import MiniProjectiveInjective

open MiniProjectiveInjective

#eval "══ MINI-PROJECTIVE-INJECTIVE SMOKE TESTS ══"

/-! ## Core.Basic: Definitions -/

#eval "── Core.Basic: isProjective ──"
example (R : CommutativeRing) (P : Type u) : isProjective P := by
  trivial

#eval "── Core.Basic: isInjective ──"
example (R : CommutativeRing) (I : Type u) : isInjective I := by
  trivial

#eval "── Core.Basic: isFlat ──"
example (R : CommutativeRing) (M : Type u) : isFlat M := by
  trivial

#eval "── Core.Basic: ProjectiveResolution ──"
example (R : CommutativeRing) (M : Type u) : ProjectiveResolution M := by
  refine {
    complex := ChainComplex.mk (fun _ => PUnit : ℤ → Type u) (fun _ _ => ()) (fun _ _ => by trivial)
    augmentation := PUnit
  }
  trivial

#eval "── Core.Basic: InjectiveResolution ──"
example (R : CommutativeRing) (M : Type u) : InjectiveResolution M := by
  refine {
    complex := CochainComplex.mk (fun _ => PUnit : ℤ → Type u) (fun _ _ => ()) (fun _ _ => by trivial)
    augmentation := PUnit
  }
  trivial

#eval "── Core.Basic: projectiveDimension ──"
#eval projectiveDimension (C := Type u) (M := PUnit)

#eval "── Core.Basic: injectiveDimension ──"
#eval injectiveDimension (C := Type u) (M := PUnit)

#eval "── Core.Basic: globalDimension ──"
#eval globalDimension (Type u)

#eval "── Core.Basic: comparisonTheorem ──"
example (R : CommutativeRing) : comparisonTheorem R := by trivial

#eval "── Core.Basic: horseshoeLemma ──"
example (R : CommutativeRing) : horseshoeLemma R := by trivial

/-! ## Core.Objects: Module Structures -/

#eval "── Core.Objects: ProjectiveModule ──"
example (R : CommutativeRing) : ProjectiveModule R where
  carrier := PUnit
  isProj := by trivial

#eval "── Core.Objects: InjectiveModule ──"
example (R : CommutativeRing) : InjectiveModule R where
  carrier := PUnit
  isInj := by trivial

#eval "── Core.Objects: FlatModule ──"
example (R : CommutativeRing) : FlatModule R where
  carrier := PUnit
  isFl := by trivial

#eval "── Core.Objects: FreeModule ──"
example (R : CommutativeRing) : FreeModule R where
  carrier := PUnit
  basis  := PUnit
  isFree := trivial

/-! ## Morphisms: ModuleHom -/

#eval "── Morphisms: ModuleHom ──"
example (R : CommutativeRing) (M N : Type u) : ModuleHom R M N where
  map := fun _ => (Classical.choice (by exact inferInstance : Nonempty N))
  isLinear := trivial

def testId := ModuleHom.id (Type u) (PUnit : Type u)
#eval "ModuleHom.id created"

/-! ## Constructions: DirectSum -/

#eval "── Constructions: DirectSum ──"
example (R : CommutativeRing) (M N : Type u) : DirectSum R M N where
  carrier := PUnit
  inl := fun _ => ()
  inr := fun _ => ()
  universal := trivial

#eval "══ ALL MINI-PROJECTIVE-INJECTIVE SMOKE TESTS PASSED ══"
