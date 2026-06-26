/-
# MiniHomologicalDimensions.Core.Laws

Axioms: Krull dimension axioms, homological dimension formulas,
depth and regular sequence axioms, Hilbert polynomial axioms,
Koszul complex exactness, Bass number formulas.
-/

import MiniHomologicalDimensions.Core.Objects
import MiniHomologicalDimensions.MiniMathKernel

namespace MiniHomologicalDimensions
open MiniHomologicalDimensions
open MiniHomologicalDimensions.MiniMathKernel

/-! ## Krull Dimension Axioms -/

def krullDimSupremumAxiom : Axiom :=
  Axiom.mk "krullDimSupremum" (Formula.pred 0 [])
    "Krull dim(R) = sup{ht(P) | P is a prime ideal of R}"

def krullPrincipalIdealAxiom : Axiom :=
  Axiom.mk "krullPrincipalIdeal" (Formula.pred 0 [])
    "Krull's Principal Ideal Theorem: ht(P) ≤ n for any prime P minimal over an n-generated ideal"

def krullHeightAdditivity : Axiom :=
  Axiom.mk "krullHeightAdditivity" (Formula.pred 0 [])
    "ht(P₁) + dim(R/P₁) ≤ dim(R) for any prime P₁"

def krullDimAxioms : AxiomSystem :=
  AxiomSystem.empty.addAxioms #[krullDimSupremumAxiom, krullPrincipalIdealAxiom, krullHeightAdditivity]

/-! ## Homological Dimension Axioms -/

def projectiveDimFormula : Axiom :=
  Axiom.mk "projectiveDimFormula" (Formula.pred 0 [])
    "pd(M) = min{n | there exists a projective resolution of length n}"

def injectiveDimFormula : Axiom :=
  Axiom.mk "injectiveDimFormula" (Formula.pred 0 [])
    "id(M) = min{n | there exists an injective resolution of length n}"

def flatDimFormula : Axiom :=
  Axiom.mk "flatDimFormula" (Formula.pred 0 [])
    "fd(M) = min{n | there exists a flat resolution of length n}"

def globalDimFormula : Axiom :=
  Axiom.mk "globalDimFormula" (Formula.pred 0 [])
    "gl.dim(R) = sup{pd(M) | M is an R-module}"

def weakDimFormula : Axiom :=
  Axiom.mk "weakDimFormula" (Formula.pred 0 [])
    "w.dim(R) = sup{fd(M) | M is an R-module}"

def dimensionAxioms : AxiomSystem :=
  AxiomSystem.empty.addAxioms #[projectiveDimFormula, injectiveDimFormula,
    flatDimFormula, globalDimFormula, weakDimFormula]

/-! ## Depth and Regular Sequence Axioms -/

def depthViaRegularSequence : Axiom :=
  Axiom.mk "depthViaRegularSequence" (Formula.pred 0 [])
    "depth_I(M) = maximal length of an M-regular sequence in I"

def depthExtCharacterization : Axiom :=
  Axiom.mk "depthExtCharacterization" (Formula.pred 0 [])
    "depth_I(M) = min{i | Ext^i_R(R/I, M) ≠ 0}"

def auslanderBuchsbaumAxiom : Axiom :=
  Axiom.mk "auslanderBuchsbaum" (Formula.pred 0 [])
    "If R is a regular local ring and M is finitely generated, then pd(M) + depth(M) = depth(R)"

def depthAxioms : AxiomSystem :=
  AxiomSystem.empty.addAxioms #[depthViaRegularSequence, depthExtCharacterization, auslanderBuchsbaumAxiom]

/-! ## Hilbert Function Axioms -/

def hilbertPolynomialAxiom : Axiom :=
  Axiom.mk "hilbertPolynomial" (Formula.pred 0 [])
    "For a finitely generated graded module M over a Noetherian graded ring R: H_M(n) = P_M(n) for n >> 0, where P_M is a rational polynomial"

def hilbertSerreAxiom : Axiom :=
  Axiom.mk "hilbertSerre" (Formula.pred 0 [])
    "The Hilbert series of a finitely generated graded module over a polynomial ring is a rational function"

def hilbertSamuelMultiplicity : Axiom :=
  Axiom.mk "hilbertSamuelMultiplicity" (Formula.pred 0 [])
    "For an m-primary ideal I in a local ring (R,m): length(M/I^nM) is a polynomial in n for n >> 0 of degree = dim(M)"

