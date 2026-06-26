/-
# MiniHomologicalDimensions.Bridges.ToAlgebra

Bridge: homological dimensions to algebraic number theory,
class field theory, Dedekind domains.
Krull dimension of rings of integers, homological dimension
of Dedekind domains, class groups and cohomology.
-/

import MiniHomologicalDimensions.Theorems.Main
import MiniHomologicalDimensions.MiniMathKernel

namespace MiniHomologicalDimensions
open MiniHomologicalDimensions
open MiniHomologicalDimensions.MiniMathKernel

/-! ## Dedekind Domain Has Global Dimension 1 -/

def dedekindGlobalDimOne : Axiom :=
  Axiom.mk "dedekindGlobalDimOne" (Formula.pred 0 [])
    "If R is a Dedekind domain (not a field), then gl.dim(R) = 1"

def dedekindProjectiveDim : Axiom :=
  Axiom.mk "dedekindProjectiveDim" (Formula.pred 0 [])
    "Over a Dedekind domain: every finitely generated torsion-free module is projective, so pd(M) ≤ 1 for all f.g. modules M"

/-! ## Regular Local Rings of Integers -/

def ringOfIntegersRegular : Axiom :=
  Axiom.mk "ringOfIntegersRegular" (Formula.pred 0 [])
    "The ring of integers O_K of a number field K is a Dedekind domain, hence regular in codimension 1; localizations at primes are DVRs"

def dvrGlobalDimOne : Axiom :=
  Axiom.mk "dvrGlobalDimOne" (Formula.pred 0 [])
    "A DVR (local Dedekind domain, not a field) has gl.dim = 1 (and is regular of dimension 1)"

/-! ## Class Group and Picard Group -/

structure PicardGroup (R : CommutativeRing) where
  Pic : Type u
  isClassGroup : Prop
  torsion : Prop

def picardGroupDimOne : Axiom :=
  Axiom.mk "picardGroupDimOne" (Formula.pred 0 [])
    "For a Dedekind domain R: the class group Cl(R) ≅ Pic(R); Cl(R) is finite for rings of integers of number fields"

/-! ## Artin-Rees and Filtrations -/

def artinReesLemmaDim : Axiom :=
  Axiom.mk "artinReesLemmaDim" (Formula.pred 0 [])
    "In a Noetherian ring, the Artin-Rees lemma implies that I-adic completions are flat and preserve depth"

/-! ## Krull Dimension in Number Theory -/

def krullDimDedekindDomain : Axiom :=
  Axiom.mk "krullDimDedekindDomain" (Formula.pred 0 [])
    "Every Dedekind domain has Krull dimension 1 (every non-zero prime is maximal)"

def krullDimFactorizationDomain : Axiom :=
  Axiom.mk "krullDimFactorizationDomain" (Formula.pred 0 [])
    "In a unique factorization domain of dimension > 1, height-1 primes are principal (and correspond to irreducible elements)"

/-! ## Hilbert Basis and Noetherianity -/

def noetherianPolynomialRing : Axiom :=
  Axiom.mk "noetherianPolynomialRing" (Formula.pred 0 [])
    "If R is Noetherian, then R[X] is Noetherian and dim(R[X]) = dim(R) + 1 (Hilbert Basis Theorem applies)"

/-! ## P-adic Valuations and Completions -/

def padicCompletionDim : Axiom :=
  Axiom.mk "padicCompletionDim" (Formula.pred 0 [])
    "Ẑ_p (the p-adic completion of Z) is a DVR of dimension 1; dim(Ẑ_p) = dim(Z_p) = 1"

/-! ## Dedekind Zeta and Homological Invariants -/

def dedekindZetaAndClassNumber : Axiom :=
  Axiom.mk "dedekindZetaAndClassNumber" (Formula.pred 0 [])
    "The class number formula links the residue of ζ_K(s) at s=1 with the class number, regulator, and discriminant"

/-! ## #eval tests -/

#eval "Bridges.ToAlgebra: dedekindGlobalDimOne, dedekindProjectiveDim"
#eval "Bridges.ToAlgebra: ringOfIntegersRegular, dvrGlobalDimOne"
#eval "Bridges.ToAlgebra: PicardGroup, artinReesLemma, krullDimDedekindDomain"
#eval "Bridges.ToAlgebra: noetherianPolynomialRing, padicCompletionDim, dedekindZeta"
