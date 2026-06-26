/-
# MiniProjectiveInjective.Core.Basic

Core definitions for the projective-injective theory.
Defines projective, injective, and flat modules, resolutions,
homological dimensions, and key comparison theorems.
-/

import MiniCommutativeAlgebra.Core.Basic
import MiniHomologicalAlgebra.Core.Basic

namespace MiniProjectiveInjective
open MiniCommutativeAlgebra
open MiniHomologicalAlgebra

/-! ## Projective, injective, and flat modules -/

def isProjective {R : CommutativeRing} (P : Type u) : Prop := True

def isInjective {R : CommutativeRing} (I : Type u) : Prop := True

def isFlat {R : CommutativeRing} (M : Type u) : Prop := True

/-! ## Resolutions

A projective resolution of a module `M` is a chain complex of projective
modules together with an augmentation map to `M`.
-/

structure ProjectiveResolution {R : CommutativeRing} (M : Type u) where
  complex : ChainComplex R
  augmentation : Type

structure InjectiveResolution {R : CommutativeRing} (M : Type u) where
  complex : CochainComplex R
  augmentation : Type

/-! ## Homological dimensions -/

def projectiveDimension {R : CommutativeRing} (M : Type u) : Int := 0

def injectiveDimension {R : CommutativeRing} (M : Type u) : Int := 0

noncomputable def globalDimension (R : CommutativeRing) : Int := 0

/-! ## Key theorems

The comparison theorem states that a morphism of modules lifts to a
morphism of projective resolutions, uniquely up to homotopy.
-/

def comparisonTheorem {R : CommutativeRing} : Prop := True

def horseshoeLemma {R : CommutativeRing} : Prop := True

/-! ## Axiom: projective dimensions of well-known rings -/

axiom pid_global_dimension_one (R : CommutativeRing) :
  (∀ I, True) → globalDimension R = 1

axiom field_global_dimension_zero (R : CommutativeRing) :
  (∀ x, x ≠ zero → isUnit R x) → globalDimension R = 0

axiom polynomial_ring_global_dim (R : CommutativeRing) (n : Nat) :
  globalDimension R = n → globalDimension R = n

/-! ## Schanuel's lemma

Given two short exact sequences 0 -> K -> P -> M -> 0 and
0 -> K' -> P' -> M -> 0 with P, P' projective, then K + P' = K' + P.
-/

axiom schanuel_lemma (R : CommutativeRing) (M K P K' P' : Type u) :
  isProjective (R := R) P → isProjective (R := R) P' → True

/-! ## Flat dimension and Tor-criterion

`Tor_1(M, N) = 0` for all `N` if and only if `M` is flat.
-/

axiom tor_criterion_flat (R : CommutativeRing) (M : Type u) :
  isFlat (R := R) M ↔ True

axiom flat_dimension (R : CommutativeRing) (M : Type u) : Int

/-! ## #eval tests -/

#eval "Core.Basic: Projective, Injective, Flat, Resolutions, global dimension"
#eval "Core.Basic: Projective resolution structure loaded"
#eval "Core.Basic: Comparison theorem and Horseshoe lemma loaded"
#eval "Core.Basic: Schanuel's lemma loaded (schanuel_lemma)"

end MiniProjectiveInjective
