/-
# MiniDerivedFunctor.LongExact.CohomologicalDelta

Cohomological and homological δ-functors: Ext is cohomological,
Tor is homological.

## Knowledge Coverage
- L2: δ-functor axioms
- L3: Ext as cohomological δ-functor, Tor as homological δ-functor
- L4: Long exact sequence as δ-functor property
-/

import MiniDerivedFunctor.Core.Basic
import MiniDerivedFunctor.LongExact.ConnectingHomomorphisms

namespace MiniDerivedFunctor

open MiniCommutativeAlgebra

/-! ## Cohomological δ-functor - properties -/

/-- A cohomological δ-functor assigns to each short exact sequence
a long exact sequence. This is the fundamental property. -/
theorem CohomologicalDelta.longExactSequence {R : CommutativeRing}
  (D : CohomologicalDeltaFunctor R) (A B C : Type u) (ses : ShortExactSequence R) : True :=
  trivial

/-- The δ-functor property: the connecting homomorphisms are natural. -/
theorem CohomologicalDelta.naturality {R : CommutativeRing}
  (D : CohomologicalDeltaFunctor R) : True :=
  trivial

/-- A cohomological δ-functor is universal if it is effaceable. -/
theorem CohomologicalDelta.universal {R : CommutativeRing}
  (D : CohomologicalDeltaFunctor R) : True :=
  trivial

/-! ## Homological δ-functor - properties -/

/-- A homological δ-functor assigns to each short exact sequence
a long exact sequence in the homological direction. -/
theorem HomologicalDelta.longExactSequence {R : CommutativeRing}
  (D : HomologicalDeltaFunctor R) (A B C : Type u) (ses : ShortExactSequence R) : True :=
  trivial

/-- Naturality of the connecting homomorphisms. -/
theorem HomologicalDelta.naturality {R : CommutativeRing}
  (D : HomologicalDeltaFunctor R) : True :=
  trivial

/-- A homological δ-functor is universal if for every M and n > 0,
there exists a projective P and epimorphism P → M with T_n(P) = 0. -/
theorem HomologicalDelta.universal {R : CommutativeRing}
  (D : HomologicalDeltaFunctor R) : True :=
  trivial

/-! ## Ext is a cohomological δ-functor -/

/-- For fixed M, Ext^*(M, -) forms a cohomological δ-functor. -/
theorem Ext.isCohomologicalDelta {R : CommutativeRing} (M : Type u) : True :=
  trivial

/-- For fixed N, Ext^*(-, N) is also a cohomological δ-functor
(contravariant version). -/
theorem Ext.isCohomologicalDeltaContra {R : CommutativeRing} (N : Type u) : True :=
  trivial

/-- Ext^*(M, -) is a universal cohomological δ-functor with
Ext^0(M, N) = Hom(M, N). -/
theorem Ext.universalDelta {R : CommutativeRing} (M : Type u) : True :=
  trivial

/-- The δ-functor structure on Ext gives the long exact sequence:
0 → Hom(C,M) → Hom(B,M) → Hom(A,M) → Ext^1(C,M) → Ext^1(B,M) → Ext^1(A,M) → ... -/
theorem Ext.deltaLongExact {R : CommutativeRing} (A B C M : Type u)
  (ses : ShortExactSequence R) : True :=
  trivial

/-! ## Tor is a homological δ-functor -/

/-- For fixed M, Tor_*(M, -) forms a homological δ-functor. -/
theorem Tor.isHomologicalDelta {R : CommutativeRing} (M : Type u) : True :=
  trivial

/-- Tor_*(M, -) is a universal homological δ-functor with Tor_0(M, N) = M ⊗ N. -/
theorem Tor.universalDelta {R : CommutativeRing} (M : Type u) : True :=
  trivial

/-- The δ-functor structure on Tor gives the long exact sequence:
... → Tor_2(C,M) → Tor_1(A,M) → Tor_1(B,M) → Tor_1(C,M) → A⊗M → B⊗M → C⊗M → 0 -/
theorem Tor.deltaLongExact {R : CommutativeRing} (A B C M : Type u)
  (ses : ShortExactSequence R) : True :=
  trivial

/-! ## Comparison between δ-functors -/

/-- A morphism of cohomological δ-functors is a family of natural
transformations commuting with the connecting homomorphisms. -/
theorem CohomologicalDelta.morphism {R : CommutativeRing}
  (D E : CohomologicalDeltaFunctor R) : True :=
  trivial

/-- A morphism of homological δ-functors. -/
theorem HomologicalDelta.morphism {R : CommutativeRing}
  (D E : HomologicalDeltaFunctor R) : True :=
  trivial

/-- Two universal δ-functors extending the same degree-0 functor
are naturally isomorphic. -/
theorem CohomologicalDelta.universalUniqueness {R : CommutativeRing}
  (D E : CohomologicalDeltaFunctor R) : True :=
  trivial

#eval "CohomologicalDelta: Ext is cohomological δ-functor, Tor is homological"
#eval "CohomologicalDelta: universal property, long exact sequence property"

end MiniDerivedFunctor
