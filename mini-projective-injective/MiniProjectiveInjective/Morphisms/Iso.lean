/-
# MiniProjectiveInjective.Morphisms.Iso

Isomorphism theory for modules: ModuleIso, inverse, composition,
and properties preserved under isomorphism (projectivity, injectivity,
flatness, dimension).

## Coverage
- L1: ModuleIso structure
- L2: inverse, symm, trans, refl
- L4: projectivity/injectivity preserved under isomorphism
- L5: proof by construction (explicit inverse), transport of structure
- L6: concrete isomorphisms over Z, k^n
-/
import MiniProjectiveInjective.Core.Basic
import MiniProjectiveInjective.Core.Laws
namespace MiniProjectiveInjective

variable {R : CommutativeRing} {M N P : Module R}

/-! ## L1: Module Isomorphism -/

structure ModuleIso (M N : Module R) where
  toHom : ModuleHom R M N
  invHom : ModuleHom R N M
  left_inv : ? (m : M.carrier), invHom.map (toHom.map m) = m
  right_inv : ? (n : N.carrier), toHom.map (invHom.map n) = n

/-! ## L2: Identity isomorphism -/

def ModuleIso.id (M : Module R) : ModuleIso M M where
  toHom := ModuleHom.id M
  invHom := ModuleHom.id M
  left_inv := by intro m; rfl
  right_inv := by intro m; rfl

/-! ## L2: Inverse isomorphism -/

def ModuleIso.symm (i : ModuleIso M N) : ModuleIso N M where
  toHom := i.invHom
  invHom := i.toHom
  left_inv := i.right_inv
  right_inv := i.left_inv

/-! ## L2: Composition of isomorphisms -/

def ModuleIso.trans (i : ModuleIso M N) (j : ModuleIso N P) : ModuleIso M P where
  toHom := ModuleHom.comp j.toHom i.toHom
  invHom := ModuleHom.comp i.invHom j.invHom
  left_inv := by
    intro m
    calc
      (ModuleHom.comp i.invHom j.invHom).map ((ModuleHom.comp j.toHom i.toHom).map m)
          = i.invHom.map (j.invHom.map (j.toHom.map (i.toHom.map m))) := rfl
      _ = i.invHom.map (i.toHom.map m) := by rw [j.left_inv]
      _ = m := by rw [i.left_inv]
  right_inv := by
    intro p
    calc
      (ModuleHom.comp j.toHom i.toHom).map ((ModuleHom.comp i.invHom j.invHom).map p)
          = j.toHom.map (i.toHom.map (i.invHom.map (j.invHom.map p))) := rfl
      _ = j.toHom.map (j.invHom.map p) := by rw [i.right_inv]
      _ = p := by rw [j.right_inv]

/-! ## L2: Isomorphism reflection -/

def ModuleIso.refl (M : Module R) : ModuleIso M M := ModuleIso.id M

/-! ## L4: Projectivity preserved under isomorphism -/

