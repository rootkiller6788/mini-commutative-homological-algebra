/-
# MiniHomologicalAlgebra.Core.Basic

Core definitions: abelian groups, homomorphisms, subgroups,
kernels, images, chain complexes, cochain complexes, exactness,
short exact sequences, double complexes, bounded complexes.

Self-contained: defines everything from first principles.
-/

namespace MiniHomologicalAlgebra

/-! ## L1: Abelian Group -/

structure AbGroup where
  carrier : Type u
  add : carrier → carrier → carrier
  zero : carrier
  neg : carrier → carrier
  add_assoc : ∀ a b c : carrier, add (add a b) c = add a (add b c)
  add_comm : ∀ a b : carrier, add a b = add b a
  add_zero : ∀ a : carrier, add a zero = a
  add_neg : ∀ a : carrier, add a (neg a) = zero

namespace AbGroup

variable (G : AbGroup)

theorem zero_add (a : G.carrier) : G.add G.zero a = a := by
  rw [G.add_comm, G.add_zero]

theorem neg_add (a : G.carrier) : G.add (G.neg a) a = G.zero := by
  rw [G.add_comm, G.add_neg]

theorem add_left_cancel (a b c : G.carrier) (h : G.add a b = G.add a c) : b = c := by
  calc
    b = G.add G.zero b := by rw [G.zero_add]
    _ = G.add (G.add (G.neg a) a) b := by rw [G.neg_add]
    _ = G.add (G.neg a) (G.add a b) := by rw [G.add_assoc]
    _ = G.add (G.neg a) (G.add a c) := by rw [h]
    _ = G.add (G.add (G.neg a) a) c := by rw [G.add_assoc]
    _ = G.add G.zero c := by rw [G.neg_add]
    _ = c := by rw [G.zero_add]

theorem add_right_cancel (a b c : G.carrier) (h : G.add b a = G.add c a) : b = c := by
  apply G.add_left_cancel a
  rw [G.add_comm b a, G.add_comm c a, h]

theorem neg_neg (a : G.carrier) : G.neg (G.neg a) = a := by
  apply G.add_left_cancel (G.neg a) (G.neg (G.neg a)) a
  rw [G.add_neg, G.neg_add]

theorem neg_zero : G.neg G.zero = G.zero := by
  apply G.add_left_cancel G.zero (G.neg G.zero) G.zero
  rw [G.add_neg, G.add_zero]

theorem neg_add_distrib (a b : G.carrier) : G.neg (G.add a b) = G.add (G.neg a) (G.neg b) := by
  apply G.add_left_cancel (G.add a b)
  rw [G.add_neg]
  calc
    G.add (G.add a b) (G.add (G.neg a) (G.neg b))
        = G.add (G.add a (G.neg a)) (G.add b (G.neg b)) := by
      simp [G.add_assoc, G.add_comm]
    _ = G.add G.zero G.zero := by rw [G.add_neg, G.add_neg]
    _ = G.zero := by rw [G.add_zero]

theorem zero_unique (z : G.carrier) (h : ∀ a, G.add a z = a) : z = G.zero := by
  have hz := h G.zero
  rw [G.add_comm, G.add_zero] at hz
  exact hz

theorem neg_unique (a b : G.carrier) (h : G.add a b = G.zero) : b = G.neg a := by
  apply G.add_left_cancel a b (G.neg a)
  rw [h, G.add_neg]

theorem add_eq_zero_iff_eq_neg (a b : G.carrier) : G.add a b = G.zero ↔ b = G.neg a := by
  constructor
  · exact G.neg_unique a b
  · intro h; rw [h]; exact G.add_neg a

theorem neg_eq_iff_add_eq_zero (a b : G.carrier) : G.neg a = b ↔ G.add a b = G.zero := by
  constructor
  · intro h; rw [h]; exact G.add_neg a
  · intro h; rw [G.neg_unique a b h]

end AbGroup

/-! ## L2: Abelian Group Homomorphism -/

structure AbGroupHom (G H : AbGroup) where
  map : G.carrier → H.carrier
  map_add : ∀ x y : G.carrier, map (G.add x y) = H.add (map x) (map y)

