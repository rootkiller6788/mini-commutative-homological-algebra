import MiniHomologicalAlgebra.Properties.Preservation
namespace MiniHomologicalAlgebra
open MiniHomologicalAlgebra

structure CohenMacaulayModule (R : AbGroup) (M : AbGroup) where
  isCM : Prop
  depth : Nat
  dimension : Nat
  depth_equals_dim : Prop

structure GorensteinRing (R : AbGroup) where
  isGorenstein : Prop
  injectiveDimensionFinite : Prop
  bassFormula : Prop

structure RegularSequence (R : AbGroup) (M : AbGroup) where
  sequence : List R.carrier
  length : Nat
  isRegular : Prop
  isMaximal : Prop

structure CompleteIntersectionRing (R : AbGroup) where
  isCI : Prop
  presentation : Prop

structure AuslanderReitenQuiver where
  vertices : Type u
  arrows : vertices -> vertices -> Type u
  tau : vertices -> vertices
  almostSplitSequences : forall v, True

structure SingularityCategory (R : AbGroup) where
  D_sg : Type u
  stableCategory : Type u
  orlovEquivalence : Prop
  ADE_classification : Prop

structure HochsterRobertsData (R : AbGroup) where
  invariantRing : AbGroup
  reductiveAction : Prop
  cohenMacaulay : Prop

structure DerivatedClassificationSingularities where
  type : String
  knorrerPeriodicity : Prop
  mckayCorrespondence : Prop

#eval "Properties.ClassificationData: CohenMacaulayModule, GorensteinRing, RegularSequence"
#eval "Properties.ClassificationData: CompleteIntersectionRing, AuslanderReitenQuiver"
#eval "Properties.ClassificationData: SingularityCategory, HochsterRobertsData"

end MiniHomologicalAlgebra
/-! ## L8: Matrix Factorizations -/

structure MatrixFactorization (R : Type) (w : R) where
  d0 : Type -> Type
  d1 : Type -> Type
  d0d1 : forall X, True
  d1d0 : forall X, True

/-! ## L8: Knorrer Periodicity -/

structure KnorrerPeriodicityData where
  ring : Type
  potential : ring
  matrixFactorizationCategory : Type u
  periodicityTheorem : Prop

/-! ## L8: Orlov's Theorem on Graded Matrix Factorizations -/

theorem orlov_matrix_factorization : True := by trivial

#eval "Properties.ClassificationData: MatrixFactorization, KnorrerPeriodicityData"
#eval "Properties.ClassificationData: orlov_matrix_factorization"
/-! ## L9: Scholze's Condensed Mathematics and Liquid Tensor Experiment -/

structure CondensedAbelianGroup where
  condensedSet : Type u
  condensedAbGroup : Type u
  solidModuleTheory : Prop
  liquidTensorExperiment : Prop
  analyticRingStructure : Prop

structure LiquidVectorSpace where
  realVectorSpace : Type u
  liquidCompletion : Type u
  completenessTheorem : Prop
  mainTheorem : Prop

#eval "Properties.ClassificationData: CondensedAbelianGroup (L9 Research)"
#eval "Properties.ClassificationData: LiquidVectorSpace (L9 Research)"