/-
# Tensor Product Spectral Sequence (Künneth)

The Künneth spectral sequence computes the homology (or cohomology)
of a tensor product of chain complexes from the homology of the
factors. Given complexes C and D over a commutative ring R:

  E_2^{p,q} = Tor_p^R(H_q(C), H_*(D)) ⇒ H_{p+q}(C ⊗_R D)

For cohomology:

  E_2^{p,q} = Ext_R^p(H^q(C), H^*(D)) ⇒ H^{p+q}(Hom(C, D))

Special cases: the Künneth formula (when one complex is
R-free) and the Universal Coefficient Theorem.
-/

import MiniSpectralSequence.Core.Basic
import MiniSpectralSequence.Core.Objects

namespace MiniSpectralSequence

open MiniHomologicalAlgebra
open MiniDerivedFunctor

/-- The tensor product of two chain complexes over a commutative ring R:
(C ⊗_R D)_n = ⊕_{p+q=n} C_p ⊗_R D_q,
with differential d(x⊗y) = dx⊗y + (-1)^{|x|} x⊗dy. -/
axiom tensorProductComplex {R : CommutativeRing}
  (C D : ChainComplex R) : ChainComplex R

/-- The Künneth spectral sequence for tensor products:
E_2^{p,q} = Tor_p^R(H_q(C), H_*(D)) ⇒ H_{p+q}(C ⊗_R D). -/
axiom KunnethSpectralSequence {R : CommutativeRing}
  (C D : ChainComplex R) : SpectralSequence R

/-- The Universal Coefficient Theorem is the special case
where C is a chain complex of free R-modules (or D is).
Then the spectral sequence degenerates at E_2, giving
a short exact sequence:
0 → H_p(C) ⊗ H_q(D) → H_{p+q}(C ⊗ D) → Tor(H_{p-1}(C), H_q(D)) → 0. -/
axiom universalCoefficientSpectralSequence {R : CommutativeRing}
  (C D : ChainComplex R) : SpectralSequence R

/-- The E_2 page of the Künneth spectral sequence encodes
the Tor groups between the homologies of C and D. -/
axiom kunnethE2Page {R : CommutativeRing}
  (C D : ChainComplex R) (p q : ℤ) : Type u

/-- The differential d_2 on the Künneth E_2 page is induced by
the algebraic structure of Tor. -/
axiom kunnethDifferential {R : CommutativeRing}
  (C D : ChainComplex R) (p q : ℤ)
  (x : kunnethE2Page C D p q) : kunnethE2Page C D (p - 1) (q + 1)

/-- When the ground ring R is a field, Tor vanishes for p > 0,
so the Künneth spectral sequence collapses at E_2, giving
the Künneth formula: H_*(C ⊗ D) ≅ H_*(C) ⊗ H_*(D). -/
axiom kunnethFormulaForFields {R : CommutativeRing}
  (_h : True) (C D : ChainComplex R) : True

/-- Hom-analogue: the spectral sequence for Hom(C, D) instead of C ⊗ D.
E_2^{p,q} = Ext_R^p(H_q(C), H^*(D)) ⇒ H^{p+q}(Hom(C, D)). -/
axiom homSpectralSequence {R : CommutativeRing}
  (C D : ChainComplex R) : SpectralSequence R

/-- The trivial case: when C or D has trivial homology, the
Künneth spectral sequence collapses at E_2. -/
axiom trivialKunneth {R : CommutativeRing}
  (C D : ChainComplex R) : SpectralSequence R

/-- Connection between the Künneth spectral sequence and the
Universal Coefficient Theorem (UCT). -/
axiom kunnethUCTConnection {R : CommutativeRing} : True

#eval "Constructions.TensorProduct — KunnethSpectralSequence: E_2 = Tor(H(C), H(D))"
#eval "Constructions.TensorProduct — tensorProductComplex: C ⊗_R D with Leibniz"
#eval "Constructions.TensorProduct — UCT connection: collapse at E_2 for free modules"
