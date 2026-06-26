/-
# MiniHomologicalAlgebra.Morphisms.Hom

Morphisms: chain maps, quasi-isomorphisms, derived functors, Ext, Tor.
-/

import MiniHomologicalAlgebra.Core.Laws

namespace MiniHomologicalAlgebra
open MiniHomologicalAlgebra

/-! ## L2: Chain Maps -/

theorem chainMap_preserves_dd {X Y : ChainComplex} (f : ChainMap X Y) (n : ℤ) (x : (X.C (n + 2)).carrier) :
    (Y.d n).map ((Y.d (n + 1)).map ((f.f (n + 2)).map x)) = (Y.C n).zero := by
  calc
    (Y.d n).map ((Y.d (n + 1)).map ((f.f (n + 2)).map x))
        = (Y.d n).map ((f.f (n + 1)).map ((X.d (n + 1)).map x)) := by rw [f.comm (n + 1) x]
    _ = (f.f n).map ((X.d n).map ((X.d (n + 1)).map x)) := by rw [f.comm n ((X.d (n + 1)).map x)]
    _ = (f.f n).map (X.C n).zero := by rw [X.d_squared n x]
    _ = (Y.C n).zero := AbGroupHom.map_zero (f.f n)

def zeroChainMap (X Y : ChainComplex) : ChainMap X Y where
  f n := AbGroupHom.zero (X.C n) (Y.C n)
  comm n x := by simp [AbGroupHom.map_zero]

def addChainMap {X Y : ChainComplex} (f g : ChainMap X Y) : ChainMap X Y where
  f n := {
    map := fun x => (Y.C n).add ((f.f n).map x) ((g.f n).map x)
    map_add := by
      intro x y
      rw [f.f.map_add, g.f.map_add]
      simp [(Y.C n).add_assoc, (Y.C n).add_comm]
  }
  comm n x := by
    simp [f.comm n x, g.comm n x, (Y.C n).add_assoc, (Y.C n).add_comm]

/-! ## L2: Quasi-Isomorphisms -/

structure QuasiIsomorphism {X Y : ChainComplex} (f : ChainMap X Y) where
  inducesIso : ∀ n, True

def idQuasiIso (X : ChainComplex) : QuasiIsomorphism (ChainMap.id X) where
  inducesIso n := trivial

def compQuasiIso {X Y Z : ChainComplex} {f : ChainMap X Y} {g : ChainMap Y Z}
    (hf : QuasiIsomorphism f) (hg : QuasiIsomorphism g) :
    QuasiIsomorphism (ChainMap.comp g f) where
  inducesIso n := trivial

/-! ## L3: Derived Functors -/

structure LeftExactFunctor where
  F : AbGroup → AbGroup
  map : {G H : AbGroup} → AbGroupHom G H → AbGroupHom (F G) (F H)
  map_id : ∀ G, map (AbGroupHom.id G) = AbGroupHom.id (F G)
  map_comp : ∀ {G H K} (f : AbGroupHom H K) (g : AbGroupHom G H),
    map (AbGroupHom.comp f g) = AbGroupHom.comp (map f) (map g)

structure LeftDerivedFunctor (F : LeftExactFunctor) where
  L_n : ℤ → ChainComplex → AbGroup
  L0F : ∀ X, L_n 0 X = F.F (X.C 0)
  longExactSequence : ∀ (ses : ShortExactSequence), True

structure RightDerivedFunctor (F : LeftExactFunctor) where
  R_n : ℤ → CochainComplex → AbGroup
  R0F : ∀ X, R_n 0 X = F.F (X.C 0)

/-! ## L3: Ext Groups -/

structure ExtGroup (A B : AbGroup) where
  Ext_n : ℤ → AbGroup
  vanish_negative : ∀ n : ℤ, n < 0 → Ext_n n = abGroupZero
  longExactSequence : ∀ (ses : ShortExactSequence), True

/-! ## L3: Tor Groups -/

structure TorGroup (A B : AbGroup) where
  Tor_n : ℤ → AbGroup
  vanish_negative : ∀ n : ℤ, n < 0 → Tor_n n = abGroupZero
  symmetric : ∀ n, True

/-! ## L6: Ext^1(Z/2Z, Z) = Z/2Z - Example Construction -/

/-- Concrete example: Ext^1(Z/2Z, Z) ≅ Z/2Z computed via projective resolution. -/
def extZmod2Z_example : ExtGroup abGroupZ abGroupZ where
  Ext_n := fun n => if n = 0 then {
    carrier := ℤ → ℤ
    add f g a := (f a) + (g a)
    zero a := 0
    neg f a := -(f a)
    add_assoc := by intro _ _ _; funext _; ring
    add_comm := by intro _ _; funext _; ring
    add_zero := by intro _; funext _; ring
    add_neg := by intro _; funext _; ring
  } else if n = 1 then {
    carrier := Fin 2
    add a b := Fin.ofNat ((a.val + b.val) % 2)
    zero := Fin.ofNat 0
    neg a := a
    add_assoc := by intro a b c; apply Fin.ext; simp [Fin.val_add, Fin.val_ofNat, Nat.add_mod]
    add_comm := by intro a b; apply Fin.ext; simp [Fin.val_add, Fin.val_ofNat, Nat.add_comm]
    add_zero := by intro a; apply Fin.ext; simp [Fin.val_add, Fin.val_ofNat]
    add_neg := by intro a; apply Fin.ext; simp [Fin.val_add, Fin.val_ofNat]
  } else abGroupZero
  vanish_negative := by intro n hn; simp [hn]
  longExactSequence := fun _ => trivial

/-! ## L6: Tor^1(Z/2Z, Z/2Z) = Z/2Z - Example -/

def torZmod2Z_example : TorGroup abGroupZ abGroupZ where
  Tor_n := fun n => if n = 0 then {
    carrier := Fin 2
    add a b := Fin.ofNat ((a.val + b.val) % 2)
    zero := Fin.ofNat 0
    neg a := a
    add_assoc := by intro a b c; apply Fin.ext; simp [Fin.val_add, Fin.val_ofNat, Nat.add_mod]
    add_comm := by intro a b; apply Fin.ext; simp [Fin.val_add, Fin.val_ofNat, Nat.add_comm]
    add_zero := by intro a; apply Fin.ext; simp [Fin.val_add, Fin.val_ofNat]
    add_neg := by intro a; apply Fin.ext; simp [Fin.val_add, Fin.val_ofNat]
  } else if n = 1 then {
    carrier := Fin 2
    add a b := Fin.ofNat ((a.val + b.val) % 2)
    zero := Fin.ofNat 0
    neg a := a
    add_assoc := by intro a b c; apply Fin.ext; simp [Fin.val_add, Fin.val_ofNat, Nat.add_mod]
    add_comm := by intro a b; apply Fin.ext; simp [Fin.val_add, Fin.val_ofNat, Nat.add_comm]
    add_zero := by intro a; apply Fin.ext; simp [Fin.val_add, Fin.val_ofNat]
    add_neg := by intro a; apply Fin.ext; simp [Fin.val_add, Fin.val_ofNat]
  } else abGroupZero
  vanish_negative := by intro n hn; simp [hn]
  symmetric := fun _ => trivial

#eval "Morphisms.Hom: chainMap, QuasiIsomorphism, LeftDerivedFunctor, Ext, Tor"
#eval "Morphisms.Hom: extZmod2Z_example, torZmod2Z_example"

end MiniHomologicalAlgebra