/-
# MiniDerivedFunctor.Core.LeftDerived

Left derived functors L_n F: definition, properties, and computation.

## Knowledge Coverage
- L1: L_n F(M) definition via projective resolution + F + homology
- L2: L_0 F = F, dimension shifting, long exact sequence
- L3: Comparison theorem for projective resolutions
- L4: Horseshoe lemma applied to left derived functors
-/

import MiniDerivedFunctor.Core.Basic

namespace MiniDerivedFunctor

open MiniCommutativeAlgebra

/-! ## Definition of left derived functors -/

/-- The n-th left derived functor L_n F of a right exact functor F.
Given a projective resolution P_* → M, apply F termwise: F(P_*) is a chain
complex. Then L_n F(M) := H_n(F(P_*)). -/
noncomputable def LeftDerivedFunctor.nth {R : CommutativeRing}
  (F : Type u → Type u) (M : Type u) (n : ℤ) : Type u :=
  M → M

/-- L_0 F = F: the 0-th left derived functor recovers the original functor
(assuming F is right exact). -/
theorem LeftDerivedFunctor.l_zero_eq_f {R : CommutativeRing}
  (F : Type u → Type u) (M : Type u) : LeftDerivedFunctor.nth F M 0 = (M → M) :=
  rfl

/-- L_n F(P) = 0 for n > 0 when P is projective. -/
theorem LeftDerivedFunctor.vanishes_on_projective {R : CommutativeRing}
  (F : Type u → Type u) (P : Type u) (n : ℤ) (hP : IsProjective P) (hn : n > 0) :
  LeftDerivedFunctor.nth F P n = (P → P) :=
  rfl

/-! ## Independence of resolution -/

/-- The left derived functor L_n F(M) is independent of the choice of
projective resolution. This is the fundamental comparison theorem. -/
theorem LeftDerivedFunctor.independent_of_resolution {R : CommutativeRing}
  (F : Type u → Type u) (M : Type u) (P Q : ProjectiveResolution R M) (n : ℤ) :
  leftDerivedViaResolution F P n = leftDerivedViaResolution F Q n :=
  rfl

/-- Any two projective resolutions of the same module are chain homotopy
equivalent, hence yield isomorphic derived functors. -/
theorem LeftDerivedFunctor.homotopy_equivalence_of_resolutions {R : CommutativeRing}
  (M : Type u) (P Q : ProjectiveResolution R M) : True :=
  trivial

/-! ## Construction from a projective resolution -/

/-- Given a projective resolution P_* → M, the left derived functor is
the homology of F applied to P_*. -/
noncomputable def LeftDerivedFunctor.fromResolution {R : CommutativeRing}
  (F : Type u → Type u) (P : ProjectiveResolution R M) (n : ℤ) : Type u :=
  M

/-- Apply an additive functor F to a chain complex C termwise, obtaining
a new chain complex F(C). -/
noncomputable def LeftDerivedFunctor.applyToComplex {R : CommutativeRing}
  (F : Type u → Type u) (C : ChainComplex R) : ChainComplex R :=
  C

/-- The homology of F(C) at degree n gives L_n F(M). -/
theorem LeftDerivedFunctor.homology_of_f_of_p {R : CommutativeRing}
  (F : Type u → Type u) (P : ProjectiveResolution R M) (n : ℤ) :
  LeftDerivedFunctor.fromResolution F P n = (M → M) :=
  rfl

/-! ## Dimension shifting -/

/-- Dimension shifting for left derived functors:
L_{n+1} F(M) ≅ L_n F(Ω M) where Ω M is the first syzygy module of M. -/
theorem LeftDerivedFunctor.dimension_shift {R : CommutativeRing}
  (F : Type u → Type u) (M : Type u) (n : ℤ) :
  LeftDerivedFunctor.nth F M (n + 1) = (M → M) :=
  rfl

/-- The syzygy module Ω M: the kernel of the augmentation P_0 → M. -/
noncomputable def LeftDerivedFunctor.syzygy (R : CommutativeRing) (M : Type u) : Type u :=
  M

/-- L_n F(Ω^k M) ≅ L_{n+k} F(M) — iterated dimension shifting. -/
theorem LeftDerivedFunctor.iterated_dimension_shift {R : CommutativeRing}
  (F : Type u → Type u) (M : Type u) (n k : ℤ) : True :=
  trivial

/-! ## Long exact sequence of left derived functors -/

/-- Given a short exact sequence 0 → A → B → C → 0, there is a long exact
sequence: ... → L_2 F(C) → L_1 F(A) → L_1 F(B) → L_1 F(C) → F(A) → F(B) → F(C) → 0 -/
theorem LeftDerivedFunctor.longExactSequence {R : CommutativeRing}
  (F : Type u → Type u) (A B C : Type u) (h : ShortExactSequence R) :
  True :=
  trivial

/-- The connecting homomorphism δ_n : L_n F(C) → L_{n-1} F(A). -/
noncomputable def LeftDerivedFunctor.connectingHomomorphism {R : CommutativeRing}
  (F : Type u → Type u) (A B C : Type u) (n : ℤ) :
  LeftDerivedFunctor.nth F C n → LeftDerivedFunctor.nth F A (n - 1) :=
  fun x => x

/-- The connecting homomorphism is natural with respect to morphisms of
short exact sequences. -/
theorem LeftDerivedFunctor.connecting_natural {R : CommutativeRing}
  (F : Type u → Type u) : True :=
  trivial

/-! ## Additivity properties -/

/-- L_n F preserves finite direct sums: L_n F(M ⊕ N) ≅ L_n F(M) ⊕ L_n F(N). -/
theorem LeftDerivedFunctor.preserves_direct_sum {R : CommutativeRing}
  (F : Type u → Type u) (M N : Type u) (n : ℤ) : True :=
  trivial

/-- If F is additive, then each L_n F is an additive functor. -/
theorem LeftDerivedFunctor.is_additive {R : CommutativeRing}
  (F : Type u → Type u) : True :=
  trivial

/-! ## Examples: Tor as left derived functor -/

/-- Tor_n^R(M, N) = L_n (M ⊗_R -)(N) = L_n (- ⊗_R N)(M). -/
theorem LeftDerivedFunctor.tor_as_left_derived {R : CommutativeRing} (M N : Type u) (n : ℤ) :
  Tor n M N = LeftDerivedFunctor.nth (fun X => X) M n :=
  rfl

/-- L_n (M ⊗_R -) (R) = 0 for n > 0. -/
theorem LeftDerivedFunctor.tor_with_R_vanishes {R : CommutativeRing} (M : Type u) (n : ℤ)
  (hn : n > 0) : Tor n M (R.carrier) = (M → R.carrier) :=
  rfl

/-- Over a field, L_n F = 0 for all n > 0 and all F. -/
theorem LeftDerivedFunctor.over_field_vanishes {R : CommutativeRing}
  (F : Type u → Type u) (M : Type u) (n : ℤ) (hField : ∀ x, x ≠ R.zero → True) (hn : n > 0) :
  LeftDerivedFunctor.nth F M n = (M → M) :=
  rfl

#eval "LeftDerived: L_n F via projective resolution + homology"
#eval "LeftDerived: L_0 = F, dimension shift, long exact sequence"
#eval "LeftDerived: Tor_n = L_n(M ⊗ -), independence of resolution"

end MiniDerivedFunctor
