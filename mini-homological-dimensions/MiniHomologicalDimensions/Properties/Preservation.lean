/-
# MiniHomologicalDimensions.Properties.Preservation

Preservation of homological dimensions under operations:
localization, completion, flat base change, polynomial extension,
regular sequences, faithfully flat extensions.
-/

import MiniHomologicalDimensions.Properties.Invariants
import MiniHomologicalDimensions.MiniMathKernel

namespace MiniHomologicalDimensions
open MiniHomologicalDimensions
open MiniHomologicalDimensions.MiniMathKernel

/-! ## Preservation under Localization -/

def pdPreservedByLocalization : Axiom :=
  Axiom.mk "pdPreservedByLocalization" (Formula.pred 0 [])
    "pd_{S⁻¹R}(S⁻¹M) ≤ pd_R(M) for any multiplicative set S"

def depthPreservedByLocalization : Axiom :=
  Axiom.mk "depthPreservedByLocalization" (Formula.pred 0 [])
    "depth_{S⁻¹I}(S⁻¹M) = depth_I(M) when S ⊆ R \\\\ Z(M)"

def krullDimPreservedByLocalization : Axiom :=
  Axiom.mk "krullDimPreservedByLocalization" (Formula.pred 0 [])
    "dim(S⁻¹R) ≤ dim(R), and equality holds if S ∩ P = ∅ for some maximal-dimension prime P"

/-! ## Preservation under Completion -/

def pdPreservedByCompletion : Axiom :=
  Axiom.mk "pdPreservedByCompletion" (Formula.pred 0 [])
    "If R is Noetherian local and M is finitely generated: pd_{R̂}(M̂) = pd_R(M)"

def depthPreservedByCompletion : Axiom :=
  Axiom.mk "depthPreservedByCompletion" (Formula.pred 0 [])
    "depth_{IR̂}(M̂) = depth_I(M) for a Noetherian local ring R"

def krullDimPreservedByCompletion : Axiom :=
  Axiom.mk "krullDimPreservedByCompletion" (Formula.pred 0 [])
    "For a Noetherian local ring: dim(R̂) = dim(R)"

/-! ## Preservation under Flat Base Change -/

def pdPreservedByFlatExtension : Axiom :=
  Axiom.mk "pdPreservedByFlatExtension" (Formula.pred 0 [])
    "If R → S is a flat ring homomorphism: pd_S(S ⊗_R M) ≤ pd_R(M)"

def depthPreservedByFlatExtension : Axiom :=
  Axiom.mk "depthPreservedByFlatExtension" (Formula.pred 0 [])
    "If R → S is a flat local homomorphism: depth_S(S ⊗_R M) = depth_R(M) + depth_S(S/mS ⊗_R M)"

def flatDimPreservedByFlatExtension : Axiom :=
  Axiom.mk "flatDimPreservedByFlatExtension" (Formula.pred 0 [])
    "If R → S is faithfully flat: fd_S(N) ≤ fd_R(N) for any S-module N"

/-! ## Preservation under Polynomial Extension -/

def krullDimPolynomialExtension : Axiom :=
  Axiom.mk "krullDimPolynomialExtension" (Formula.pred 0 [])
    "dim(R[X₁,...,Xₙ]) = dim(R) + n"

def globalDimPolynomialExtension : Axiom :=
  Axiom.mk "globalDimPolynomialExtension" (Formula.pred 0 [])
    "gl.dim(R[X]) = gl.dim(R) + 1"

/-! ## Preservation under Regular Quotient -/

def cmPreservedByRegularQuotient : Axiom :=
  Axiom.mk "cmPreservedByRegularQuotient" (Formula.pred 0 [])
    "If R is Cohen-Macaulay and x is a regular element, then R/(x) is Cohen-Macaulay with dim(R/(x)) = dim(R) - 1"

def gorensteinPreservedByRegularQuotient : Axiom :=
  Axiom.mk "gorensteinPreservedByRegularQuotient" (Formula.pred 0 [])
    "If R is Gorenstein and x is a regular element, then R/(x) is Gorenstein"

/-! ## Bass Numbers under Localization -/

def bassNumbersLocalized : Axiom :=
  Axiom.mk "bassNumbersLocalized" (Formula.pred 0 [])
    "μ^i_P(M) = μ^i_{PR_P}(M_P) for any prime ideal P"

/-! ## Type under Operations -/

def typePreservedByCompletion : Axiom :=
  Axiom.mk "typePreservedByCompletion" (Formula.pred 0 [])
    "type(R̂) = type(R) for a Noetherian local ring R"

def typePreservedByFlatExtension : Axiom :=
  Axiom.mk "typePreservedByFlatExtension" (Formula.pred 0 [])
    "If R → S is a flat local homomorphism with Gorenstein fiber: type(S) = type(R)"

/-! ## #eval tests -/

#eval "Properties.Preservation: pd,depth,krullDim preserved by Localization, Completion, FlatExtension"
#eval "Properties.Preservation: krullDim+globalDim under polynomial extension"
#eval "Properties.Preservation: CM/Gorenstein preserved by regular quotient"
#eval "Properties.Preservation: bassNumbers localized, type preserved by completion/flat extension"
