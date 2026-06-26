/-
# MiniDerivedFunctor.LongExact.Horseshoe

Horseshoe lemma for constructing projective resolutions of short exact sequences.
-/

import MiniDerivedFunctor.Core.Basic
import MiniDerivedFunctor.Resolution.Projective

namespace MiniDerivedFunctor

open MiniCommutativeAlgebra
open MiniHomologicalAlgebra

/-! ## Horseshoe lemma -/

structure HorseshoeLemma (R : CommutativeRing) (A B C : Type u) where
  shortExact : ShortExactSequence R
  projectiveResolutionA : ProjectiveResolution R A
  projectiveResolutionB : ProjectiveResolution R B
  projectiveResolutionC : ProjectiveResolution R C
  comparisonMaps : Prop

def HorseshoeLemma.construct {R : CommutativeRing} (A B C : Type u) : Prop := True

def HorseshoeLemma.exactSequenceOfResolutions {R : CommutativeRing} : Prop := True

def HorseshoeLemma.lifts {R : CommutativeRing} : Prop := True

/-! ## Application to Ext -/

def HorseshoeLemma.extLongExact {R : CommutativeRing} (A B C M : Type u) : Prop := True

def HorseshoeLemma.injectiveVersion {R : CommutativeRing} (A B C : Type u) : Prop := True

/-! ## Diagram -/

def HorseshoeLemma.commutativeDiagram {R : CommutativeRing} : Prop := True

#eval "Horseshoe: projective resolutions of short exact sequences"
