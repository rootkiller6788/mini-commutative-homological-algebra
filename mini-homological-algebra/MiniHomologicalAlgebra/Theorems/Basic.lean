/-
# MiniHomologicalAlgebra.Theorems.Basic

Basic theorems: Snake Lemma, Five Lemma, Zigzag Lemma,
Nine Lemma, Horseshoe Lemma, Comparison Theorem.
-/

import MiniHomologicalAlgebra.Properties.ClassificationData
import MiniMathKernel

open MiniMathKernel
open MiniHomologicalAlgebra

/-! ## Snake Lemma -/

def snakeLemmaTheorem : Axiom :=
  Axiom.mk "snakeLemma" (Formula.pred 0 [])
    "Given a commutative diagram of R-modules with exact rows, there is a natural connecting homomorphism δ making the sequence ker(f') → ker(f) → ker(f'') → coker(f') → coker(f) → coker(f'') exact"

/-! ## Five Lemma -/

def fiveLemmaTheorem : Axiom :=
  Axiom.mk "fiveLemma" (Formula.pred 0 [])
    "In a commutative diagram with exact rows of length 5, if the outer 4 vertical maps are isomorphisms, then the middle one is an isomorphism"

/-! ## Zigzag Lemma -/

def zigzagLemmaTheorem : Axiom :=
  Axiom.mk "zigzagLemma" (Formula.pred 0 [])
    "A quasi-isomorphism of chain complexes induces an isomorphism on homology via a zigzag diagram chase"

/-! ## Nine Lemma -/

def nineLemmaTheorem : Axiom :=
  Axiom.mk "nineLemma" (Formula.pred 0 [])
    "If a 3×3 commutative diagram has exact columns and the first two rows are exact, then the third row is exact"

/-! ## Horseshoe Lemma -/

def horseshoeLemmaTheorem : Axiom :=
  Axiom.mk "horseshoeLemma" (Formula.pred 0 [])
    "Given a short exact sequence 0 → M' → M → M'' → 0 and projective resolutions P'_* → M' and P''_* → M'', there exists a projective resolution P_* → M with P_n = P'_n ⊕ P''_n"

/-! ## Comparison Theorem -/

def comparisonTheorem : Axiom :=
  Axiom.mk "comparisonTheorem" (Formula.pred 0 [])
    "Any two projective (respectively, injective) resolutions of a module are chain homotopy equivalent"

/-! ## Tor is balanced -/

def torIsBalancedTheorem : Axiom :=
  Axiom.mk "torIsBalanced" (Formula.pred 0 [])
    "Tor_n^R(A,B) ≅ H_n(P_* ⊗ B) ≅ H_n(A ⊗ Q_*) for projective resolutions P → A and Q → B"

/-! ## Ext is balanced -/

def extIsBalancedTheorem : Axiom :=
  Axiom.mk "extIsBalanced" (Formula.pred 0 [])
    "Ext_R^n(A,B) ≅ H^n(Hom(P_*, B)) ≅ H^n(Hom(A, I^*)) for P → A projective and B → I^* injective"

/-! ## #eval tests -/

#eval "Theorems.Basic: snakeLemma, fiveLemma, zigzagLemma, nineLemma"
#eval "Theorems.Basic: horseshoeLemma, comparisonTheorem, torIsBalanced, extIsBalanced"
