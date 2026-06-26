import MiniSpectralSequence

namespace MiniSpectralSequence.Test

/-
# Smoke Tests

Basic construction and composition tests for SpectralSequence,
page homomorphisms, and convergence.
-/

-- A trivial spectral sequence with one page
def TrivialSpectralSequence (R : CommutativeRing) : SpectralSequence R where
  pages _ := Unit
  differential _ _ _ := ()
  convergence := trivial

-- Check that the Grothendieck spectral sequence is well-typed
def grSeq (R : CommutativeRing) : Prop := grothendieckSpectralSequence (R := R)

-- Check that the Leray spectral sequence is well-typed
def lrSeq (R : CommutativeRing) : Prop := leraySpectralSequence (R := R)

-- Check that the Serre spectral sequence is well-typed
def srSeq (R : CommutativeRing) : Prop := serreSpectralSequence (R := R)

-- Check that the Adams spectral sequence is well-typed
def adSeq (R : CommutativeRing) : Prop := adamsSpectralSequence (R := R)

-- Check that the Bockstein spectral sequence is well-typed
def bkSeq (R : CommutativeRing) : Prop := bocksteinSpectralSequence (R := R)

-- Check filter convergence
def fcSeq (R : CommutativeRing) : Prop := filterConvergence (R := R)

-- Check edge homomorphism
def ehSeq (R : CommutativeRing) : Prop := edgeHomomorphism (R := R)

-- Check five-term exact sequence
def ftSeq (R : CommutativeRing) : Prop := fiveTermExactSequence (R := R)

end MiniSpectralSequence.Test