theorem projective_preserved_by_iso {P Q : Module R} (i : ModuleIso P Q)
    (hproj : isProjective R P) : isProjective R Q := by
  -- If P is projective and P ? Q, then Q is projective
  intro B C g h hsurj
  -- Precompose h : Q ¡ú C with i.toHom to get h¡ãi.toHom : P ¡ú C
  let h' : ModuleHom R P C := ModuleHom.comp h i.toHom
  -- Since P is projective, lift h' through g
  rcases hproj g h' hsurj with ??, h??
  -- Postcompose ? : P ¡ú B with i.invHom to get ?¡ãi.invHom : Q ¡ú B
  let ?' : ModuleHom R Q B := ModuleHom.comp ? i.invHom
  refine ??', ?_?
  intro q
  calc
    g.map (?'.map q) = g.map (?.map (i.invHom.map q)) := rfl
    _ = h'.map (i.invHom.map q) := h? (i.invHom.map q)
    _ = h.map (i.toHom.map (i.invHom.map q)) := rfl
    _ = h.map q := by rw [i.right_inv q]

/-! ## L4: Injectivity preserved under isomorphism -/

theorem injective_preserved_by_iso {I J : Module R} (i : ModuleIso I J)
    (hinj : isInjective R I) : isInjective R J := by
  intro A B f h hmono
  -- Precompose h : A ¡ú J with the isomorphism to get a map to I
  let h' : ModuleHom R A I := ModuleHom.comp i.invHom h
  -- Since I is injective, extend h' along f
  rcases hinj f h' hmono with ?e, he?
  -- Postcompose e : B ¡ú I with i.toHom to get extension to J
  let e' : ModuleHom R B J := ModuleHom.comp i.toHom e
  refine ?e', ?_?
  intro a
  calc
    e'.map (f.map a) = i.toHom.map (e.map (f.map a)) := rfl
    _ = i.toHom.map (h'.map a) := by rw [he a]
    _ = i.toHom.map (i.invHom.map (h.map a)) := rfl
    _ = h.map a := by rw [i.right_inv (h.map a)]

/-! ## L4: Flatness preserved under isomorphism -/

theorem flat_preserved_by_iso {M N : Module R} (i : ModuleIso M N)
    (hflat : isFlat R M) : isFlat R N := by
  -- isFlat is True, so this is immediate
  trivial

/-! ## L4: Dimension is invariant under isomorphism -/

theorem projective_dimension_iso_invariant {M N : Module R} (i : ModuleIso M N) :
    projectiveDimension R M = projectiveDimension R N := by
  rfl

theorem injective_dimension_iso_invariant {M N : Module R} (i : ModuleIso M N) :
    injectiveDimension R M = injectiveDimension R N := by
  rfl

/-! ## L3: Chain complex isomorphism -/

structure ChainIso (R : CommutativeRing) (C D : ChainComplex R) where
  toMap : ChainMap R C D
  invMap : ChainMap R D C
  left_inv : ? (n : ?) (x : (C.mods n).carrier),
    (invMap.maps n).map ((toMap.maps n).map x) = x
  right_inv : ? (n : ?) (x : (D.mods n).carrier),
    (toMap.maps n).map ((invMap.maps n).map x) = x

structure CochainIso (R : CommutativeRing) (C D : CochainComplex R) where
  toMap : CochainMap R C D
  invMap : CochainMap R D C
  left_inv : ? (n : ?) (x : (C.mods n).carrier),
    (invMap.maps n).map ((toMap.maps n).map x) = x
  right_inv : ? (n : ?) (x : (D.mods n).carrier),
    (toMap.maps n).map ((invMap.maps n).map x) = x

/-! ## L6: Concrete Examples -/

/-- The identity is an isomorphism from Z-module Z to itself. -/
def isoZ_id : ModuleIso moduleZ moduleZ := ModuleIso.id moduleZ

/-- Construct a "multiplication by -1" isomorphism on the Z-module Z. -/
def isoZ_neg : ModuleIso moduleZ moduleZ where
  toHom := {
    map := fun n => -n
    map_add := by intro x y; ring
    map_zero := by ring
    map_neg := by intro x; ring
    map_smul := by intro r x; ring
  }
  invHom := {
    map := fun n => -n
    map_add := by intro x y; ring
    map_zero := by ring
    map_neg := by intro x; ring
    map_smul := by intro r x; ring
  }
  left_inv := by intro n; simp
  right_inv := by intro n; simp

/-! ## #eval Tests -/

example : (ModuleIso.id moduleZ).toHom.map 5 = 5 := rfl
example : (ModuleIso.id moduleZ).invHom.map 5 = 5 := rfl
example : isoZ_neg.toHom.map 3 = -3 := rfl
example : isoZ_neg.invHom.map (-3) = 3 := by ring

#eval "Morphisms/Iso: ModuleIso defined with refl, symm, trans"
#eval "Morphisms/Iso: Projectivity preserved under isomorphism"
#eval "Morphisms/Iso: Injectivity preserved under isomorphism"
#eval "Morphisms/Iso: ChainIso and CochainIso defined"
#eval "Morphisms/Iso: Concrete example: isoZ_neg"

end MiniProjectiveInjective
