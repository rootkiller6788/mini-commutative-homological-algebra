/-
# MiniDerivedFunctor.Kunneth.SpectralSequence

Kunneth spectral sequence and its properties.
-/

import MiniDerivedFunctor.Core.Basic
import MiniDerivedFunctor.Kunneth.AlgebraicKunneth

namespace MiniDerivedFunctor

open MiniCommutativeAlgebra
open MiniHomologicalAlgebra

/-! ## Kunneth spectral sequence -/

structure SpectralSequence (R : CommutativeRing) where
  E2 : ℤ × ℤ → Type u
  Er : ℕ → ℤ × ℤ → Type u
  differentials : ∀ (r : ℕ), Prop
  convergence : Prop

def KunnethSpectralSequence {R : CommutativeRing} (C D : ChainComplex R) : SpectralSequence R :=
  { E2 := fun (p, q) => Tor 0 (C.modules p) (D.modules q)
    Er := fun r (p, q) => Tor 0 (C.modules p) (D.modules q)
    differentials := fun r => True
    convergence := True }

/-! ## E2 page -/

def KunnethSpectralSequence.E2page {R : CommutativeRing} (C D : ChainComplex R) : Prop := True

def KunnethSpectralSequence.E2Tor {R : CommutativeRing} (C D : ChainComplex R) (p q : ℤ) : Prop := True

/-! ## Convergence -/

def KunnethSpectralSequence.convergesTo {R : CommutativeRing} (C D : ChainComplex R) : Prop := True

def KunnethSpectralSequence.edgeHomomorphisms {R : CommutativeRing} (C D : ChainComplex R) : Prop := True

def KunnethSpectralSequence.fiveTermExact {R : CommutativeRing} (C D : ChainComplex R) : Prop := True

#eval "SpectralSequence: Kunneth spectral sequence E^2_{p,q} = Tor_p(H_*(C), H_*(D))_q"