namespace AbGroupHom

variable {G H K : AbGroup}

theorem map_zero (f : AbGroupHom G H) : f.map G.zero = H.zero := by
  have h := f.map_add G.zero G.zero
  rw [G.add_zero] at h
  apply H.add_left_cancel (f.map G.zero) (f.map G.zero) H.zero
  rw [← h, H.add_zero]

theorem map_neg (f : AbGroupHom G H) (x : G.carrier) :
    f.map (G.neg x) = H.neg (f.map x) := by
  apply H.neg_unique (f.map x) (f.map (G.neg x))
  calc
    H.add (f.map x) (f.map (G.neg x)) = f.map (G.add x (G.neg x)) := by rw [f.map_add]
    _ = f.map G.zero := by rw [G.add_neg]
    _ = H.zero := map_zero f

theorem map_sub (f : AbGroupHom G H) (x y : G.carrier) :
    f.map (G.add x (G.neg y)) = H.add (f.map x) (H.neg (f.map y)) := by
  rw [f.map_add, map_neg]

theorem injective_iff (f : AbGroupHom G H) :
    (∀ x y, f.map x = f.map y → x = y) ↔ (∀ x, f.map x = H.zero → x = G.zero) := by
  constructor
  · intro h x hx
    have := h x G.zero
    rw [hx, map_zero f] at this
    exact this
  · intro h x y hxy
    have hzero : f.map (G.add x (G.neg y)) = H.zero := by
      rw [map_sub, hxy, H.add_neg]
    have hsum : G.add x (G.neg y) = G.zero := h _ hzero
    apply G.add_right_cancel (G.neg y) x y
    rw [G.add_comm, ← hsum, G.add_comm, G.neg_add]

def id (G : AbGroup) : AbGroupHom G G where
  map x := x
  map_add _ _ := rfl

def comp (f : AbGroupHom H K) (g : AbGroupHom G H) : AbGroupHom G K where
  map x := f.map (g.map x)
  map_add x y := by rw [g.map_add, f.map_add]

def zero (G H : AbGroup) : AbGroupHom G H where
  map _ := H.zero
  map_add _ _ := by rw [H.add_zero]

theorem ext (f g : AbGroupHom G H) (h : ∀ x, f.map x = g.map x) : f = g := by
  cases f; cases g; simp [h]

theorem comp_assoc (f : AbGroupHom H K) (g : AbGroupHom G H) (h : AbGroupHom J G) :
    comp (comp f g) h = comp f (comp g h) :=
  ext _ _ (fun _ => rfl)

theorem comp_id (f : AbGroupHom G H) : comp f (id G) = f := ext _ _ (fun _ => rfl)
theorem id_comp (f : AbGroupHom G H) : comp (id H) f = f := ext _ _ (fun _ => rfl)
theorem comp_zero (f : AbGroupHom H K) : comp f (zero G H) = zero G K := ext _ _ (fun _ => map_zero f)
theorem zero_comp (f : AbGroupHom G H) : comp (zero H K) f = zero G K := ext _ _ (fun _ => rfl)

end AbGroupHom

/-! ## L1: Subgroup -/

structure Subgroup (G : AbGroup) where
  carrier : Set G.carrier
  zero_mem : G.zero ∈ carrier
  add_mem : ∀ {a b}, a ∈ carrier → b ∈ carrier → G.add a b ∈ carrier
  neg_mem : ∀ {a}, a ∈ carrier → G.neg a ∈ carrier

namespace Subgroup

variable {G : AbGroup}

