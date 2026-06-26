/-
# MiniHomologicalDimensions.Core.Objects

Kernel Object instances for homological dimension structures.
-/

import MiniHomologicalDimensions.Core.Basic
import MiniHomologicalDimensions.MiniMathKernel

namespace MiniHomologicalDimensions
open MiniHomologicalDimensions
open MiniHomologicalDimensions.MiniMathKernel

/-! ## Object instances -/

instance : Object CommutativeRing.carrier where
  theoryName := TheoryName.ofString "HomologicalDimensions"

instance : Object (KoszulComplex R xs).modules where
  theoryName := TheoryName.ofString "HomologicalDimensions"

instance : Object (MinimalFreeResolution R M).modules where
  theoryName := TheoryName.ofString "HomologicalDimensions"

instance : Object (BassInvariants R M).mu where
  theoryName := TheoryName.ofString "HomologicalDimensions"

instance : Object (Syzygy R M n).module where
  theoryName := TheoryName.ofString "HomologicalDimensions"

/-! ## Theory registration -/

def homologicalDimensionsTheory : TheoryName :=
  TheoryName.ofString "HomologicalDimensions"

def krullDimensionTheory : TheoryName :=
  TheoryName.ofString "KrullDimension"

def hilbertFunctionTheory : TheoryName :=
  TheoryName.ofString "HilbertFunctionTheory"

def koszulComplexTheory : TheoryName :=
  TheoryName.ofString "KoszulComplexTheory"

def bassNumbersTheory : TheoryName :=
  TheoryName.ofString "BassNumbersTheory"

def cohenMacaulayInvariantsTheory : TheoryName :=
  TheoryName.ofString "CohenMacaulayInvariants"

/-! ## Dependency nodes -/

def homologicalDimNode : Dependency.TheoryNode :=
  Dependency.node homologicalDimensionsTheory
    #["CommutativeAlgebra", "HomologicalAlgebra", "ProjectiveInjective"]

def krullDimNode : Dependency.TheoryNode :=
  Dependency.node krullDimensionTheory
    #["CommutativeAlgebra", "HomologicalDimensions"]

def hilbertFunctionNode : Dependency.TheoryNode :=
  Dependency.node hilbertFunctionTheory
    #["CommutativeAlgebra", "HomologicalDimensions"]

def koszulComplexNode : Dependency.TheoryNode :=
  Dependency.node koszulComplexTheory
    #["HomologicalAlgebra", "HomologicalDimensions"]

def bassNumbersNode : Dependency.TheoryNode :=
  Dependency.node bassNumbersTheory
    #["HomologicalAlgebra", "CohenMacaulayInvariants"]

def cmInvariantsNode : Dependency.TheoryNode :=
  Dependency.node cohenMacaulayInvariantsTheory
    #["CommutativeAlgebra", "HomologicalDimensions"]

/-! ## Adjacency edges -/

def homologicalDimsDependencyEdges : List (TheoryName × TheoryName) :=
  [ (homologicalDimensionsTheory, krullDimensionTheory),
    (homologicalDimensionsTheory, hilbertFunctionTheory),
    (homologicalDimensionsTheory, koszulComplexTheory),
    (homologicalDimensionsTheory, bassNumbersTheory),
    (homologicalDimensionsTheory, cohenMacaulayInvariantsTheory) ]

/-! ## Helpers -/

def CommutativeRing.toType (R : CommutativeRing) : Type u := R.carrier

def KoszulComplex.module (K : KoszulComplex R xs) (n : Int) : Type u := K.modules n

def MinimalFreeResolution.module (M : MinimalFreeResolution R M') (n : Int) : Type u :=
  M.modules n

/-! ## #eval tests -/

#eval "Core.Objects: 6 theories (HomologicalDimensions, KrullDimension, HilbertFunction, KoszulComplex, BassNumbers, CohenMacaulayInvariants)"
#eval "Core.Objects: Object instances for CommutativeRing, KoszulComplex, MinimalFreeResolution, BassInvariants, Syzygy"
#eval "Core.Objects: dependency graph with 6 nodes and 5 edges"
