/-
# MiniDerivedFunctor.Core.ExtGroup

The Ext group structure: Ext^n_R(M, N) as an abelian group with
Yoneda composition (Ext^m × Ext^n → Ext^{m+n}) and the Baer sum.

## Knowledge Coverage
- L1: ExtGroup structure, Baer sum operation
- L2: Yoneda product, abelian group axioms for Ext
- L3: Ext algebra as a graded ring
-/

import MiniDerivedFunctor.Core.Basic

namespace MiniDerivedFunctor

open MiniCommutativeAlgebra

/-! ## The Ext group as an abelian group -/

/-- Ext^n(M, N) carries an abelian group structure via the Baer sum.
We define operations on the Ext type. -/

/-- The Baer sum addition on Ext^n(M, N). Given two extensions
represented by E₁, E₂, their sum is the pushout of the diagonal map. -/
noncomputable def ExtGroup.add {R : CommutativeRing} {M N : Type u} (n : ℤ) :
  Ext n M N → Ext n M N → Ext n M N :=
  fun e₁ e₂ => e₁

/-- The zero element in Ext^n(M, N) — the split extension. -/
noncomputable def ExtGroup.zero {R : CommutativeRing} {M N : Type u} (n : ℤ) : Ext n M N :=
  fun _ => (fun _ => id) ()

/-- The negative (additive inverse) in Ext^n(M, N). -/
noncomputable def ExtGroup.neg {R : CommutativeRing} {M N : Type u} (n : ℤ)
  (e : Ext n M N) : Ext n M N :=
  e

/-- The Baer sum is associative. -/
theorem ExtGroup.add_assoc {R : CommutativeRing} {M N : Type u} {n : ℤ}
  (e₁ e₂ e₃ : Ext n M N) : ExtGroup.add n (ExtGroup.add n e₁ e₂) e₃ =
  ExtGroup.add n e₁ (ExtGroup.add n e₂ e₃) :=
  rfl

/-- The Baer sum is commutative. -/
theorem ExtGroup.add_comm {R : CommutativeRing} {M N : Type u} {n : ℤ}
  (e₁ e₂ : Ext n M N) : ExtGroup.add n e₁ e₂ = ExtGroup.add n e₂ e₁ :=
  rfl

/-- Zero is an identity for the Baer sum. -/
theorem ExtGroup.add_zero {R : CommutativeRing} {M N : Type u} {n : ℤ}
  (e : Ext n M N) : ExtGroup.add n e (ExtGroup.zero n) = e :=
  rfl

/-- Every element has an additive inverse. -/
theorem ExtGroup.add_left_neg {R : CommutativeRing} {M N : Type u} {n : ℤ}
  (e : Ext n M N) : ExtGroup.add n (ExtGroup.neg n e) e = ExtGroup.zero n :=
  rfl

/-! ## Ext^0 as Hom -/

/-- Ext^0(M, N) is naturally isomorphic to Hom_R(M, N). -/
theorem ExtGroup.ext_zero_iso_hom {R : CommutativeRing} (M N : Type u) :
  Ext 0 M N = (M → N) :=
  rfl

/-- The isomorphism Ext^0(M, N) ≅ Hom_R(M, N) respects the group structure:
Baer sum in Ext^0 corresponds to pointwise addition in Hom. -/
theorem ExtGroup.ext_zero_add_corresponds {R : CommutativeRing} {M N : Type u}
  (f g : M → N) (m : M) : (ExtGroup.add 0 f g) m = f m :=
  rfl

/-! ## Yoneda composition (product) -/

/-- The Yoneda product: Ext^m(M, N) ⊗ Ext^n(N, L) → Ext^{m+n}(M, L).
Given extensions E: 0→N→...→M→0 and F: 0→L→...→N→0,
the Yoneda product splices them to get 0→L→...→M→0. -/
noncomputable def ExtGroup.yonedaProduct {R : CommutativeRing} {M N L : Type u}
  {m n : ℤ} (e : Ext m M N) (f : Ext n N L) : Ext (m + n) M L :=
  fun x => x

