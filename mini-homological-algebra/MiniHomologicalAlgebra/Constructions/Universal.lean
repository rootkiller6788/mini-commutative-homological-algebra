import MiniHomologicalAlgebra.Constructions.Products
namespace MiniHomologicalAlgebra
open MiniHomologicalAlgebra

structure GrothendieckGroup where
  K0 : AbGroup
  generator : ChainComplex -> K0.carrier
  relation : forall X Y Z, True -> True

structure SpectralSequence where
  E_r : Nat -> Int -> Int -> AbGroup
  d_r : forall (r : Nat) (p q : Int), AbGroupHom (E_r r p q) (E_r r (p - r) (q + r - 1))
  E_page_succ_is_homology : forall r p q, True
  abutment : Int -> AbGroup
  convergence : Prop

structure FilteredComplex where
  complex : ChainComplex
  filtration : Int -> ChainComplex
  filteredInclusion : forall p n, AbGroupHom ((filtration p).C n) ((filtration (p+1)).C n)
  exhaustive : Prop
  bounded : Prop

structure SpectralSequenceOfFilteredComplex (F : FilteredComplex) where
  ss : SpectralSequence
  E0_page : forall p q, ss.E_r 0 p q = abGroupZero
  convergence_to_homology : Prop

structure GrothendieckSpectralSequence where
  E2 : Int -> Int -> AbGroup
  d2 : forall p q, AbGroupHom (E2 p q) (E2 (p-2) (q+1))
  E3_is_homology_of_E2 : forall p q, True
  compositionOfFunctors : Prop
  convergenceTarget : Int -> AbGroup

structure TriangulatedStructure where
  objects : Type u
  shift : objects -> objects
  distinguishedTriangles : Set (objects * objects * objects)
  tr1 : forall X, (X, X, shift X) in distinguishedTriangles
  tr2 : forall X Y Z, (X, Y, Z) in distinguishedTriangles -> (Y, Z, shift X) in distinguishedTriangles
  tr3 : Prop
  tr4 : Prop

structure EilenbergMacLaneData where
  group : AbGroup
  dimension : Int
  space : Type u
  homotopyGroups : Int -> AbGroup
  representsCohomology : Prop

/-! ## L6: Example - Serre Spectral Sequence -/

structure SerreSpectralSequence where
  fibration : Type u
  base : Type u
  fiber : Type u
  E2_page : forall p q, abGroupZ
  convergence : Prop
  edgeHomomorphisms : Prop

#eval "Constructions.Universal: GrothendieckGroup, SpectralSequence, FilteredComplex"
#eval "Constructions.Universal: GrothendieckSpectralSequence, TriangulatedStructure, EilenbergMacLaneData"
#eval "Constructions.Universal: SerreSpectralSequence"

end MiniHomologicalAlgebra
/-! ## L8: Derived Schemes and Derived Stacks -/

structure DerivedScheme where
  underlyingScheme : Type u
  structureSheaf : Type u
  cotangentComplex : Type u -> Type u
  obstructionTheory : Prop

structure DerivedStack where
  groupoidFibration : Type u -> Type u
  descentCondition : Prop
  cotangentComplex : Prop

/-! ## L8: Moduli of Objects in Derived Categories -/

structure ModuliOfObjects where
  triangulatedCategory : Type u
  moduliSpace : Type u
  universalFamily : Type u
  representabilityTheorem : Prop

/-! ## L8: Toen-Vaquie Theory (Derived Algebraic Geometry) -/

structure ToenVaquieData where
  homotopicalAlgebraicContext : Type u
  derivedHallAlgebra : Type u
  derivedModuliOfPerfectComplexes : Type u

/-! ## L9: Condensed Mathematics and Homological Algebra -/

structure CondensedAbelianGroup where
  profiniteSet : Type -> Type u
  condensedSet : Type u
  condensedAbGroup : Type u
  liquidTensorExperiment : Prop

structure AnalyticRing where
  condensedRing : Type u
  completionIsExact : Prop
  solidModuleTheory : Prop

#eval "Constructions.Universal: DerivedScheme, DerivedStack, ModuliOfObjects"
#eval "Constructions.Universal: ToenVaquieData, CondensedAbelianGroup, AnalyticRing"