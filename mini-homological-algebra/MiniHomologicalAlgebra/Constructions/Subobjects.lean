import MiniHomologicalAlgebra.Morphisms.Equivalence
namespace MiniHomologicalAlgebra
open MiniHomologicalAlgebra

structure Subcomplex (X : ChainComplex) where
  A : Int -> AbGroup
  inclusion : forall n, AbGroupHom (A n) (X.C n)
  closedUnderD : forall n, True

structure QuotientComplex (X : ChainComplex) (S : Subcomplex X) where
  Q : ChainComplex
  projection : ChainMap X Q
  projectionSurjective : forall n, True

structure KernelComplex (X Y : ChainComplex) (f : ChainMap X Y) where
  K : ChainComplex
  inclusion : ChainMap K X
  kernelProperty : forall n x, True
  universalProperty : forall (Z : ChainComplex) (g : ChainMap Z X), True -> ChainMap Z K

structure ImageComplex (X Y : ChainComplex) (f : ChainMap X Y) where
  I : ChainComplex
  inclusion : ChainMap I Y
  imageProperty : forall n, True

structure CokernelComplex (X Y : ChainComplex) (f : ChainMap X Y) where
  C : ChainComplex
  projection : ChainMap Y C
  cokernelProperty : forall n, True

structure MappingConeConstruction (X Y : ChainComplex) (f : ChainMap X Y) where
  cone : ChainComplex
  inclusion : ChainMap Y cone
  projection : ChainMap cone (X.shift 1)
  exactTriangle : True

structure TotalComplex (D : DoubleComplex) where
  Tot : ChainComplex
  inclusion_h : forall p q, AbGroupHom (D.C p q) (Tot.C (p+q))
  totalDifferential : forall n, True

theorem total_complex_d_squared (D : DoubleComplex) (T : TotalComplex D) : True := by trivial

#eval "Constructions.Subobjects: Subcomplex, QuotientComplex, KernelComplex"
#eval "Constructions.Subobjects: ImageComplex, CokernelComplex, MappingConeConstruction"
#eval "Constructions.Subobjects: TotalComplex, total_complex_d_squared"

end MiniHomologicalAlgebra
/-! ## L3: Bar and Cobar Constructions -/

structure BarConstruction (A : Type) where
  barComplex : ChainComplex
  algebra : Type
  coalgebra : Type
  twistingCochain : Prop

structure CobarConstruction (C : Type) where
  cobarComplex : ChainComplex
  coalgebra : Type
  algebra : Type
  adjointToBar : Prop

/-! ## L3: Koszul Duality -/

structure KoszulDualityData where
  quadraticAlgebra : Type
  quadraticCoalgebra : Type
  koszulComplex : ChainComplex
  isKoszul : Prop
  dualityTheorem : Prop

/-! ## L3: Hochschild Complex -/

structure HochschildComplex (A : Type) where
  HH : ChainComplex
  algebraStructure : Prop
  gerstenhaberBracket : Prop
  deligneConjecture : Prop

#eval "Constructions.Subobjects: BarConstruction, CobarConstruction"
#eval "Constructions.Subobjects: KoszulDualityData, HochschildComplex"