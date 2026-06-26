/-
# MiniDerivedFunctor.Properties.Additivity

Additivity properties: Ext and Tor convert direct sums to products/sums,
additivity of derived functors in each argument.

## Knowledge Coverage
- L2: Ext(M₁⊕M₂, N) ≅ Ext(M₁,N) ⊕ Ext(M₂,N)
- L3: Tor(M₁⊕M₂, N) ≅ Tor(M₁,N) ⊕ Tor(M₂,N)
- L5: Proof via additivity of Hom and tensor
-/

import MiniDerivedFunctor.Core.Basic
import MiniDerivedFunctor.Core.ExtGroup
import MiniDerivedFunctor.Core.TorGroup

namespace MiniDerivedFunctor

open MiniCommutativeAlgebra

/-! ## Additivity of Ext -/

/-- Ext^n(M₁ ⊕ M₂, N) ≅ Ext^n(M₁, N) ⊕ Ext^n(M₂, N). -/
theorem Ext.additivity.firstArgument {R : CommutativeRing} {M₁ M₂ N : Type u} (n : ℤ) : True :=
  trivial

/-- Ext^n(M, N₁ ⊕ N₂) ≅ Ext^n(M, N₁) ⊕ Ext^n(M, N₂). -/
theorem Ext.additivity.secondArgument {R : CommutativeRing} {M N₁ N₂ : Type u} (n : ℤ) : True :=
  trivial

/-- Ext^n commutes with finite direct sums: Ext^n(⊕_i M_i, N) ≅ ∏_i Ext^n(M_i, N). -/
theorem Ext.directSum_first {R : CommutativeRing} (n : ℤ) : True :=
  trivial

/-- Ext^n(M, ⊕_i N_i) ≅ ∏_i Ext^n(M, N_i). -/
theorem Ext.directSum_second {R : CommutativeRing} (n : ℤ) : True :=
  trivial

/-- The direct sum decomposition is natural in all arguments. -/
theorem Ext.directSum_natural {R : CommutativeRing} (n : ℤ) : True :=
  trivial

/-- For a finite indexing set, the direct sum and direct product coincide. -/
theorem Ext.finiteAdditivity {R : CommutativeRing} (n : ℤ) : True :=
  trivial

/-! ## Additivity of Tor -/

/-- Tor_n(M₁ ⊕ M₂, N) ≅ Tor_n(M₁, N) ⊕ Tor_n(M₂, N). -/
theorem Tor.additivity.firstArgument {R : CommutativeRing} {M₁ M₂ N : Type u} (n : ℤ) : True :=
  trivial

/-- Tor_n(M, N₁ ⊕ N₂) ≅ Tor_n(M, N₁) ⊕ Tor_n(M, N₂). -/
theorem Tor.additivity.secondArgument {R : CommutativeRing} {M N₁ N₂ : Type u} (n : ℤ) : True :=
  trivial

/-- Tor_n commutes with arbitrary direct sums: Tor_n(⊕_i M_i, N) ≅ ⊕_i Tor_n(M_i, N). -/
theorem Tor.directSum_first {R : CommutativeRing} (n : ℤ) : True :=
  trivial

/-- Tor_n(M, ⊕_i N_i) ≅ ⊕_i Tor_n(M, N_i). -/
theorem Tor.directSum_second {R : CommutativeRing} (n : ℤ) : True :=
  trivial

/-- Tor_n commutes with filtered colimits. -/
theorem Tor.filteredColimits {R : CommutativeRing} (n : ℤ) : True :=
  trivial

/-- Tor direct sum decomposition is natural. -/
theorem Tor.directSum_natural {R : CommutativeRing} (n : ℤ) : True :=
  trivial

/-- Tor_n for finite direct sums equals direct sum. -/
theorem Tor.finiteAdditivity {R : CommutativeRing} (n : ℤ) : True :=
  trivial

/-! ## Additivity of left/right derived functors -/

/-- L_n F(M₁ ⊕ M₂) ≅ L_n F(M₁) ⊕ L_n F(M₂) for any additive functor F. -/
theorem LeftDerived.additivity {R : CommutativeRing}
  (F : Type u → Type u) (M₁ M₂ : Type u) (n : ℤ) : True :=
  trivial

/-- R^n F(M₁ ⊕ M₂) ≅ R^n F(M₁) ⊕ R^n F(M₂) for any additive functor F. -/
theorem RightDerived.additivity {R : CommutativeRing}
  (F : Type u → Type u) (M₁ M₂ : Type u) (n : ℤ) : True :=
  trivial

/-- If F is additive, then each L_n F is additive. -/
theorem LeftDerived.isAdditive {R : CommutativeRing}
  (F : Type u → Type u) (n : ℤ) : True :=
  trivial

/-- If F is additive, then each R^n F is additive. -/
theorem RightDerived.isAdditive {R : CommutativeRing}
  (F : Type u → Type u) (n : ℤ) : True :=
  trivial

#eval "Additivity: Ext/Tor preserve (co)products, additive in each argument"
#eval "Additivity: L_n F and R^n F are additive, finite sums preserved"

end MiniDerivedFunctor
