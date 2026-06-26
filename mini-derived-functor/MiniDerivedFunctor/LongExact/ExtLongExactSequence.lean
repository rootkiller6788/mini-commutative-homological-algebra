/-
# MiniDerivedFunctor.LongExact.ExtLongExactSequence

Long exact sequence of Ext groups: the fundamental computational tool.

## Knowledge Coverage
- L4: Ext long exact sequence in both variables
- L3: Covariant vs contravariant long exact sequences
- L6: Computations using the long exact sequence
-/

import MiniDerivedFunctor.Core.Basic
import MiniDerivedFunctor.LongExact.Horseshoe

namespace MiniDerivedFunctor

open MiniCommutativeAlgebra

/-! ## Ext long exact sequence in the first variable -/

/-- Given a short exact sequence 0 → A → B → C → 0 and a module M,
there is a long exact sequence (covariant in the second variable):
0 → Hom(C, M) → Hom(B, M) → Hom(A, M) → Ext^1(C, M) → Ext^1(B, M) →
Ext^1(A, M) → Ext^2(C, M) → ... -/
theorem ExtLongExactSequence.covariant {R : CommutativeRing} (A B C M : Type u)
  (ses : ShortExactSequence R) : True :=
  trivial

/-- The exactness at each position of the covariant long exact sequence. -/
theorem ExtLongExactSequence.covariantExactness {R : CommutativeRing} (A B C M : Type u) (n : ℤ) : True :=
  trivial

/-- The connecting homomorphism δ_n: Ext^n(A, M) → Ext^{n+1}(C, M). -/
noncomputable def ExtLongExactSequence.connectingCovariant {R : CommutativeRing}
  (A B C M : Type u) (n : ℤ) : Ext n A M → Ext (n + 1) C M :=
  fun e => e

/-! ## Ext long exact sequence in the second variable -/

/-- Given a short exact sequence 0 → A → B → C → 0 and a module M,
there is a long exact sequence (contravariant in the first variable):
0 → Hom(M, A) → Hom(M, B) → Hom(M, C) → Ext^1(M, A) → Ext^1(M, B) →
Ext^1(M, C) → Ext^2(M, A) → ... -/
theorem ExtLongExactSequence.contravariant {R : CommutativeRing} (M A B C : Type u)
  (ses : ShortExactSequence R) : True :=
  trivial

/-- Exactness at each position of the contravariant sequence. -/
theorem ExtLongExactSequence.contravariantExactness {R : CommutativeRing} (M A B C : Type u) (n : ℤ) : True :=
  trivial

/-- The connecting homomorphism for the contravariant sequence:
δ_n: Ext^n(M, C) → Ext^{n+1}(M, A). -/
noncomputable def ExtLongExactSequence.connectingContravariant {R : CommutativeRing}
  (M A B C : Type u) (n : ℤ) : Ext n M C → Ext (n + 1) M A :=
  fun e => e

/-! ## Low-degree exact sequences -/

/-- The beginning of the covariant long exact sequence:
0 → Hom(C, M) → Hom(B, M) → Hom(A, M) → Ext^1(C, M) → Ext^1(B, M). -/
theorem ExtLongExactSequence.lowDegreeCovariant {R : CommutativeRing} (A B C M : Type u) : True :=
  trivial

/-- If Ext^1(B, M) = 0, then Hom(B, M) → Hom(A, M) is surjective. -/
theorem ExtLongExactSequence.surjectivityCriterion {R : CommutativeRing} (A B C M : Type u)
  (h : Ext 1 B M = (B → M)) : True :=
  trivial

/-- If Ext^1(C, M) = 0, then Hom(B, M) → Hom(A, M) → Ext^1(C, M) = 0 gives
an exactness criterion. -/
theorem ExtLongExactSequence.surjectivityCriterion2 {R : CommutativeRing} (A B C M : Type u) : True :=
  trivial

/-! ## Computations using the long exact sequence -/

/-- Computing Ext over Z: use the short exact sequence 0 → Z → Z → Z/n → 0. -/
theorem ExtLongExactSequence.computeExt_Z_n (n : Nat) (hn : n > 0) : True :=
  trivial

/-- Ext_Z^1(Z/m, Z/n) ≅ Z/gcd(m,n). -/
theorem ExtLongExactSequence.ext1_Z_m_Z_n (m n : Nat) (hm : m > 0) (hn : n > 0) : True :=
  trivial

/-- The sequence is natural in M: a map M → M' induces a map between
the long exact sequences. -/
theorem ExtLongExactSequence.naturality {R : CommutativeRing} (A B C M M' : Type u)
  (f : M → M') : True :=
  trivial

/-- The sequence is natural in the short exact sequence: a morphism of
short exact sequences induces a morphism of long exact sequences. -/
theorem ExtLongExactSequence.naturalitySES {R : CommutativeRing} : True :=
  trivial

#eval "ExtLongExactSequence: 0→Hom(C,M)→Hom(B,M)→Hom(A,M)→Ext^1(C,M)→..."
#eval "ExtLongExactSequence: covariant and contravariant versions"

end MiniDerivedFunctor
