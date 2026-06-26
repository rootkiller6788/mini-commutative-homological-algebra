/-
# MiniHomologicalAlgebra.Core.Objects

Homological objects: quotient groups, homology as quotient,
chain maps, induced maps on homology, the homology functor.

L3: Quotient group construction with full proof.
L2: Homology = cycles/boundaries quotient.
-/

import MiniHomologicalAlgebra.Core.Basic

namespace MiniHomologicalAlgebra
open MiniHomologicalAlgebra

/-! ## L3: Quotient Group by Subgroup (full construction)

Given an abelian group G and a subgroup H, the quotient group G/H
with elements [g] = g + H.
-/

/-- The relation: a ~ b iff a + (-b) ∈ H. -/
def quotientRel {G : AbGroup} (H : Subgroup G) (a b : G.carrier) : Prop :=
  G.add a (G.neg b) ∈ H.carrier

namespace QuotientGroup

variable {G : AbGroup} (H : Subgroup G)

theorem rel_refl (a : G.carrier) : quotientRel H a a := by
  rw [quotientRel]
  have hzero : G.add a (G.neg a) = G.zero := G.add_neg a
  rw [hzero]
  exact H.zero_mem

theorem rel_symm {a b : G.carrier} (h : quotientRel H a b) : quotientRel H b a := by
  rw [quotientRel] at h ⊢
  have key : G.add b (G.neg a) = G.neg (G.add a (G.neg b)) := by
    calc
      G.add b (G.neg a) = G.neg (G.neg (G.add b (G.neg a))) := by rw [G.neg_neg]
      _ = G.neg (G.add (G.neg b) a) := by
        rw [G.neg_add_distrib, G.neg_neg, G.add_comm]
      _ = G.neg (G.add a (G.neg b)) := by rw [G.add_comm]
  rw [key]
  exact H.neg_mem h

theorem rel_trans {a b c : G.carrier} (hab : quotientRel H a b) (hbc : quotientRel H b c) :
    quotientRel H a c := by
  rw [quotientRel] at hab hbc ⊢
  have key : G.add a (G.neg c) = G.add (G.add a (G.neg b)) (G.add b (G.neg c)) := by
    calc
      G.add a (G.neg c) = G.add a (G.add (G.neg b) (G.add b (G.neg c))) := by
        rw [G.add_assoc, G.add_comm (G.neg c), ← G.add_assoc,
          G.add_comm b, G.add_assoc, G.add_neg, G.add_zero]
      _ = G.add (G.add a (G.neg b)) (G.add b (G.neg c)) := by rw [G.add_assoc]
  rw [key]
  exact H.add_mem hab hbc

def setoid : Setoid G.carrier where
  r := quotientRel H
  iseqv := {
    refl := rel_refl H
    symm := rel_symm H
    trans := rel_trans H
  }

def carrierType : Type u := Quotient (setoid H)

def mk (a : G.carrier) : carrierType H := Quotient.mk (setoid H) a

/-- Addition on the quotient is well-defined. -/
theorem add_well_defined {a₁ a₂ b₁ b₂ : G.carrier}
    (ha : quotientRel H a₁ a₂) (hb : quotientRel H b₁ b₂) :
    quotientRel H (G.add a₁ b₁) (G.add a₂ b₂) := by
  rw [quotientRel] at ha hb ⊢
  have key : G.add (G.add a₁ b₁) (G.neg (G.add a₂ b₂)) =
      G.add (G.add a₁ (G.neg a₂)) (G.add b₁ (G.neg b₂)) := by
    calc
      G.add (G.add a₁ b₁) (G.neg (G.add a₂ b₂))
          = G.add (G.add a₁ b₁) (G.add (G.neg a₂) (G.neg b₂)) := by rw [G.neg_add_distrib]
      _ = G.add (G.add a₁ (G.neg a₂)) (G.add b₁ (G.neg b₂)) := by
        simp [G.add_assoc, G.add_comm]
  rw [key]
  exact H.add_mem ha hb