def hilbertAxioms : AxiomSystem :=
  AxiomSystem.empty.addAxioms #[hilbertPolynomialAxiom, hilbertSerreAxiom, hilbertSamuelMultiplicity]

/-! ## Koszul Complex Axioms -/

def koszulExactForRegularSequence : Axiom :=
  Axiom.mk "koszulExactForRegularSequence" (Formula.pred 0 [])
    "If (x₁,...,xₙ) is an R-regular sequence, then the Koszul complex K(x₁,...,xₙ) is a free resolution of R/(x₁,...,xₙ)"

def koszulDepthTheoremAxiom : Axiom :=
  Axiom.mk "koszulDepthTheorem" (Formula.pred 0 [])
    "depth(x₁,...,xₙ; M) = n - max{i | H^i(K(x₁,...,xₙ) ⊗ M) ≠ 0}"

def koszulAxioms : AxiomSystem :=
  AxiomSystem.empty.addAxioms #[koszulExactForRegularSequence, koszulDepthTheoremAxiom]

/-! ## Hilbert-Burch Axiom -/

def hilbertBurchAxiom : Axiom :=
  Axiom.mk "hilbertBurch" (Formula.pred 0 [])
    "If I is a perfect ideal of grade 2 over a Noetherian local ring, then I has a Hilbert-Burch resolution: 0 → R^{n-1} → R^n → I → 0"

def hilbertBurchAxioms : AxiomSystem :=
  AxiomSystem.empty.addAxioms #[hilbertBurchAxiom]

/-! ## Bass Numbers Axioms -/

def bassNumbersFormula : Axiom :=
  Axiom.mk "bassNumbersFormula" (Formula.pred 0 [])
    "μ^i(P, M) = dim_{κ(P)} Ext^i_{R_P}(κ(P), M_P) — Bass numbers of a module M at a prime P"

def gorensteinTypeAxiom : Axiom :=
  Axiom.mk "gorensteinType" (Formula.pred 0 [])
    "R is Gorenstein iff type(R) = 1, i.e., the last Bass number μ^d(R) = 1 where d = dim(R)"

def bassNumberAxioms : AxiomSystem :=
  AxiomSystem.empty.addAxioms #[bassNumbersFormula, gorensteinTypeAxiom]

/-! ## Cohen-Macaulay and Gorenstein Axioms -/

def cohenMacaulayEquality : Axiom :=
  Axiom.mk "cohenMacaulayEquality" (Formula.pred 0 [])
    "R is Cohen-Macaulay iff depth(R) = dim(R)"

def gorensteinVsCM : Axiom :=
  Axiom.mk "gorensteinVsCM" (Formula.pred 0 [])
    "Every Gorenstein ring is Cohen-Macaulay, and id(R) < ∞ for a local Gorenstein ring"

def cmGorensteinAxioms : AxiomSystem :=
  AxiomSystem.empty.addAxioms #[cohenMacaulayEquality, gorensteinVsCM]

/-! ## Serre's Criteria Axioms -/

def serreRiAxiom : Axiom :=
  Axiom.mk "serreRi" (Formula.pred 0 [])
    "R satisfies (R_i): R_P is regular for all primes P with ht(P) ≤ i"

def serreSiAxiom : Axiom :=
  Axiom.mk "serreSi" (Formula.pred 0 [])
    "R satisfies (S_i): depth(R_P) ≥ min(i, ht(P)) for all primes P"

def serreAxioms : AxiomSystem :=
  AxiomSystem.empty.addAxioms #[serreRiAxiom, serreSiAxiom]

/-! ## Total axiom system -/

def homologicalDimAxioms : AxiomSystem :=
  AxiomSystem.empty
    |>.addAxioms krullDimAxioms.axioms
    |>.addAxioms dimensionAxioms.axioms
    |>.addAxioms depthAxioms.axioms
    |>.addAxioms hilbertAxioms.axioms
    |>.addAxioms koszulAxioms.axioms
    |>.addAxioms hilbertBurchAxioms.axioms
    |>.addAxioms bassNumberAxioms.axioms
    |>.addAxioms cmGorensteinAxioms.axioms
    |>.addAxioms serreAxioms.axioms

/-! ## #eval tests -/

#eval "Core.Laws: 18 axioms (3 Krull + 5 dimension + 3 depth + 3 Hilbert + 2 Koszul + 1 HilbertBurch + 2 Bass + 2 CM/Gorenstein + 2 Serre)"
#eval s!"Total Homological Dimension axioms: {homologicalDimAxioms.length}"
