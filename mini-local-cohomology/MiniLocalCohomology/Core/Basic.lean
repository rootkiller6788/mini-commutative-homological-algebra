import MiniCommutativeAlgebra.Core.Basic
import MiniDerivedFunctor.Core.Basic
namespace MiniLocalCohomology
open MiniCommutativeAlgebra
open MiniDerivedFunctor

structure LocalCohomologyModule (R : CommutativeRing) (I : R.carrier) where
  M : Type u
  cohomology : Int → Type u

noncomputable def localCohomology {R : CommutativeRing} (I : R.carrier) (M : Type u) (n : Int) : Type := M

def depth (R : CommutativeRing) (I : R.carrier) (M : Type u) : Int := 0
def cohomologicalDimension (R : CommutativeRing) (I : R.carrier) : Int := 0

def artinianRing (R : CommutativeRing) : Prop := True
def grothendieckVanishing : Prop := True
def hartshorneLichtenbaum : Prop := True
def localDuality : Prop := True

#eval "LocalCohomology, depth, cohomological dimension, Grothendieck Vanishing"
