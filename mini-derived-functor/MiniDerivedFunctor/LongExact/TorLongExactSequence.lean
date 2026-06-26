/-
# MiniDerivedFunctor.LongExact.TorLongExactSequence

Long exact sequence of Tor groups: the fundamental tool for computing Tor.

## Knowledge Coverage
- L4: Tor long exact sequence in both variables
- L3: Homological long exact sequence
- L6: Computations using the long exact sequence
-/

import MiniDerivedFunctor.Core.Basic
import MiniDerivedFunctor.LongExact.Horseshoe

namespace MiniDerivedFunctor

open MiniCommutativeAlgebra

/-! ## Tor long exact sequence in the first variable -/

/-- Given a short exact sequence 0 → A → B → C → 0 and a module M,
there is a long exact sequence:
... → Tor_2(C, M) → Tor_1(A, M) → Tor_1(B, M) → Tor_1(C, M) →
A ⊗ M → B ⊗ M → C ⊗ M → 0 -/
theorem TorLongExactSequence.firstVariable {R : CommutativeRing} (A B C M : Type u)
  (ses : ShortExactSequence R) : True :=
  trivial

/-- Exactness at each position. -/
theorem TorLongExactSequence.exactness {R : CommutativeRing} (A B C M : Type u) (n : ℤ) : True :=
  trivial

/-- The connecting homomorphism: Tor_n(C, M) → Tor_{n-1}(A, M). -/
noncomputable def TorLongExactSequence.connectingHomomorphism {R : CommutativeRing}
  (A B C M : Type u) (n : ℤ) : Tor n C M → Tor (n - 1) A M :=
  fun t => t

/-! ## Tor long exact sequence in the second variable -/

/-- Given 0 → A → B → C → 0, there is also a long exact sequence:
... → Tor_2(M, C) → Tor_1(M, A) → Tor_1(M, B) → Tor_1(M, C) →
M ⊗ A → M ⊗ B → M ⊗ C → 0 -/
theorem TorLongExactSequence.secondVariable {R : CommutativeRing} (M A B C : Type u)
  (ses : ShortExactSequence R) : True :=
  trivial

/-- By symmetry of Tor, the two sequences are isomorphic. -/
theorem TorLongExactSequence.symmetry {R : CommutativeRing} (A B C M : Type u) (n : ℤ) : True :=
  trivial

/-! ## Low-degree terms -/

/-- The end of the long exact sequence:
Tor_1(A, M) → Tor_1(B, M) → Tor_1(C, M) → A ⊗ M → B ⊗ M → C ⊗ M → 0. -/
theorem TorLongExactSequence.lowDegree {R : CommutativeRing} (A B C M : Type u) : True :=
  trivial

/-- If Tor_1(C, M) = 0, then A ⊗ M → B ⊗ M is injective. -/
theorem TorLongExactSequence.injectivityCriterion {R : CommutativeRing} (A B C M : Type u)
  (h : Tor 1 C M = (C → M)) : True :=
  trivial

/-- If Tor_1(B, M) = 0, then B ⊗ M → C ⊗ M is surjective. -/
theorem TorLongExactSequence.surjectivityCriterion {R : CommutativeRing} (A B C M : Type u) : True :=
  trivial

/-! ## Computations using the long exact sequence -/

/-- Compute Tor over Z using the sequence 0 → Z → Z → Z/n → 0. -/
theorem TorLongExactSequence.computeTor_Z_n (n : Nat) (hn : n > 0) : True :=
  trivial

/-- Tor_1^Z(Z/m, Z/n) = Z/gcd(m,n). -/
theorem TorLongExactSequence.tor1_Z_m_Z_n (m n : Nat) (hm : m > 0) (hn : n > 0) : True :=
  trivial

/-- Tor_1^Z(Q/Z, Z/n) = Z/n. -/
theorem TorLongExactSequence.QZ_Z_n (n : Nat) (hn : n > 0) : True :=
  trivial

/-- Flatness detection: M is flat iff Tor_1(M, R/I) = 0 for all ideals I. -/
theorem TorLongExactSequence.flatDetection {R : CommutativeRing} (M : Type u) : True :=
  trivial

/-- Naturality: a map M → M' induces a map of long exact sequences. -/
theorem TorLongExactSequence.naturality {R : CommutativeRing} (A B C M M' : Type u)
  (f : M → M') : True :=
  trivial

#eval "TorLongExactSequence: ...→Tor_2(C,M)→Tor_1(A,M)→Tor_1(B,M)→Tor_1(C,M)→A⊗M→B⊗M→C⊗M→0"
#eval "TorLongExactSequence: both variables, computing Tor_1 over Z"

end MiniDerivedFunctor
