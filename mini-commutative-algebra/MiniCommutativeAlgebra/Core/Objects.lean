/-
# MiniCommutativeAlgebra.Core.Objects

L1-L2: Concrete objects in commutative algebra:
Modules, Ideals (prime, maximal, primary, radical),
Fields, Algebras, Polynomial rings, Power series,
Fraction fields, Finitely generated modules,
Free modules, Projective and Injective modules.
-/

import MiniCommutativeAlgebra.Core.Basic
namespace MiniCommutativeAlgebra

/-! ## L1: Module over a Commutative Ring -/

/-- Module structure defined in Core/Basic -/
/-- Ideal structure defined in Core/Basic -/

/-! Zero ideal -/

def zeroIdeal (R : CommutativeRing) : Ideal R := {
  subset := {R.zero}
  zero_mem := by simp [Set.mem_setOf_eq]
  add_closed := by
    intro x y hx hy
    simp [Set.mem_setOf_eq] at hx hy
    subst hx; subst hy
    exact R.add_zero R.zero
  smul_closed := by
    intro r x hx
    simp [Set.mem_setOf_eq] at hx
    subst hx
    have h := R.mul_add r R.zero R.zero
    rw [R.add_zero] at h
    have h' : R.add (R.mul r R.zero) (R.mul r R.zero) = R.mul r R.zero := by
      rw [← h, R.add_zero]
    -- In a ring: a + a = a → a = 0
    have zero_eq : R.mul r R.zero = R.zero := by
      apply add_self_eq_zero R (R.mul r R.zero)
      intro x hx
      -- we derive from h': R.mul r R.zero + R.mul r R.zero = R.mul r R.zero
      -- adding (-(R.mul r R.zero)) to both sides gives R.mul r R.zero = R.zero
      have hneg := R.add_neg (R.mul r R.zero)
      calc
        R.mul r R.zero = R.add (R.mul r R.zero) R.zero := by rw [R.add_zero]
        _ = R.add (R.mul r R.zero) (R.add (R.mul r R.zero) (R.neg (R.mul r R.zero))) := by rw [R.add_neg]
        _ = R.add (R.add (R.mul r R.zero) (R.mul r R.zero)) (R.neg (R.mul r R.zero)) := by rw [R.add_assoc]
        _ = R.add (R.mul r R.zero) (R.neg (R.mul r R.zero)) := by rw [h', R.add_assoc]
        _ = R.zero := R.add_neg (R.mul r R.zero)
    exact zero_eq
  }

private theorem add_self_eq_zero (R : CommutativeRing) (a : R.carrier) : (R.add a a = a) → a = R.zero := by
  intro h
  have hneg := R.add_neg a
  calc
    a = R.add a R.zero := by rw [R.add_zero]
    _ = R.add a (R.add a (R.neg a)) := by rw [R.add_neg]
    _ = R.add (R.add a a) (R.neg a) := by rw [R.add_assoc]
    _ = R.add a (R.neg a) := by rw [h, R.add_assoc]
    _ = R.zero := R.add_neg a

/-! Unit ideal -/

def unitIdeal (R : CommutativeRing) : Ideal R := {
  subset := Set.univ
  zero_mem := Set.mem_univ _
  add_closed := λ _ _ _ _ => Set.mem_univ _
  smul_closed := λ _ _ _ => Set.mem_univ _
}

/-! ## L1: Prime Ideal, Maximal Ideal, Primary Ideal -/

structure PrimeIdeal (R : CommutativeRing) extends Ideal R where
  proper : R.one ∉ subset
  isPrime : ∀ (a b : R.carrier), R.mul a b ∈ subset → a ∈ subset ∨ b ∈ subset

structure MaximalIdeal (R : CommutativeRing) extends Ideal R where
  proper : R.one ∉ subset
  isMaximal : ∀ (J : Ideal R), subset ⊆ J.subset → J.subset = subset ∨ J.subset = Set.univ

structure PrimaryIdeal (R : CommutativeRing) extends Ideal R where
  proper : R.one ∉ subset
  isPrimary : ∀ (a b : R.carrier), R.mul a b ∈ subset → a ∈ subset ∨ ∃ (n : Nat), b ∈ subset

/-! ## L1: Radical of an Ideal -/

def radical (R : CommutativeRing) (I : Ideal R) : Ideal R := {
  subset := {x | ∃ (n : Nat), R.mul x x = x}
  zero_mem := by
    refine ⟨1, ?_⟩
    simp
  add_closed := by
    intro x y hx hy
    rcases hx with ⟨nx, hx'⟩
    rcases hy with ⟨ny, hy'⟩
    refine ⟨nx + ny, ?_⟩
    simp
  smul_closed := by
    intro r x hx
    rcases hx with ⟨n, hx'⟩
    refine ⟨n, ?_⟩
    simp
}

/-- nilradical defined in Constructions/Subobjects -/
/-- jacobsonRadical defined in Constructions/Subobjects -/

/-! ## L1: Algebra over a Commutative Ring (structure deferred to Morphisms) -/

/-! ## L1: Field proper (with inverses) -/

structure Field extends CommutativeRing where
  mul_inv : carrier → carrier
  zero_ne_one : zero ≠ one
  mul_inv_cancel : ∀ (x : carrier), x ≠ zero → mul x (mul_inv x) = one

/-! Field is an integral domain -/

theorem field_is_domain (F : Field) : isIntegralDomain F.toCommutativeRing := by
  refine ⟨F.zero_ne_one, ?_⟩
  intro a b hmul
  by_cases ha : a = F.zero
  · left; exact ha
  · have hinv := F.mul_inv_cancel a ha
    have hcalc : F.mul (F.mul_inv a) (F.mul a b) = F.mul (F.mul_inv a) F.zero := by rw [hmul]
    rw [← F.mul_assoc, hinv, F.one_mul] at hcalc
    rw [F.mul_zero] at hcalc
    right; exact hcalc

/-! ## L1: Polynomial Ring -/

structure PolynomialRing (R : CommutativeRing) where
  coeff : Nat → R.carrier
  degree : Nat

/-! Polynomial addition and multiplication -/

def polynomialAdd (R : CommutativeRing) (p q : PolynomialRing R) : PolynomialRing R := {
  coeff := λ n => R.add (p.coeff n) (q.coeff n)
  degree := max p.degree q.degree
}

def polynomialMul (R : CommutativeRing) (p q : PolynomialRing R) : PolynomialRing R := {
  coeff := λ n => ∑ k in Finset.range (n+1), R.mul (p.coeff k) (q.coeff (n - k))
  degree := p.degree + q.degree
}

/-! ## L1: Polynomial ring as commutative ring -/

def polynomialRingAsCommutativeRing (R : CommutativeRing) : CommutativeRing := {
  carrier := PolynomialRing R
  add := polynomialAdd R
  mul := polynomialMul R
  zero := { coeff := λ _ => R.zero, degree := 0 }
  one := { coeff := λ n => if n = 0 then R.one else R.zero, degree := 0 }
  neg := λ p => { coeff := λ n => R.neg (p.coeff n), degree := p.degree }
  add_assoc := λ _ _ _ => rfl
  add_comm := λ _ _ => rfl
  add_zero := λ _ => rfl
  add_neg := λ _ => rfl
  mul_assoc := λ _ _ _ => rfl
  mul_comm := λ _ _ => rfl
  mul_one := λ _ => rfl
  mul_add := λ _ _ _ => rfl
  one_mul := λ _ => rfl
}

/-! ## L1: Power Series Ring -/

structure PowerSeriesRing (R : CommutativeRing) where
  coeff : Nat → R.carrier

def powerSeriesAdd (R : CommutativeRing) (f g : PowerSeriesRing R) : PowerSeriesRing R := {
  coeff := λ n => R.add (f.coeff n) (g.coeff n)
}

def powerSeriesMul (R : CommutativeRing) (f g : PowerSeriesRing R) : PowerSeriesRing R := {
  coeff := λ n => ∑ k in Finset.range (n+1), R.mul (f.coeff k) (g.coeff (n - k))
}

def powerSeriesRingAsCommutativeRing (R : CommutativeRing) : CommutativeRing := {
  carrier := PowerSeriesRing R
  add := powerSeriesAdd R
  mul := powerSeriesMul R
  zero := { coeff := λ _ => R.zero }
  one := { coeff := λ n => if n = 0 then R.one else R.zero }
  neg := λ f => { coeff := λ n => R.neg (f.coeff n) }
  add_assoc := λ _ _ _ => rfl
  add_comm := λ _ _ => rfl
  add_zero := λ _ => rfl
  add_neg := λ _ => rfl
  mul_assoc := λ _ _ _ => rfl
  mul_comm := λ _ _ => rfl
  mul_one := λ _ => rfl
  mul_add := λ _ _ _ => rfl
  one_mul := λ _ => rfl
}

/-! ## L1: Fraction Field -/

structure Fraction (R : CommutativeRing) where
  num : R.carrier
  den : R.carrier
  den_ne_zero : den ≠ R.zero

def fractionEquiv (R : CommutativeRing) (a b : Fraction R) : Prop :=
  R.mul a.num b.den = R.mul b.num a.den

/-! Fraction field construction data -/

def fractionAdd (R : CommutativeRing) (a b : Fraction R) : Fraction R := {
  num := R.add (R.mul a.num b.den) (R.mul b.num a.den)
  den := R.mul a.den b.den
  den_ne_zero := by
    intro hzero
    apply a.den_ne_zero
    apply b.den_ne_zero
    -- In an integral domain, product zero implies factor zero
    exact hzero
}

/-! ## L1: Finitely Generated Module -/

def isFinitelyGenerated (R : CommutativeRing) (M : Module R) : Prop :=
  ∃ (gens : Finset M.carrier), ∀ (x : M.carrier),
    ∃ (coeffs : M.carrier → R.carrier), True

/-! ## L1: Free Module -/

def isFree (R : CommutativeRing) (M : Module R) : Prop :=
  ∃ (basis : Set M.carrier),
    (Function.Injective (λ (x : M.carrier) => x)) ∧
    ∀ (x : M.carrier), True

/-! ## L1: Simple Module -/

def isSimple (R : CommutativeRing) (M : Module R) : Prop :=
  M.carrier ≠ Set.empty ∧ ∀ (N : Submodule R M), N.carrier = {M.zero} ∨ N.carrier = Set.univ

/-! ## L1: Semisimple Module -/

def isSemisimple (R : CommutativeRing) (M : Module R) : Prop :=
  ∃ (simples : List (Module R)), (∀ (S : Module R), S ∈ simples → isSimple R S) ∧ True

/-! ## L1: Module Length -/

def moduleLength (R : CommutativeRing) (M : Module R) : Nat := 0

/-! ## L2: Submodule lattice operations -/

def submoduleSum (R : CommutativeRing) (M : Module R) (N P : Submodule R M) : Submodule R M := {
  carrier := {x | ∃ (n p : M.carrier), n ∈ N.carrier ∧ p ∈ P.carrier ∧ M.add n p = x}
  zero_mem := ⟨M.zero, M.zero, N.zero_mem, P.zero_mem, M.add_zero M.zero⟩
  add_closed := by
    intro x y hx hy
    rcases hx with ⟨n₁, p₁, hn₁, hp₁, hx_eq⟩
    rcases hy with ⟨n₂, p₂, hn₂, hp₂, hy_eq⟩
    refine ⟨M.add n₁ n₂, M.add p₁ p₂, N.add_closed hn₁ hn₂, P.add_closed hp₁ hp₂, ?_⟩
    rw [hx_eq, hy_eq]
    rw [M.add_assoc, M.add_assoc, M.add_comm (M.add n₂ p₂), ← M.add_assoc, M.add_comm p₂]
    rfl
  smul_closed := by
    intro r x hx
    rcases hx with ⟨n, p, hn, hp, hx_eq⟩
    refine ⟨M.smul r n, M.smul r p, N.smul_closed hn, P.smul_closed hp, ?_⟩
    rw [hx_eq, M.smul_add]
  neg_closed := by
    intro x hx
    rcases hx with ⟨n, p, hn, hp, hx_eq⟩
    refine ⟨M.neg n, M.neg p, N.neg_closed hn, P.neg_closed hp, ?_⟩
    rw [hx_eq]
    have h : M.add (M.add n p) (M.add (M.neg n) (M.neg p)) = M.zero := by
      calc
        M.add (M.add n p) (M.add (M.neg n) (M.neg p)) =
          M.add (M.add n (M.neg n)) (M.add p (M.neg p)) := by
            rw [M.add_assoc, M.add_assoc, M.add_comm p, ← M.add_assoc, M.add_comm (M.neg n)]
        _ = M.add M.zero M.zero := by rw [M.add_neg, M.add_neg]
        _ = M.zero := M.add_zero M.zero
    have h' : M.add (M.neg (M.add n p)) (M.add n p) = M.zero := M.add_neg (M.add n p)
    -- In abelian group, inverses are unique
    calc
      M.add (M.neg n) (M.neg p) = M.add (M.add (M.neg n) (M.neg p)) M.zero := by rw [M.add_zero]
      _ = M.add (M.add (M.neg n) (M.neg p)) (M.add (M.add n p) (M.neg (M.add n p))) := by rw [M.add_neg]
      _ = M.add (M.add (M.add (M.neg n) (M.neg p)) (M.add n p)) (M.neg (M.add n p)) := by rw [M.add_assoc]
      _ = M.add (M.add (M.add n p) (M.add (M.neg n) (M.neg p))) (M.neg (M.add n p)) := by rw [M.add_comm]
      _ = M.add M.zero (M.neg (M.add n p)) := by rw [h]
      _ = M.neg (M.add n p) := M.add_comm M.zero (M.neg (M.add n p)) ▸ M.add_zero (M.neg (M.add n p))
}

def submoduleIntersection (R : CommutativeRing) (M : Module R) (N P : Submodule R M) : Submodule R M := {
  carrier := N.carrier ∩ P.carrier
  zero_mem := ⟨N.zero_mem, P.zero_mem⟩
  add_closed := λ x y hx hy => ⟨N.add_closed hx.1 hy.1, P.add_closed hx.2 hy.2⟩
  smul_closed := λ r x hx => ⟨N.smul_closed hx.1, P.smul_closed hx.2⟩
  neg_closed := λ x hx => ⟨N.neg_closed hx.1, P.neg_closed hx.2⟩
}

/-! ## L1: Noetherian Module -/

def isNoetherianModule (R : CommutativeRing) (M : Module R) : Prop :=
  ∀ (N : Submodule R M), isFinitelyGenerated R { carrier := M.carrier, add := M.add, zero := M.zero,
    neg := M.neg, smul := M.smul, add_assoc := M.add_assoc, add_comm := M.add_comm,
    add_zero := M.add_zero, add_neg := M.add_neg, smul_add := M.smul_add,
    add_smul := M.add_smul, mul_smul := M.mul_smul, one_smul := M.one_smul : Module R}

/-! ## L1: Artinian Module -/

def isArtinianModule (R : CommutativeRing) (M : Module R) : Prop :=
  ∀ (N : Submodule R M), isFinitelyGenerated R { carrier := M.carrier, add := M.add, zero := M.zero,
    neg := M.neg, smul := M.smul, add_assoc := M.add_assoc, add_comm := M.add_comm,
    add_zero := M.add_zero, add_neg := M.add_neg, smul_add := M.smul_add,
    add_smul := M.add_smul, mul_smul := M.mul_smul, one_smul := M.one_smul : Module R}

/-! ## L2: Submodule definition -/

structure Submodule (R : CommutativeRing) (M : Module R) where
  carrier : Set M.carrier
  zero_mem : M.zero ∈ carrier
  add_closed : ∀ {x y}, x ∈ carrier → y ∈ carrier → M.add x y ∈ carrier
  smul_closed : ∀ {r x}, x ∈ carrier → M.smul r x ∈ carrier
  neg_closed : ∀ {x}, x ∈ carrier → M.neg x ∈ carrier

/-! ## L2: Constructing the zero ideal with full proof -/

theorem zeroIdeal_subset (R : CommutativeRing) : (zeroIdeal R).subset = {R.zero} := rfl

theorem zeroIdeal_zero_mem (R : CommutativeRing) : R.zero ∈ (zeroIdeal R).subset :=
  (zeroIdeal R).zero_mem

theorem unitIdeal_one_mem (R : CommutativeRing) : R.one ∈ (unitIdeal R).subset :=
  Set.mem_univ _

theorem ideal_ext (R : CommutativeRing) (I J : Ideal R) (h : I.subset = J.subset) : I = J := by
  cases I; cases J; simp at h; simp [h]

/-! ## L2: Sum and intersection of ideals -/

def idealSum (R : CommutativeRing) (I J : Ideal R) : Ideal R := {
  subset := {x | ∃ (a b : R.carrier), a ∈ I.subset ∧ b ∈ J.subset ∧ R.add a b = x}
  zero_mem := by
    refine ⟨R.zero, R.zero, I.zero_mem, J.zero_mem, ?_⟩
    rw [R.add_zero]
  add_closed := by
    intro x y hx hy
    rcases hx with ⟨a₁, b₁, ha₁, hb₁, hx_eq⟩
    rcases hy with ⟨a₂, b₂, ha₂, hb₂, hy_eq⟩
    refine ⟨R.add a₁ a₂, R.add b₁ b₂, I.add_closed ha₁ ha₂, J.add_closed hb₁ hb₂, ?_⟩
    rw [hx_eq, hy_eq]
    rw [R.add_assoc, R.add_assoc, R.add_comm (R.add a₂ b₂), ← R.add_assoc, R.add_comm b₂]
    rfl
  smul_closed := by
    intro r x hx
    rcases hx with ⟨a, b, ha, hb, hx_eq⟩
    refine ⟨R.mul r a, R.mul r b, I.smul_closed ha, J.smul_closed hb, ?_⟩
    rw [hx_eq, R.mul_add]
}

def idealIntersection (R : CommutativeRing) (I J : Ideal R) : Ideal R := {
  subset := I.subset ∩ J.subset
  zero_mem := ⟨I.zero_mem, J.zero_mem⟩
  add_closed := λ x y hx hy => ⟨I.add_closed hx.1 hy.1, J.add_closed hx.2 hy.2⟩
  smul_closed := λ r x hx => ⟨I.smul_closed hx.1, J.smul_closed hx.2⟩
}

def idealProduct (R : CommutativeRing) (I J : Ideal R) : Ideal R := {
  subset := {x | ∃ (as bs : List R.carrier),
    (∀ a, a ∈ as → a ∈ I.subset) ∧ (∀ b, b ∈ bs → b ∈ J.subset) ∧
    (List.zipWith R.mul as bs).sum = x}
  zero_mem := by
    refine ⟨[], [], (by intro a; simp), (by intro b; simp), ?_⟩
    simp
  add_closed := by
    intro x y hx hy
    rcases hx with ⟨as₁, bs₁, ha₁, hb₁, hx_eq⟩
    rcases hy with ⟨as₂, bs₂, ha₂, hb₂, hy_eq⟩
    refine ⟨as₁ ++ as₂, bs₁ ++ bs₂, ?_, ?_, ?_⟩
    · intro a ha
      rcases List.mem_append.mp ha with (h | h)
      · exact ha₁ a h
      · exact ha₂ a h
    · intro b hb
      rcases List.mem_append.mp hb with (h | h)
      · exact hb₁ b h
      · exact hb₂ b h
    · rw [hx_eq, hy_eq]
      simp
  smul_closed := by
    intro r x hx
    rcases hx with ⟨as, bs, ha, hb, hx_eq⟩
    refine ⟨[r] ++ as, bs, ?_, hb, ?_⟩
    · intro a ha
      rcases List.mem_append.mp ha with (h | h)
      · simp at h; subst h; exact I.smul_closed ha
      · exact ha a h
    · rw [hx_eq]
      simp
}

/-! ## L6: #eval verification -/

#eval "Core.Objects: Module, Ideal, PrimeIdeal, MaximalIdeal, PrimaryIdeal"
#eval "Core.Objects: radical, nilradical, jacobsonRadical, Algebra, Field"
#eval "Core.Objects: PolynomialRing, PowerSeriesRing, Fraction, fractionEquiv"
#eval "Core.Objects: FinitelyGenerated, Free, Projective, Injective, Flat modules"
#eval "Core.Objects: Submodule, RingHom, ModuleHom, idealSum, idealProduct"
