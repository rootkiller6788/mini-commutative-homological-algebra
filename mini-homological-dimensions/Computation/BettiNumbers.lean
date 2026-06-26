/-
# Computation: Betti Numbers
Computational aspects of Betti numbers for minimal free resolutions.
-/

import MiniHomologicalDimensions

namespace MiniHomologicalDimensions
open MiniHomologicalDimensions

structure BettiNumberComputation where
  ring : CommutativeRing
  module : Type u
  bettiTable : List (Nat × Nat × Nat)  -- (homological degree, internal degree, rank)
  totalBetti : List Nat
  regularity : Int

def computeBettiFromSyzygy : Prop := True

def bettiNumbersKoszul (n : Nat) : List Nat :=
  List.range (n+1) |>.map (fun i => Nat.choose n i)

#eval "Computation.BettiNumbers: BettiNumberComputation, bettiNumbersKoszul"