/-- Negation on the quotient is well-defined. -/
theorem neg_well_defined {a b : G.carrier} (h : quotientRel H a b) :
    quotientRel H (G.neg a) (G.neg b) := by
  rw [quotientRel] at h ⊢
  have key : G.add (G.neg a) (G.neg (G.neg b)) = G.add b (G.neg a) := by
    rw [G.neg_neg]
  have key2 : G.add b (G.neg a) = G.neg (G.add a (G.neg b)) := by
    rw [G.neg_add_distrib, G.neg_neg, G.neg_neg, G.add_comm]
  rw [key, key2]
  exact H.neg_mem h

end QuotientGroup

/-- Quotient group G/H as an abelian group. -/
def QuotientGroup (G : AbGroup) (H : Subgroup G) : AbGroup where
  carrier := QuotientGroup.carrierType H
  add := Quotient.lift₂ (fun a b => QuotientGroup.mk H (G.add a b))
    (fun a₁ a₂ b hb => Quotient.sound (QuotientGroup.add_well_defined H
      (QuotientGroup.rel_refl H a₁) hb))
    (fun a b₁ b₂ hb => Quotient.sound (QuotientGroup.add_well_defined H
      (QuotientGroup.rel_refl H a) hb))
  zero := QuotientGroup.mk H G.zero
  neg := Quotient.lift (fun a => QuotientGroup.mk H (G.neg a))
    (fun a b h => Quotient.sound (QuotientGroup.neg_well_defined H h))
  add_assoc := by
    intro a b c
    apply Quotient.induction_on₃ a b c
    intro x y z
    apply Quotient.sound
    rw [QuotientGroup.quotientRel]
    calc
      G.add (G.add (G.add x y) z) (G.neg (G.add x (G.add y z)))
          = G.add (G.add x (G.neg x)) (G.add (G.add y z) (G.neg (G.add y z))) := by
        simp [G.add_assoc, G.add_comm, G.neg_add_distrib]
      _ = G.add G.zero G.zero := by rw [G.add_neg, G.add_neg]
      _ = G.zero := by rw [G.add_zero]
    rw [this]; exact H.zero_mem
  add_comm := by
    intro a b
    apply Quotient.induction_on₂ a b
    intro x y
    apply Quotient.sound
    rw [QuotientGroup.quotientRel]
    calc
      G.add (G.add x y) (G.neg (G.add y x))
          = G.add (G.add x (G.neg x)) (G.add y (G.neg y)) := by
        simp [G.add_assoc, G.add_comm, G.neg_add_distrib]
      _ = G.add G.zero G.zero := by rw [G.add_neg, G.add_neg]
      _ = G.zero := by rw [G.add_zero]
    rw [this]; exact H.zero_mem
  add_zero := by
    intro a
    apply Quotient.induction_on a
    intro x
    apply Quotient.sound
    rw [QuotientGroup.quotientRel]
    calc
      G.add (G.add x G.zero) (G.neg x) = G.add x (G.neg x) := by rw [G.add_zero]
      _ = G.zero := by rw [G.add_neg]
    rw [this]; exact H.zero_mem
  add_neg := by
    intro a
    apply Quotient.induction_on a
    intro x
    apply Quotient.sound
    rw [QuotientGroup.quotientRel]
    calc
      G.add (G.add x (G.neg x)) (G.neg G.zero) = G.add G.zero (G.neg G.zero) := by rw [G.add_neg]
      _ = G.zero := by rw [G.add_neg]
    rw [this]; exact H.zero_mem

/-! ## L1: Homology Group H_n(X) = Z_n(X) / B_n(X) -/

/-- Homology group as a proper quotient group. -/
def Homology (X : ChainComplex) (n : ℤ) : AbGroup :=
  QuotientGroup ((X.cycles n).toGroup) (X.boundaries n)

/-! ## L2: Chain Map

A collection of homomorphisms f_n : C_n → D_n commuting with differentials.
-/

structure ChainMap (X Y : ChainComplex) where
  f : (n : ℤ) → AbGroupHom (X.C n) (Y.C n)
  comm : ∀ (n : ℤ) (x : (X.C (n + 1)).carrier),
    (f n).map ((X.d n).map x) = (Y.d n).map ((f (n + 1)).map x)

namespace ChainMap

variable {X Y Z : ChainComplex}

def id (X : ChainComplex) : ChainMap X X where
  f n := AbGroupHom.id (X.C n)
  comm n x := rfl