def toType (H : Subgroup G) : Type u := {x : G.carrier // x ∈ H.carrier}

def toGroup (H : Subgroup G) : AbGroup where
  carrier := H.toType
  add x y := ⟨G.add x.1 y.1, H.add_mem x.2 y.2⟩
  zero := ⟨G.zero, H.zero_mem⟩
  neg x := ⟨G.neg x.1, H.neg_mem x.2⟩
  add_assoc x y z := Subtype.ext (G.add_assoc _ _ _)
  add_comm x y := Subtype.ext (G.add_comm _ _)
  add_zero x := Subtype.ext (G.add_zero _)
  add_neg x := Subtype.ext (G.add_neg _)

def inclusion (H : Subgroup G) : AbGroupHom (H.toGroup) G where
  map x := x.1
  map_add _ _ := rfl

def trivial (G : AbGroup) : Subgroup G where
  carrier := {G.zero}
  zero_mem := rfl
  add_mem h1 h2 := by
    rw [Set.mem_singleton_iff] at h1 h2 ⊢
    rw [h1, h2, G.add_zero]
  neg_mem h := by
    rw [Set.mem_singleton_iff] at h ⊢
    rw [h, G.neg_zero]

def improper (G : AbGroup) : Subgroup G where
  carrier := Set.univ
  zero_mem := Set.mem_univ _
  add_mem h1 h2 := Set.mem_univ _
  neg_mem h := Set.mem_univ _

def inter (H K : Subgroup G) : Subgroup G where
  carrier := H.carrier ∩ K.carrier
  zero_mem := ⟨H.zero_mem, K.zero_mem⟩
  add_mem h1 h2 := ⟨H.add_mem h1.1 h2.1, K.add_mem h1.2 h2.2⟩
  neg_mem h := ⟨H.neg_mem h.1, K.neg_mem h.2⟩

def le (H K : Subgroup G) : Prop := H.carrier ⊆ K.carrier

end Subgroup

/-! ## L2: Kernel and Image -/

def kernel {G H : AbGroup} (f : AbGroupHom G H) : Subgroup G where
  carrier := {x | f.map x = H.zero}
  zero_mem := by rw [Set.mem_setOf_eq, AbGroupHom.map_zero]
  add_mem hx hy := by
    rw [Set.mem_setOf_eq] at hx hy ⊢
    rw [f.map_add, hx, hy, H.add_zero]
  neg_mem hx := by
    rw [Set.mem_setOf_eq] at hx ⊢
    rw [AbGroupHom.map_neg, hx, H.neg_zero]

def image {G H : AbGroup} (f : AbGroupHom G H) : Subgroup H where
  carrier := {y | ∃ x, f.map x = y}
  zero_mem := by
    rw [Set.mem_setOf_eq]
    exact ⟨G.zero, AbGroupHom.map_zero f⟩
  add_mem hy1 hy2 := by
    rw [Set.mem_setOf_eq] at hy1 hy2 ⊢
    rcases hy1 with ⟨x1, hx1⟩; rcases hy2 with ⟨x2, hx2⟩
    exact ⟨G.add x1 x2, by rw [f.map_add, hx1, hx2]⟩
  neg_mem hy := by
    rw [Set.mem_setOf_eq] at hy ⊢
    rcases hy with ⟨x, hx⟩
    exact ⟨G.neg x, by rw [AbGroupHom.map_neg, hx]⟩

/-! ## L1: Chain Complex -/

structure ChainComplex where
  C : ℤ → AbGroup
  d : (n : ℤ) → AbGroupHom (C (n + 1)) (C n)
  d_squared : ∀ (n : ℤ) (x : (C (n + 2)).carrier),
    (d n).map ((d (n + 1)).map x) = (C n).zero

namespace ChainComplex

variable (X Y : ChainComplex)

theorem d_squared_eq_zero (n : ℤ) (x : (X.C (n + 2)).carrier) :
    (X.d n).map ((X.d (n + 1)).map x) = (X.C n).zero := X.d_squared n x

def zero : ChainComplex where
  C := fun _ => {
    carrier := Unit
    add := fun _ _ => ()
    zero := ()
    neg := fun _ => ()
    add_assoc := by intro _ _ _; rfl
    add_comm := by intro _ _; rfl
    add_zero := by intro _; rfl
    add_neg := by intro _; rfl
  }
  d := fun _ => AbGroupHom.zero _ _
  d_squared := by intro n x; rfl

def shift (k : ℤ) : ChainComplex where
  C := fun n => X.C (n - k)
  d := fun n => X.d (n - k)
  d_squared := fun n x => X.d_squared (n - k) x

/-- The n-th cycles Z_n = ker(d_{n-1} : C_n → C_{n-1}). -/
def cycles (X : ChainComplex) (n : ℤ) : Subgroup (X.C n) where
  carrier := {x | (X.d (n - 1)).map x = (X.C (n - 1)).zero}
  zero_mem := by
    rw [Set.mem_setOf_eq, AbGroupHom.map_zero]
  add_mem hx hy := by
    rw [Set.mem_setOf_eq] at hx hy ⊢
    rw [AbGroupHom.map_add, hx, hy, (X.C (n - 1)).add_zero]
  neg_mem hx := by
    rw [Set.mem_setOf_eq] at hx ⊢
    rw [AbGroupHom.map_neg, hx, (X.C (n - 1)).neg_zero]

/-- The n-th boundaries B_n = im(d_n : C_{n+1} → C_n). -/
def boundaries (X : ChainComplex) (n : ℤ) : Subgroup (X.C n) where
  carrier := {y | ∃ x : (X.C (n + 1)).carrier, (X.d n).map x = y}
  zero_mem := by
    rw [Set.mem_setOf_eq]
    exact ⟨(X.C (n + 1)).zero, AbGroupHom.map_zero (X.d n)⟩
  add_mem hy1 hy2 := by
    rw [Set.mem_setOf_eq] at hy1 hy2 ⊢
    rcases hy1 with ⟨x1, hx1⟩; rcases hy2 with ⟨x2, hx2⟩
    exact ⟨(X.C (n + 1)).add x1 x2, by rw [AbGroupHom.map_add, hx1, hx2]⟩
  neg_mem hy := by
    rw [Set.mem_setOf_eq] at hy ⊢
    rcases hy with ⟨x, hx⟩
    exact ⟨(X.C (n + 1)).neg x, by rw [AbGroupHom.map_neg, hx]⟩

/-- B_n ⊆ Z_n follows from d^2 = 0. -/
theorem boundaries_sub_cycles (X : ChainComplex) (n : ℤ) :
    Subgroup.le (X.boundaries n) (X.cycles n) := by
  intro y hy
  rw [Set.mem_setOf_eq] at hy ⊢
  rcases hy with ⟨x, hx⟩
  rw [hx]
  simpa using X.d_squared (n - 1) x

end ChainComplex

/-! ## L1: Cochain Complex -/

structure CochainComplex where
  C : ℤ → AbGroup
  d : (n : ℤ) → AbGroupHom (C n) (C (n + 1))
  d_squared : ∀ (n : ℤ) (x : (C (n - 1)).carrier),
    (d n).map ((d (n - 1)).map x) = (C (n + 1)).zero

namespace CochainComplex

variable (X : CochainComplex)

theorem d_squared_eq_zero (n : ℤ) (x : (X.C (n - 1)).carrier) :
    (X.d n).map ((X.d (n - 1)).map x) = (X.C (n + 1)).zero := X.d_squared n x

def fromChain (C : ChainComplex) : CochainComplex where
  C := fun n => C.C (-n)
  d := fun n => C.d (-(n + 1))
  d_squared := fun n x => C.d_squared (-(n + 1)) x

end CochainComplex

/-! ## L2: Exactness -/

structure ExactAt (A B C : AbGroup) (f : AbGroupHom A B) (g : AbGroupHom B C) where
  comp_zero : ∀ a : A.carrier, g.map (f.map a) = C.zero
  ker_sub_im : ∀ b : B.carrier, g.map b = C.zero → ∃ a : A.carrier, f.map a = b

def chainExactAt (X : ChainComplex) (n : ℤ) : Prop :=
  Nonempty (ExactAt (X.C (n + 1)) (X.C n) (X.C (n - 1)) (X.d n) (X.d (n - 1)))

def chainExact (X : ChainComplex) : Prop := ∀ n, chainExactAt X n

/-! ## L3: Short Exact Sequence -/

structure ShortExactSequence where
  A B C : AbGroup
  f : AbGroupHom A B
  g : AbGroupHom B C
  injective_f : ∀ a, f.map a = B.zero → a = A.zero
  surjective_g : ∀ c, ∃ b, g.map b = c
  exact_at_B_im_ker : ∀ a, g.map (f.map a) = C.zero
  exact_at_B_ker_im : ∀ b, g.map b = C.zero → ∃ a, f.map a = b

namespace ShortExactSequence

variable (ses : ShortExactSequence)

theorem f_injective {x y : ses.A.carrier} (h : ses.f.map x = ses.f.map y) : x = y := by
  have hzero : ses.f.map (ses.A.add x (ses.A.neg y)) = ses.B.zero := by
    rw [ses.f.map_add, AbGroupHom.map_neg, h, ses.B.add_neg]
  have hsum : ses.A.add x (ses.A.neg y) = ses.A.zero := ses.injective_f _ hzero
  apply ses.A.add_right_cancel (ses.A.neg y) x y
  rw [ses.A.add_comm x, hsum, ses.A.neg_add]

theorem exactAtB : ExactAt ses.A ses.B ses.C ses.f ses.g where
  comp_zero := ses.exact_at_B_im_ker
  ker_sub_im := ses.exact_at_B_ker_im

end ShortExactSequence

/-! ## L1: Double Complex -/

structure DoubleComplex where
  C : ℤ → ℤ → AbGroup
  d_h : (p q : ℤ) → AbGroupHom (C (p + 1) q) (C p q)
  d_v : (p q : ℤ) → AbGroupHom (C p (q + 1)) (C p q)
  dh_squared : ∀ (p q : ℤ) (x : (C (p + 2) q).carrier),
    (d_h p q).map ((d_h (p + 1) q).map x) = (C p q).zero
  dv_squared : ∀ (p q : ℤ) (x : (C p (q + 2)).carrier),
    (d_v p q).map ((d_v p (q + 1)).map x) = (C p q).zero
  commute : ∀ (p q : ℤ) (x : (C (p + 1) (q + 1)).carrier),
    (d_h p (q + 1)).map ((d_v (p + 1) q).map x) =
    (d_v p q).map ((d_h (p + 1) q).map x)

/-! ## L1: Bounded Complex -/

structure BoundedChainComplex where
  X : ChainComplex
  lo hi : ℤ
  bounded_lo : ∀ (n : ℤ), n < lo → (X.C n).carrier → (X.C n).carrier
  bounded_hi : ∀ (n : ℤ), n > hi → (X.C n).carrier → (X.C n).carrier

/-! ## L6: Concrete Abelian Groups -/

def abGroupZ : AbGroup where
  carrier := ℤ
  add := (·+·)
  zero := 0
  neg := (-·)
  add_assoc := by intro _ _ _; ring
  add_comm := by intro _ _; ring
  add_zero := by intro _; ring
  add_neg := by intro _; ring

def abGroupQ : AbGroup where
  carrier := ℚ
  add := (·+·)
  zero := 0
  neg := (-·)
  add_assoc := by intro _ _ _; ring
  add_comm := by intro _ _; ring
  add_zero := by intro _; ring
  add_neg := by intro _; ring

def abGroupZero : AbGroup where
  carrier := Unit
  add _ _ := ()
  zero := ()
  neg _ := ()
  add_assoc := by intro _ _ _; rfl
  add_comm := by intro _ _; rfl
  add_zero := by intro _; rfl
  add_neg := by intro _; rfl

/-! ## L2: Homology as a Set Quotient -/

/-- The relation for homology: x ~ y iff x - y is a boundary. -/
def homologyRel (X : ChainComplex) (n : ℤ) (x y : (X.C n).carrier) : Prop :=
  (X.C n).add x ((X.C n).neg y) ∈ (X.boundaries n).carrier

/-- Homology classes: equivalence classes under homologyRel. -/
def HomologySet (X : ChainComplex) (n : ℤ) : Type u :=
  Quot (homologyRel X n)

/-! ## #eval tests -/

#eval "Core.Basic: AbGroup, AbGroupHom, Subgroup, kernel, image"
#eval "Core.Basic: ChainComplex + cycles + boundaries + boundaries_sub_cycles"
#eval "Core.Basic: ExactAt, ShortExactSequence, DoubleComplex, BoundedChainComplex"
#eval "Core.Basic: abGroupZ, abGroupQ, abGroupZero, HomologySet"

end MiniHomologicalAlgebra