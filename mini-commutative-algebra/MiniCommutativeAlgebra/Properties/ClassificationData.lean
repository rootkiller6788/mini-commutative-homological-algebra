import MiniCommutativeAlgebra.Properties.Preservation
namespace MiniCommutativeAlgebra
open MiniCommutativeAlgebra

inductive RingClass : Type where
  | field
  | dvr
  | dedekindDomain
  | pid
  | ufd
  | noetherian
  | artinian
  | local
  | semilocal
  | regular
  | completeIntersection
  | gorenstein
  | cohenMacaulay
  | reduced
  | integrallyClosed
  | normal
  deriving BEq

def classifyRing (R : CommutativeRing) : List RingClass :=
  []

def isClass (R : CommutativeRing) (c : RingClass) : Prop :=
  match c with
  | .field => False
  | .dvr => False
  | .dedekindDomain => isDedekindDomain R
  | .pid => isPID R
  | .ufd => isUFD R
  | .noetherian => isNoetherian R
  | .artinian => isArtinian R
  | .local => False
  | .semilocal => False
  | .regular => isRegular R
  | .completeIntersection => isCompleteIntersection R
  | .gorenstein => isGorenstein R
  | .cohenMacaulay => isCohenMacaulay R
  | .reduced => isReduced R
  | .integrallyClosed => isIntegrallyClosed R
  | .normal => True

structure ClassInclusion (c₁ c₂ : RingClass) where
  implies : ∀ R, isClass R c₁ → isClass R c₂

def field_is_dedekind : ClassInclusion .field .dedekindDomain := {
  implies := λ R h => isDedekindDomain R
}

def pid_is_ufd : ClassInclusion .pid .ufd := {
  implies := λ R h => isUFD R
}

def regular_is_cohenMacaulay : ClassInclusion .regular .cohenMacaulay := {
  implies := λ R h => isCohenMacaulay R
}

structure Spectrum (R : CommutativeRing) where
  points : Set (PrimeIdeal R)
  topology : Unit

def spec (R : CommutativeRing) : Spectrum R := {
  points := Set.univ
  topology := ()
}

def maxSpec (R : CommutativeRing) : Set (MaximalIdeal R) :=
  Set.univ

def zariskiTopology (R : CommutativeRing) : Unit := ()
