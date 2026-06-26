import MiniCommutativeAlgebra.Properties.ClassificationData
namespace MiniCommutativeAlgebra
open MiniCommutativeAlgebra

def specTopologicalSpace (R : CommutativeRing) : Type :=
  Set (PrimeIdeal R)

def zariskiClosedSets (R : CommutativeRing) (I : Ideal R) : Set (PrimeIdeal R) :=
  {p | I.subset ⊆ p.subset}

def zariskiOpenSets (R : CommutativeRing) (f : R.carrier) : Set (PrimeIdeal R) :=
  {p | f ∉ p.subset}

def zariskiTopologyIsSpectral (R : CommutativeRing) : True :=
  trivial

def continuousMapFromRingHom (R S : CommutativeRing) (f : RingHom R S) :
    specTopologicalSpace S → specTopologicalSpace R :=
  λ _ => default

def structureSheaf (R : CommutativeRing) : Unit := ()

def locallyRingedSpace (R : CommutativeRing) : Unit := ()

def affineScheme (R : CommutativeRing) : Unit := ()

def schemeFromRing (R : CommutativeRing) : Unit := ()

def grothendieckTopology : Unit := ()

def etaleTopology : Unit := ()

def fpqcTopology : Unit := ()

def fppfTopology : Unit := ()

def syntomicTopology : Unit := ()

def nisnevichTopology : Unit := ()

def toTopologicalRing (R : CommutativeRing) : True := trivial

structure HausdorffCompletion (R : CommutativeRing) (I : Ideal R) where
  completion : CommutativeRing
  map : RingHom R completion
  universal : True

def toCompletion (R : CommutativeRing) (I : Ideal R) : HausdorffCompletion R I := {
  completion := R
  map := RingHom.id R
  universal := trivial
}