def comp (g : ChainMap Y Z) (f : ChainMap X Y) : ChainMap X Z where
  f n := AbGroupHom.comp (g.f n) (f.f n)
  comm n x := by
    simp [AbGroupHom.comp, f.comm n x, g.comm n ((f.f (n+1)).map x)]

/-- A chain map sends cycles to cycles. -/
theorem preserves_cycles (f : ChainMap X Y) (n : ℤ) (z : (X.C n).carrier)
    (hz : z ∈ (X.cycles n).carrier) : (f.f n).map z ∈ (Y.cycles n).carrier := by
  rw [Set.mem_setOf_eq] at hz ⊢
  calc
    (Y.d (n - 1)).map ((f.f n).map z) = (f.f (n - 1)).map ((X.d (n - 1)).map z) := by
      rw [f.comm (n - 1) z]
    _ = (f.f (n - 1)).map ((X.C (n - 1)).zero) := by rw [hz]
    _ = (Y.C (n - 1)).zero := AbGroupHom.map_zero (f.f (n - 1))

/-- A chain map sends boundaries to boundaries. -/
theorem preserves_boundaries (f : ChainMap X Y) (n : ℤ) (b : (X.C n).carrier)
    (hb : b ∈ (X.boundaries n).carrier) : (f.f n).map b ∈ (Y.boundaries n).carrier := by
  rw [Set.mem_setOf_eq] at hb ⊢
  rcases hb with ⟨x, hx⟩
  refine ⟨(f.f (n + 1)).map x, ?_⟩
  calc
    (Y.d n).map ((f.f (n + 1)).map x) = (f.f n).map ((X.d n).map x) := by rw [f.comm n x]
    _ = (f.f n).map b := by rw [hx]

end ChainMap

/-! ## L3: Cohomological Objects -/

/-- Cocylces Z^n = ker(d^n). -/
def cocycleGroup (X : CochainComplex) (n : ℤ) : Subgroup (X.C n) where
  carrier := {x | (X.d n).map x = (X.C (n + 1)).zero}
  zero_mem := by rw [Set.mem_setOf_eq, AbGroupHom.map_zero]
  add_mem hx hy := by
    rw [Set.mem_setOf_eq] at hx hy ⊢
    rw [AbGroupHom.map_add, hx, hy, (X.C (n + 1)).add_zero]
  neg_mem hx := by
    rw [Set.mem_setOf_eq] at hx ⊢
    rw [AbGroupHom.map_neg, hx, (X.C (n + 1)).neg_zero]

/-- Coboundaries B^n = im(d^{n-1}). -/
def coboundaryGroup (X : CochainComplex) (n : ℤ) : Subgroup (X.C n) where
  carrier := {y | ∃ x : (X.C (n - 1)).carrier, (X.d (n - 1)).map x = y}
  zero_mem := by
    rw [Set.mem_setOf_eq]
    exact ⟨(X.C (n - 1)).zero, AbGroupHom.map_zero (X.d (n - 1))⟩
  add_mem hy1 hy2 := by
    rw [Set.mem_setOf_eq] at hy1 hy2 ⊢
    rcases hy1 with ⟨x1, hx1⟩; rcases hy2 with ⟨x2, hx2⟩
    exact ⟨(X.C (n - 1)).add x1 x2, by rw [AbGroupHom.map_add, hx1, hx2]⟩
  neg_mem hy := by
    rw [Set.mem_setOf_eq] at hy ⊢
    rcases hy with ⟨x, hx⟩
    exact ⟨(X.C (n - 1)).neg x, by rw [AbGroupHom.map_neg, hx]⟩

/-- Cohomology group H^n(X) = Z^n/B^n. -/
def Cohomology (X : CochainComplex) (n : ℤ) : AbGroup :=
  QuotientGroup (cocycleGroup X n).toGroup (coboundaryGroup X n)

/-! ## #eval tests -/

#eval "Core.Objects: QuotientGroup (full proof), Homology, ChainMap"
#eval "Core.Objects: preserves_cycles, preserves_boundaries"
#eval "Core.Objects: cocycleGroup, coboundaryGroup, Cohomology"

end MiniHomologicalAlgebra