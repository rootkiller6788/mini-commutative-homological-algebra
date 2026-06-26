/-
# MiniHomologicalAlgebra.Properties.ClassificationData

Classification data: Cohen-Macaulay modules, Gorenstein rings,
regular sequences, Auslander-Reiten quivers, derived
classification of singularities.
-/

import MiniHomologicalAlgebra.Properties.Preservation
import MiniMathKernel

open MiniMathKernel
open MiniHomologicalAlgebra

/-! ## Cohen-Macaulay module -/

structure CohenMacaulayModule (R : CommRing) (M : Type u) where
  isCM : Prop
  depthEqualsDim : Prop
  grade : Prop

/-! ## Gorenstein ring -/

structure GorensteinRing (R : CommRing) where
  isGorenstein : Prop
  finiteInjectiveDimension : Prop
  duality : Prop  -- Matlis duality / Grothendieck duality

/-! ## Regular sequence -/

structure RegularSequence (R : CommRing) (M : Type u) where
  sequence : List R.carrier
  isRegular : Prop
  depth : ℕ
  maximal : Prop

/-! ## Complete intersection -/

structure CompleteIntersectionRing (R : CommRing) where
  isCI : Prop
  presentation : ∃ (n d : ℕ) (I : Ideal R), regularLocalRing R ∧ minimalGenerators I d

/-! ## Buchweitz's stable derived category -/

structure StableDerivedCategory (R : CommRing) where
  stableCat : DerivedCategory R
  singularityCategory : DerivedCategory R
  isOrlovEquivalence : Prop
  -- D^b_sg(R) ≅ D^b(mod-R)/Perf(R)

/-! ## Hochster-Roberts theorem data -/

structure HochsterRobertsData (R : CommRing) where
  isReesAlgebra : Prop
  invariantRing : Prop
  cohenMacaulayProperty : Prop

/-! ## Auslander-Reiten quiver data -/

structure AuslanderReitenQuiver (R : CommRing) where
  vertices : Type u
  arrows : vertices → vertices → Type u
  almostSplitSequences : ∀ (v : vertices), ShortExactSequence R
  translation : vertices → vertices
  relation : Prop

/-! ## Derived classification of singularities -/

structure SingularitiesClassification (R : CommRing) where
  adeSingularities : List (String × Type u)  -- A_n, D_n, E_6, E_7, E_8
  duValSingularities : Prop
  knorrerPeriodicity : Prop
  hochschildCohomology : Prop

/-! ## #eval tests -/

#eval "Properties.ClassificationData: CohenMacaulayModule, GorensteinRing, RegularSequence"
#eval "Properties.ClassificationData: CompleteIntersectionRing, StableDerivedCategory"
#eval "Properties.ClassificationData: HochsterRobertsData, AuslanderReitenQuiver, SingularitiesClassification"
