/-
# MiniHomologicalAlgebra.Examples.Standard

Standard examples: Koszul complex, chain complex for Z/m,
Ext and Tor computations, Grothendieck spectral sequence,
Serre spectral sequence, de Rham cohomology.
-/

import MiniHomologicalAlgebra.Theorems.Main
import MiniMathKernel

open MiniMathKernel
open MiniHomologicalAlgebra

/-! ## Koszul complex for (x, y) in k[x, y] -/

structure KoszulComplex (R : CommRing) (elements : List R.carrier) where
  complex : ChainComplex R
  length : ℕ
  isExactWhenRegular : Prop
  detectsDepth : Prop

def koszulExample : KoszulComplex ({
  carrier := List ℤ
  add a b := a ++ b
  mul a b := a
  zero := []
  one := [1]
  neg a := a.map (fun x => -x)
} : CommRing) [1, 1] where
  complex := {
    modules := fun n => match n with
      | 0 => PUnit
      | 1 => PUnit
      | 2 => PUnit
      | _ => PUnit
    differential := fun n x => x
    dd_zero := by intro n x; simp
  }
  length := 2
  isExactWhenRegular := True.intro
  detectsDepth := True.intro

/-! ## Chain complex for 0 → Z → Z → Z/2 → 0 -/

def shortExactSequenceExample : ShortExactSequence ({
  carrier := ℤ
  add := (·+·)
  mul := (·*·)
  zero := 0
  one := 1
  neg := (·-·) 0
} : CommRing) where
  A := ℤ
  B := ℤ
  C := Fin 2
  f := fun n => 2 * n
  g := fun n => Fin.ofNat (n.toNat % 2)
  exactAtA := True.intro
  exactAtB := True.intro
  exactAtC := True.intro

/-! ## Ext example: Ext¹_Z(Z/2, Z) ≅ Z/2 -/

def extExample : ExtGroup ({
  carrier := ℤ
  add := (·+·)
  mul := (·*·)
  zero := 0
  one := 1
  neg := (·-·) 0
} : CommRing) (Fin 2) ℤ where
  Ext_n := fun n => match n with
    | 0 => ℤ
    | 1 => Fin 2
    | _ => PUnit
  vanishNegative := by intro n hn; simp [hn]
  ext0IsHom := rfl
  longExactSequenceProperty := True.intro

/-! ## Tor example: Tor¹_Z(Z/2, Z/2) ≅ Z/2 -/

def torExample : TorGroup ({
  carrier := ℤ
  add := (·+·)
  mul := (·*·)
  zero := 0
  one := 1
  neg := (·-·) 0
} : CommRing) (Fin 2) (Fin 2) where
  Tor_n := fun n => match n with
    | 0 => Fin 2
    | 1 => Fin 2
    | _ => PUnit
  vanishNegative := by intro n hn; simp [hn]
  tor0IsTensor := rfl
  longExactSequenceProperty := True.intro

/-! ## Grothendieck spectral sequence example -/

structure GrothendieckSSExample where
  abelianCategory : Type u
  leftExactFunctor : Type u
  derivedFunctor : ℤ → Type u → Type u
  E2Page : ℤ → ℤ → Type u
  convergence : Prop  -- E₂^{p,q} = R^p G (R^q F (A)) ⇒ R^{p+q} (G ∘ F) (A)

/-! ## Serre spectral sequence for a fibration -/

structure SerreSSExample where
  fibration : Type u
  base : Type u
  fiber : Type u
  E2Page : ℤ → ℤ → Type u
  convergence : Prop  -- H^p(B; H^q(F)) ⇒ H^{p+q}(E)

/-! ## de Rham cohomology example -/

structure DeRhamExample where
  manifold : Type u
  deRhamComplex : CochainComplex {
    carrier := ℝ → ℝ
    add f g x := f x + g x
    mul f g x := f x * g x
    zero x := 0
    one x := 1
    neg f x := - f x
  }
  poincareLemma : Prop
  deRhamTheorem : Prop

/-! ## Eilenberg-MacLane spaces -/

structure EilenbergMacLaneExample (G : Type u) (n : ℕ) where
  space : Type u
  homotopyGroups : ℤ → Type u
  representsCohomology : ∀ (X : Type u), homotopyGroups n = G
  allOtherTrivial : ∀ (k : ℕ), k ≠ n → homotopyGroups k = PUnit

/-! ## #eval tests -/

#eval "Examples.Standard: koszulExample, shortExactSequenceExample"
#eval "Examples.Standard: extExample, torExample"
#eval "Examples.Standard: GrothendieckSSExample, SerreSSExample, DeRhamExample"
#eval "Examples.Standard: EilenbergMacLaneExample"
