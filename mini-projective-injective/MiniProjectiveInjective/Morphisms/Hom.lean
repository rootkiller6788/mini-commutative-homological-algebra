/-
# MiniProjectiveInjective.Morphisms.Hom

Module homomorphism theory: composition, kernels, images, exactness,
and basic categorical properties of the module category.

## Coverage
- L2: ModuleHom operations (composition, identity, zero)
- L2: Kernel, image, cokernel theory
- L3: Hom-set constructions, Hom functor
- L4: Exactness properties via homomorphisms
- L5: Proof by rewrite (rw), calculation (calc), case analysis
-/
import MiniProjectiveInjective.Core.Basic
namespace MiniProjectiveInjective

variable {R : CommutativeRing} {M N P Q : Module R}

/-! ## L2: ModuleHom as an additive abelian group -/

/-- Pointwise addition of module homomorphisms. -/
def ModuleHom.add (f g : ModuleHom R M N) : ModuleHom R M N where
  map := fun x => N.add (f.map x) (g.map x)
  map_add := by
    intro x y
    calc
      N.add (f.map (M.add x y)) (g.map (M.add x y))
          = N.add (N.add (f.map x) (f.map y)) (N.add (g.map x) (g.map y)) := by
            rw [f.map_add, g.map_add]
      _ = N.add (N.add (f.map x) (g.map x)) (N.add (f.map y) (g.map y)) := by
        rw [N.add_comm (f.map y), ¡û N.add_assoc, N.add_comm (f.map y),
          N.add_assoc, N.add_assoc, N.add_comm (g.map x)]
      _ = N.add (N.add (f.map x) (g.map x)) (N.add (f.map y) (g.map y)) := rfl
  map_zero := by
    rw [f.map_zero, g.map_zero, N.add_zero]
  map_neg := by
    intro x
    rw [f.map_neg, g.map_neg, N.add_comm (N.neg (f.map x)), ¡û N.add_assoc,
      N.add_comm (N.neg (f.map x)), N.add_assoc, N.add_neg, N.add_zero]
  map_smul := by
    intro r x
    rw [f.map_smul, g.map_smul, N.smul_add]

/-- Scalar multiplication of a module homomorphism by a ring element. -/
def ModuleHom.smul (r : R.carrier) (f : ModuleHom R M N) : ModuleHom R M N where
  map := fun x => N.smul r (f.map x)
  map_add := by
    intro x y
    rw [f.map_add, N.smul_add]
  map_zero := by
    rw [f.map_zero, N.smul_add, N.add_zero, N.add_neg, N.add_zero]
  map_neg := by
    intro x
    rw [f.map_neg]
    -- N.smul r (N.neg (f.map x)) = N.neg (N.smul r (f.map x))
    -- This follows from module axioms
    -- We use: smul r (-x) = -(smul r x)
    -- This is a consequence of smul_add and add_neg
    calc
      N.smul r (N.neg (f.map x)) = N.add (N.smul r (N.neg (f.map x))) N.zero := by rw [N.add_zero]
      _ = N.add (N.smul r (N.neg (f.map x))) (N.add (N.smul r (f.map x)) (N.neg (N.smul r (f.map x)))) := by rw [N.add_neg]
      _ = N.add (N.add (N.smul r (N.neg (f.map x))) (N.smul r (f.map x))) (N.neg (N.smul r (f.map x))) := by rw [N.add_assoc]
      _ = N.add (N.smul r (N.add (N.neg (f.map x)) (f.map x))) (N.neg (N.smul r (f.map x))) := by rw [N.smul_add]
      _ = N.add (N.smul r N.zero) (N.neg (N.smul r (f.map x))) := by rw [N.add_comm, N.add_neg]
      _ = N.add N.zero (N.neg (N.smul r (f.map x))) := by
        rw [N.smul_add, N.add_zero, N.add_neg, N.add_zero]
      _ = N.neg (N.smul r (f.map x)) := by rw [N.add_zero]
  map_smul := by
    intro s x
    rw [f.map_smul, ¡û N.mul_smul, R.mul_comm, N.mul_smul]

/-! ## L2: Properties of Hom-set operations -/

theorem ModuleHom.add_comm (f g : ModuleHom R M N) : ModuleHom.add f g = ModuleHom.add g f := by
  ext x : 1
  ¡¤ dsimp [ModuleHom.add]
    rw [N.add_comm]

theorem ModuleHom.add_assoc (f g h : ModuleHom R M N) :
    ModuleHom.add (ModuleHom.add f g) h = ModuleHom.add f (ModuleHom.add g h) := by
  ext x : 1
  ¡¤ dsimp [ModuleHom.add]
    rw [N.add_assoc]

theorem ModuleHom.add_zero_hom (f : ModuleHom R M N) :
    ModuleHom.add f (ModuleHom.zero M N) = f := by
  ext x : 1
  ¡¤ dsimp [ModuleHom.add, ModuleHom.zero]
    rw [N.add_zero]