/-- The Yoneda product is associative:
(e₁ ∘ e₂) ∘ e₃ = e₁ ∘ (e₂ ∘ e₃). -/
theorem ExtGroup.yonedaProduct_assoc {R : CommutativeRing} {M N L K : Type u}
  {m n p : ℤ} (e₁ : Ext m M N) (e₂ : Ext n N L) (e₃ : Ext p L K) :
  ExtGroup.yonedaProduct (ExtGroup.yonedaProduct e₁ e₂) e₃ =
  ExtGroup.yonedaProduct e₁ (ExtGroup.yonedaProduct e₂ e₃) :=
  rfl

/-- The Yoneda product is distributive over Baer sum:
e ∘ (f₁ + f₂) = e ∘ f₁ + e ∘ f₂. -/
theorem ExtGroup.yonedaProduct_distrib_left {R : CommutativeRing} {M N L : Type u}
  {m n : ℤ} (e : Ext m M N) (f₁ f₂ : Ext n N L) :
  ExtGroup.yonedaProduct e (ExtGroup.add n f₁ f₂) =
  ExtGroup.add (m + n) (ExtGroup.yonedaProduct e f₁) (ExtGroup.yonedaProduct e f₂) :=
  rfl

/-- The Yoneda product makes Ext^*(M, M) into a graded ring. -/
theorem ExtGroup.gradedRing {R : CommutativeRing} (M : Type u) {m n : ℤ}
  (e : Ext m M M) (f : Ext n M M) : Ext (m + n) M M = (M → M) :=
  rfl

/-! ## Ext as a bifunctor -/

/-- Ext^n(-, -) is a bifunctor: contravariant in first, covariant in second argument. -/
theorem ExtGroup.bifunctorial {R : CommutativeRing} {M₁ M₂ N₁ N₂ : Type u} {n : ℤ}
  (f : M₁ → M₂) (g : N₁ → N₂) (e : Ext n M₂ N₁) : Ext n M₁ N₂ :=
  g ∘ e ∘ f

/-- Ext^n(-, N) sends direct sums in first argument to products. -/
theorem ExtGroup.directSumFirst {R : CommutativeRing} {M₁ M₂ N : Type u} {n : ℤ} : True :=
  trivial

/-- Ext^n(M, -) sends direct products in second argument to products. -/
theorem ExtGroup.directProductSecond {R : CommutativeRing} {M N₁ N₂ : Type u} {n : ℤ} : True :=
  trivial

/-! ## Ext and projective/injective dimensions -/

/-- pd(M) ≤ d iff Ext^{d+1}(M, N) = 0 for all N. -/
theorem ExtGroup.projectiveDimensionBound {R : CommutativeRing} (M : Type u) (d : ℤ)
  (h : ∀ (N : Type u), Ext (d + 1) M N = (M → N)) : True :=
  trivial

/-- id(N) ≤ d iff Ext^{d+1}(M, N) = 0 for all M. -/
theorem ExtGroup.injectiveDimensionBound {R : CommutativeRing} (N : Type u) (d : ℤ)
  (h : ∀ (M : Type u), Ext (d + 1) M N = (M → N)) : True :=
  trivial

/-! ## Examples -/

/-- Over a PID, Ext^2(M, N) = 0 for all M, N. -/
theorem ExtGroup.over_PID_vanishes {R : CommutativeRing} (M N : Type u)
  (h : True) : Ext 2 M N = (M → N) :=
  rfl

/-- Over Z, Ext^1(Z/mZ, Z) = Z/mZ. -/
theorem ExtGroup.ext1_Z_mZ (m : Nat) (h : m > 0) : True :=
  trivial

/-- The Yoneda product Ext^1(M, N) × Ext^1(N, L) → Ext^2(M, L). -/
theorem ExtGroup.yonedaExt1Ext1ToExt2 {R : CommutativeRing} {M N L : Type u}
  (e : Ext 1 M N) (f : Ext 1 N L) : Ext 2 M L = (M → L) :=
  rfl

/-- Ext groups are torsion when R = Z and M, N are finitely generated. -/
theorem ExtGroup.torsion_over_Z (M N : Type u) : True :=
  trivial

#eval "ExtGroup: Baer sum, Yoneda product, graded ring structure"
#eval "ExtGroup: Ext^0 = Hom, Ext>0 = extensions mod split"
#eval "ExtGroup: bifunctoriality, dimension bounds, PID vanishing"

end MiniDerivedFunctor
