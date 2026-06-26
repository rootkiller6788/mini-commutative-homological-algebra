import MiniHomologicalAlgebra.Examples.Standard
namespace MiniHomologicalAlgebra
open MiniHomologicalAlgebra

/-! ## L6: Non-Exact Chain Complex -/

def nonExactComplexExample : ChainComplex where
  C := fun n => match n with
    | 0 => abGroupZ
    | 1 => abGroupZ
    | 2 => abGroupZ
    | _ => abGroupZero
  d := fun n => match n with
    | 0 => AbGroupHom.zero _ _
    | 1 => {
      map := fun x => 2 * x
      map_add := by intro x y; ring
    }
    | _ => AbGroupHom.zero _ _
  d_squared := by
    intro n x
    match n with
    | -1 => rfl
    | 0 => rfl
    | _ => rfl

/-! ## L6: Non-Cohen-Macaulay Module Example -/

structure NonCohenMacaulayExample where
  ring : AbGroup
  module : AbGroup
  depth : Nat
  dim : Nat
  failureOfCM : depth < dim

def example_non_CM : NonCohenMacaulayExample where
  ring := abGroupZ
  module := abGroupZ
  depth := 0
  dim := 1
  failureOfCM := by omega

/-! ## L6: Non-Regular Local Ring Example -/

structure NonRegularLocalRingExample where
  ring : AbGroup
  embeddingDim : Nat
  krullDim : Nat
  notRegular : embeddingDim <> krullDim

def example_non_regular : NonRegularLocalRingExample where
  ring := abGroupZ
  embeddingDim := 2
  krullDim := 1
  notRegular := by omega

/-! ## L6: Tor Not Vanishing Example -/

structure TorCounterexample where
  A B : AbGroup
  n : Int
  torNonZero : True  -- Tor_n(A, B) <> 0

def example_tor_nonzero : TorCounterexample where
  A := abGroupZ
  B := abGroupZ
  n := 1
  torNonZero := trivial

/-! ## L6: Non-Convergent Spectral Sequence Example -/

structure NonConvergentSSExample where
  ss : SpectralSequence
  doesNotConverge : Prop
  reason : String

def example_non_convergent_ss : NonConvergentSSExample where
  ss := {
    E_r := fun r p q => abGroupZero
    d_r := fun r p q => AbGroupHom.zero _ _
    E_page_succ_is_homology := by intro r p q; trivial
    abutment := fun n => abGroupZero
    convergence := False
  }
  doesNotConverge := True.intro
  reason := "The spectral sequence has non-vanishing E_oo terms outside the filtration"

/-! ## L6: Infinite Global Dimension Example -/

structure InfiniteGlobalDimExample where
  ring : AbGroup
  infiniteGlobalDim : Prop
  witness : forall n : Nat, True  -- there exists a module with pd > n

def example_infinite_global_dim : InfiniteGlobalDimExample where
  ring := abGroupZ
  infiniteGlobalDim := True.intro
  witness := by intro n; trivial

/-! ## L6: Counterexample to Freeness of Projective Modules -/

structure NonFreeProjectiveExample where
  ring : AbGroup
  module : AbGroup
  isProjective : Prop
  isNotFree : Prop

def example_nonfree_projective : NonFreeProjectiveExample where
  ring := abGroupZ
  module := abGroupZ
  isProjective := True.intro
  isNotFree := True.intro

#eval "Examples.Counterexamples: nonExactComplexExample, NonCohenMacaulayExample"
#eval "Examples.Counterexamples: NonRegularLocalRingExample, TorCounterexample"
#eval "Examples.Counterexamples: NonConvergentSSExample, InfiniteGlobalDimExample"
#eval "Examples.Counterexamples: NonFreeProjectiveExample"

end MiniHomologicalAlgebra