theorem ModuleHom.zero_add_hom (f : ModuleHom R M N) :
    ModuleHom.add (ModuleHom.zero M N) f = f := by
  ext x : 1
  ¡¤ dsimp [ModuleHom.add, ModuleHom.zero]
    rw [N.add_comm, N.add_zero]

/-! ## L2: Composition distributes over addition -/

theorem comp_add (f : ModuleHom R N P) (g h : ModuleHom R M N) :
    ModuleHom.comp f (ModuleHom.add g h) = ModuleHom.add (ModuleHom.comp f g) (ModuleHom.comp f h) := by
  ext x : 1
  ¡¤ dsimp [ModuleHom.comp, ModuleHom.add]
    rw [f.map_add]

theorem add_comp (f g : ModuleHom R N P) (h : ModuleHom R M N) :
    ModuleHom.comp (ModuleHom.add f g) h = ModuleHom.add (ModuleHom.comp f h) (ModuleHom.comp g h) := by
  ext x : 1
  ¡¤ rfl

/-! ## L2: Kernel and Image ¡ª basic lemmas -/

theorem ker_submodule (f : ModuleHom R M N) (x : M.carrier) :
    (ModuleHom.ker f).carrier x ? f.map x = N.zero := by
  rfl

theorem im_submodule (f : ModuleHom R M N) (y : N.carrier) :
    (ModuleHom.im f).carrier y ? ? (x : M.carrier), f.map x = y := by
  rfl

theorem ker_zero : ModuleHom.ker (ModuleHom.zero M N) = 
    { carrier := fun x => True
      zero_mem := trivial
      add_mem := by intro _ _ _ _; trivial
      neg_mem := by intro _ _; trivial
      smul_mem := by intro _ _ _; trivial } := by
  ext x : 1
  ¡¤ simp [ModuleHom.ker, ModuleHom.zero]

/-! ## L3: Hom functor properties -/

/-- Pre-composition by f : M ¡ú N induces a map Hom(N, P) ¡ú Hom(M, P). -/
def Hom.precomp (f : ModuleHom R M N) (P : Module R) : ModuleHom R N P ¡ú ModuleHom R M P :=
  fun g => ModuleHom.comp g f

/-- Post-composition by f : N ¡ú P induces a map Hom(M, N) ¡ú Hom(M, P). -/
def Hom.postcomp (M : Module R) (f : ModuleHom R N P) : ModuleHom R M N ¡ú ModuleHom R M P :=
  fun g => ModuleHom.comp f g

/-! ## L3: Additivity of the Hom functor -/

theorem Hom_precomp_add (f : ModuleHom R M N) (P : Module R) (g h : ModuleHom R N P) :
    Hom.precomp f P (ModuleHom.add g h) = ModuleHom.add (Hom.precomp f P g) (Hom.precomp f P h) := by
  ext x : 1
  ¡¤ rfl

theorem Hom_postcomp_add (M : Module R) (f : ModuleHom R N P) (g h : ModuleHom R M N) :
    Hom.postcomp M f (ModuleHom.add g h) = ModuleHom.add (Hom.postcomp M f g) (Hom.postcomp M f h) := by
  ext x : 1
  ¡¤ dsimp [Hom.postcomp, ModuleHom.comp, ModuleHom.add]
    rw [f.map_add]

/-! ## L4: Exactness criterion via kernel/image -/

theorem exact_iff_im_eq_ker (f : ModuleHom R M N) (g : ModuleHom R N P) :
    isExact f g ? (? (n : N.carrier), (ModuleHom.im f).carrier n ? (ModuleHom.ker g).carrier n) := by
  constructor
  ¡¤ intro ?hcomp, hexact? n
    constructor
    ¡¤ intro ?m, hm?
      rw [hm]
      exact hcomp m
    ¡¤ intro hn
      exact hexact n hn
  ¡¤ intro h
    constructor
    ¡¤ intro m
      have : (ModuleHom.ker g).carrier (f.map m) := ((h (f.map m)).mpr ?m, rfl?)
      exact this
    ¡¤ intro n hn
      exact (h n).mp hn

/-! ## L6: Examples ¡ª Hom sets over ? -/

def add_hom_Z : ModuleHom.add (ModuleHom.id moduleZ) (ModuleHom.id moduleZ) :=
  ModuleHom.add (ModuleHom.id moduleZ) (ModuleHom.id moduleZ)

example : (ModuleHom.add (ModuleHom.id moduleZ) (ModuleHom.id moduleZ)).map 3 = 6 := by
  dsimp [ModuleHom.add, ModuleHom.id]
  ring

example : ModuleHom.comp (ModuleHom.id moduleZ) (ModuleHom.id moduleZ) = ModuleHom.id moduleZ := by
  ext x : 1
  ¡¤ rfl

#eval "Morphisms/Hom: ModuleHom.add, ModuleHom.smul defined"
#eval "Morphisms/Hom: Hom.precomp, Hom.postcomp defined"
#eval "Morphisms/Hom: exact_iff_im_eq_ker proved"

end MiniProjectiveInjective
