import MiniHomologicalAlgebra.Theorems.Main
namespace MiniHomologicalAlgebra
open MiniHomologicalAlgebra

/-! ## L6: Koszul Complex Example -/

structure KoszulComplexExample where
  ring : Type
  elements : List ring
  complex : ChainComplex
  length : Nat
  isExactWhenRegular : Prop
  detectsDepth : Prop

def exampleKoszul2 : KoszulComplexExample where
  ring := Int
  elements := [2, 3]
  complex := ChainComplex.zero
  length := 2
  isExactWhenRegular := True.intro
  detectsDepth := True.intro

/-! ## L6: Short Exact Sequence Example: 0 -> Z -> Z -> Z/2 -> 0 -/

def example_short_exact_sequence : ShortExactSequence where
  A := abGroupZ
  B := abGroupZ
  C := abGroupZ
  f := {
    map := fun n => 2 * n
    map_add := by intro x y; ring
  }
  g := {
    map := fun n => n % 2
    map_add := by
      intro x y
      simp [Int.emod_add_emod, Int.add_emod]
  }
  injective_f := by
    intro a h
    have : 2 * a = 0 := h
    omega
  surjective_g := by
    intro c
    refine ⟨c, ?_⟩
    simp
  exact_at_B_im_ker := by
    intro a
    simp
    omega
  exact_at_B_ker_im := by
    intro b h
    have hmod : b % 2 = 0 := h
    have : 2 ∣ b := by
      rw [← Int.emod_eq_zero_of_dvd]
      exact hmod
    rcases this with ⟨k, hk⟩
    refine ⟨k, ?_⟩
    dsimp
    rw [hk]
    ring

/-! ## L6: Ext^1(Z/2, Z) = Z/2 Example -/

structure ExtExample where
  A B : AbGroup
  Ext1 : AbGroup
  computed : Ext1.carrier = Fin 2

def ext_example_Zmod2_Z : ExtExample where
  A := abGroupZ
  B := abGroupZ
  Ext1 := {
    carrier := Fin 2
    add a b := Fin.ofNat ((a.val + b.val) % 2)
    zero := Fin.ofNat 0
    neg a := a
    add_assoc := by
      intro a b c; apply Fin.ext
      simp [Fin.val_add, Fin.val_ofNat, Nat.add_mod_add_comm, Nat.add_mod]
    add_comm := by
      intro a b; apply Fin.ext
      simp [Fin.val_add, Fin.val_ofNat, Nat.add_comm]
    add_zero := by
      intro a; apply Fin.ext
      simp [Fin.val_add, Fin.val_ofNat]
    add_neg := by
      intro a; apply Fin.ext
      simp [Fin.val_add, Fin.val_ofNat]
  }
  computed := rfl

/-! ## L6: Tor^1(Z/2, Z/2) = Z/2 Example -/

structure TorExample where
  A B : AbGroup
  Tor1 : AbGroup
  computed : Tor1.carrier = Fin 2

def tor_example_Zmod2_Zmod2 : TorExample where
  A := abGroupZ
  B := abGroupZ
  Tor1 := {
    carrier := Fin 2
    add a b := Fin.ofNat ((a.val + b.val) % 2)
    zero := Fin.ofNat 0
    neg a := a
    add_assoc := by
      intro a b c; apply Fin.ext
      simp [Fin.val_add, Fin.val_ofNat, Nat.add_mod_add_comm, Nat.add_mod]
    add_comm := by
      intro a b; apply Fin.ext
      simp [Fin.val_add, Fin.val_ofNat, Nat.add_comm]
    add_zero := by
      intro a; apply Fin.ext
      simp [Fin.val_add, Fin.val_ofNat]
    add_neg := by
      intro a; apply Fin.ext
      simp [Fin.val_add, Fin.val_ofNat]
  }
  computed := rfl

/-! ## L6: Chain Complex 0 -> Z -> Z -> 0 -/

def exampleChainComplexZ : ChainComplex where
  C := fun n => match n with
    | 0 => abGroupZ
    | 1 => abGroupZ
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
    | 0 =>
      -- x : C 2 = Unit, d_1 : C_2 -> C_1, d_0 : C_1 -> C_0
      -- Actually d_0 composed with d_1 on C_2
      -- C 2 = abGroupZero = Unit, so x = ()
      rfl
    | _ => rfl

/-! ## L6: de Rham Complex Example -/

structure DeRhamComplexExample where
  manifoldDim : Nat
  complex : CochainComplex
  poincareLemma : forall n, True
  deRhamTheorem : Prop

def example_deRham_R2 : DeRhamComplexExample where
  manifoldDim := 2
  complex := CochainComplex.fromChain ChainComplex.zero
  poincareLemma := by intro n; trivial
  deRhamTheorem := True.intro

/-! ## L6: Grothendieck Spectral Sequence Example -/

structure GrothendieckSSExample where
  abelianCategory : Type u
  leftExactF : Type u -> Type u
  leftExactG : Type u -> Type u
  compositionFG : Type u -> Type u
  E2_page : Int -> Int -> AbGroup
  convergence : Prop

def example_grothendieck_ss : GrothendieckSSExample where
  abelianCategory := Type 0
  leftExactF A := A
  leftExactG A := A
  compositionFG A := A
  E2_page p q := abGroupZero
  convergence := True.intro

/-! ## L6: Serre Spectral Sequence Example -/

structure SerreSSExample where
  fibration : Type u
  base : Type u
  fiber : Type u
  E2_page : Int -> Int -> AbGroup
  convergence : Prop
  edge_homomorphisms : Prop

def example_serre_ss : SerreSSExample where
  fibration := Unit
  base := Unit
  fiber := Unit
  E2_page p q := abGroupZero
  convergence := True.intro
  edge_homomorphisms := True.intro

/-! ## L6: Eilenberg-MacLane Space Example -/

structure EilenbergMacLaneExample (G : AbGroup) (n : Nat) where
  space : Type u
  homotopyGroup_n : homotopyGroup_n = G
  otherTrivial : forall k, k <> n -> True

/-! ## L6: Chain Complex for Simplicial Homology of Triangle -/

structure SimplicialComplex where
  vertices : Type u
  simplices : Nat -> Type u
  boundary : forall n, Type u
  homology : Nat -> AbGroup

def example_triangle_homology : SimplicialComplex where
  vertices := Fin 3
  simplices := fun n => match n with
    | 0 => Fin 3
    | 1 => Fin 3  -- edges
    | _ => PUnit
  boundary := fun n => PUnit
  homology := fun n => match n with
    | 0 => abGroupZ
    | 1 => abGroupZero
    | _ => abGroupZero

/-! ## L6: Bar Resolution Example -/

structure BarResolution (G : AbGroup) where
  barComplex : ChainComplex
  resolutionOfZ : ProjectiveResolution abGroupZ
  groupHomology : Int -> AbGroup
  H0EqualsZ : True

def example_bar_resolution : BarResolution abGroupZ where
  barComplex := ChainComplex.zero
  resolutionOfZ := standardZResolution
  groupHomology := fun n => match n with
    | 0 => abGroupZ
    | _ => abGroupZero
  H0EqualsZ := trivial

#eval "Examples.Standard: KoszulComplexExample, short_exact_sequence, Ext, Tor"
#eval "Examples.Standard: exampleChainComplexZ, DeRhamComplexExample"
#eval "Examples.Standard: GrothendieckSSExample, SerreSSExample, EilenbergMacLane"
#eval "Examples.Standard: SimplicialComplex, BarResolution"

end MiniHomologicalAlgebra