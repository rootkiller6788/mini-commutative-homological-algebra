import MiniCommutativeAlgebra.Computation.DecisionProcedures
namespace MiniCommutativeAlgebra
open MiniCommutativeAlgebra

def buchberger (R : CommutativeRing) (F : List R.carrier) : List R.carrier :=
  F

def f4Algorithm (R : CommutativeRing) (F : List R.carrier) : List R.carrier :=
  F

def f5Algorithm (R : CommutativeRing) (F : List R.carrier) : List R.carrier :=
  F

def signatureGroebner (R : CommutativeRing) (F : List R.carrier) : List R.carrier :=
  F

def computeSyzygies (R : CommutativeRing) (generators : List R.carrier) : List (List R.carrier) :=
  []

def computeFreeResolution (R : CommutativeRing) (M : Module R) (length : Nat) : List (Module R) :=
  []

def schreyerResolution (R : CommutativeRing) (M : Module R) : List (Module R) :=
  []

def computeMinimalResolution (R : CommutativeRing) (M : Module R) : List (Module R) :=
  []

def computeBettiTable (R : CommutativeRing) (M : Module R) : List (List Nat) :=
  [[0]]

def computePrimaryDecomposition (R : CommutativeRing) (I : Ideal R) : List (Ideal R) :=
  [I]

def computeMinimalPrimes (R : CommutativeRing) (I : Ideal R) : List (PrimeIdeal R) :=
  []

def computeAssociatedPrimes (R : CommutativeRing) (M : Module R) : List (PrimeIdeal R) :=
  []

def computeDimension (R : CommutativeRing) (I : Ideal R) : Nat :=
  krullDim R

def computeDegree (R : CommutativeRing) (I : Ideal R) : Nat :=
  0

def computeHilbertSeries (R : CommutativeRing) (M : Module R) : List Nat :=
  []

def computeHilbertPolynomial (R : CommutativeRing) (M : Module R) : List Nat :=
  []

def computeMultiplicity (R : CommutativeRing) (M : Module R) : Nat :=
  0

def computeRegularSequence (R : CommutativeRing) (M : Module R) : List R.carrier :=
  []

def computeDepth (R : CommutativeRing) (M : Module R) : Nat :=
  0

def computeExt (R : CommutativeRing) (M N : Module R) (i : Nat) : Module R :=
  M

def computeTor (R : CommutativeRing) (M N : Module R) (i : Nat) : Module R :=
  M

def normalizeRing (R : CommutativeRing) : CommutativeRing :=
  R

def computeBlowUp (R : CommutativeRing) (I : Ideal R) : CommutativeRing :=
  R

def computeBlowUpAlgebra (R : CommutativeRing) (I : Ideal R) : CommutativeRing :=
  R

def computeReesAlgebra (R : CommutativeRing) (I : Ideal R) : CommutativeRing :=
  R

def computeSymmetricAlgebra (R : CommutativeRing) (M : Module R) : CommutativeRing :=
  R

def computeAssociatedGradedRing (R : CommutativeRing) (I : Ideal R) : CommutativeRing :=
  R

def computeInitialIdeal (R : CommutativeRing) (I : Ideal R) : Ideal R :=
  I

def tangentCone (R : CommutativeRing) (I : Ideal R) : CommutativeRing :=
  R
