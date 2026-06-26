/-
# MiniHomologicalDimensions.Constructions.Products

Tensor products and homological dimensions.
Koszul complex as tensor product of elementary complexes.
Betti numbers of tensor products.
Mapping cones and homological dimensions.
-/

import MiniHomologicalDimensions.Morphisms.Iso
import MiniHomologicalDimensions.MiniMathKernel

namespace MiniHomologicalDimensions
open MiniHomologicalDimensions
open MiniHomologicalDimensions.MiniMathKernel

/-! ## Tensor Product of Resolutions -/

structure TensorProductResolution {R : CommutativeRing} {M N : Type u}
  (P : MinimalFreeResolution R M) (Q : MinimalFreeResolution R N) where
  totalComplex : MinimalFreeResolution R (M × N)
  component : ∀ (i j : Int), P.modules i → Q.modules j → totalComplex.modules (i + j)
  bettiAdditivity : Prop

/-! ## Koszul Complex as Tensor Product -/

structure KoszulTensorProduct (R : CommutativeRing) (xs : List R.carrier) where
  elementary : List (KoszulComplex R [xs.head?])
  total : KoszulComplex R xs
  isTensorProduct : Prop
  -- K(x₁,...,xₙ) ≅ K(x₁) ⊗ ... ⊗ K(xₙ)

def koszulIsTensorProduct : Axiom :=
  Axiom.mk "koszulIsTensorProduct" (Formula.pred 0 [])
    "K(x₁,...,xₙ) ≅ K(x₁) ⊗_R ... ⊗_R K(xₙ)"

/-! ## Betti Numbers of Tensor Product -/

structure BettiTensorProduct {R : CommutativeRing} {M N : Type u}
  (bM : Int → Nat) (bN : Int → Nat) where
  bMN : Int → Nat
  convolutionFormula : Prop
  -- β_{k}^{M⊗N} = Σ_{i+j=k} β_i^M · β_j^N

def bettiTensorProductFormula : Axiom :=
  Axiom.mk "bettiTensorProductFormula" (Formula.pred 0 [])
    "β_k^{R/(x₁,...,xₙ)} = binom(n, k) — Betti numbers of Koszul resolution"

/-! ## Projective Dimension of Tensor Products -/

def pdTensorProduct : Axiom :=
  Axiom.mk "pdTensorProduct" (Formula.pred 0 [])
    "If R is a regular local ring: pd(M ⊗_R N) ≤ pd(M) + pd(N)"

def depthTensorProduct : Axiom :=
  Axiom.mk "depthTensorProduct" (Formula.pred 0 [])
    "depth(M ⊗_R N) ≥ depth(M) + depth(N) - dim(R) — rigidity for depth over regular local rings"

/-! ## Mapping Cone and Dimension -/

structure MappingConeDimension {R : CommutativeRing} {M N : Type u}
  (P : MinimalFreeResolution R M) (Q : MinimalFreeResolution R N)
  (f : ResolutionMorphism P Q) where
  cone : MinimalFreeResolution R (M × N)
  pdBound : Prop  -- pd(cone) ≤ max(pd(M), pd(N) + 1)

def mappingConePdBound : Axiom :=
  Axiom.mk "mappingConePdBound" (Formula.pred 0 [])
    "For a chain map f: P → Q, the mapping cone has homological dimension ≤ max{pd(P), pd(Q) + 1}"

/-! ## Flat Dimension and Tensor Products -/

def flatDimTensorProduct : Axiom :=
  Axiom.mk "flatDimTensorProduct" (Formula.pred 0 [])
    "fd(M ⊗_R N) ≤ fd(M) + fd(N)"

def weakDimTensorProduct : Axiom :=
  Axiom.mk "weakDimTensorProduct" (Formula.pred 0 [])
    "w.dim(R ⊗_k S) ≤ w.dim(R) + w.dim(S) for k-algebras"

/-! ## #eval tests -/

#eval "Constructions.Products: TensorProductResolution, KoszulTensorProduct"
#eval "Constructions.Products: koszulIsTensorProduct, bettiTensorProductFormula"
#eval "Constructions.Products: pdTensorProduct, depthTensorProduct"
#eval "Constructions.Products: MappingConeDimension, flatDimTensorProduct, weakDimTensorProduct"
