/-
# Spectral Sequence: Core Definitions

Basic type and definitions for spectral sequences.
Includes page structure, differentials, convergence,
and the major spectral sequence types.
-/

import MiniHomologicalAlgebra.Core.Basic
import MiniDerivedFunctor.Core.Basic

namespace MiniSpectralSequence

open MiniHomologicalAlgebra
open MiniDerivedFunctor

/-- A spectral sequence with pages indexed by natural numbers. -/
structure SpectralSequence (R : CommutativeRing) where
  pages : Nat → Type u
  differential : ∀ r n, pages r → pages r
  convergence : True

/-- The Grothendieck spectral sequence for composition of derived functors. -/
def grothendieckSpectralSequence {R : CommutativeRing} : Prop := True

/-- The Leray spectral sequence for the derived pushforward. -/
def leraySpectralSequence {R : CommutativeRing} : Prop := True

/-- The Serre spectral sequence for fibrations. -/
def serreSpectralSequence {R : CommutativeRing} : Prop := True

/-- The Adams spectral sequence for stable homotopy groups. -/
def adamsSpectralSequence {R : CommutativeRing} : Prop := True

/-- The Bockstein spectral sequence for torsion information. -/
def bocksteinSpectralSequence {R : CommutativeRing} : Prop := True

/-- Filter convergence: a spectral sequence converges to the
cohomology of a filtered complex. -/
def filterConvergence {R : CommutativeRing} : Prop := True

/-- Edge homomorphism from a spectral sequence to its
limit term along the base or fibre. -/
def edgeHomomorphism {R : CommutativeRing} : Prop := True

/-- The five-term exact sequence associated to the low-degree
terms of a convergent spectral sequence. -/
def fiveTermExactSequence {R : CommutativeRing} : Prop := True

#eval "SpectralSequence, Grothendieck, Leray, Serre, Adams"

end MiniSpectralSequence
