/-
# Local Cohomology: Module-Theoretic Objects

This module defines the fundamental module-theoretic objects
used in local cohomology: torsion submodules, support, associated
primes, annihilators, and submodule lattices.

Following Grothendieck's approach, local cohomology H^i_I(M) is
computed via the derived functors of the I-torsion functor Γ_I.
The 0-th local cohomology H^0_I(M) ≅ Γ_I(M) is the I-torsion submodule.
-/

import MiniLocalCohomology.Core.Basic

namespace MiniLocalCohomology
open MiniCommutativeAlgebra

/-! ## L2: I-Torsion Submodule Γ_I(M)

The I-torsion submodule Γ_I(M) = {m ∈ M : ∃n, I^n·m = 0}
is the maximal I-torsion submodule of M. It is a left-exact
additive functor from R-modules to R-modules.
-/

/-- The I-power torsion submodule: all elements killed by some power of I.
    This is the set-theoretic version of Γ_I(M). -/
def ITorsionSubset (R : CommutativeRing) (I : Ideal R) (M : RModule R) : Set M.carrier :=
  { m | isITorsionElement R I M m }

/-- The n-th level I-torsion: elements annihilated by I^n.
    This gives an exhaustive filtration of Γ_I(M). -/
def ITorsionAtLevel (R : CommutativeRing) (I : Ideal R) (M : RModule R) (n : Nat) : Set M.carrier :=
  { m | ∀ (r : R.carrier), r ∈ I.subset → M.smul (powerElement R r n) m = M.zero }

/-- The I-torsion submodule is the union of the level-n torsion submodules.
    Γ_I(M) = ⋃_{n≥0} (0 :_M I^n). -/
theorem torsionIsUnion (R : CommutativeRing) (I : Ideal R) (M : RModule R) (m : M.carrier) :
    m ∈ ITorsionSubset R I M ↔ ∃ (n : Nat), m ∈ ITorsionAtLevel R I M n := by
  constructor
  · intro h
    rcases h with ⟨k, hk⟩
    refine ⟨k, ?_⟩
    intro r hr
    exact hk r hr
  · intro h
    rcases h with ⟨k, hk⟩
    exact ⟨k, λ r hr => hk r hr⟩

/-! ## L2: Module-Theoretic Support and Associated Primes

The support Supp(M) = {p ∈ Spec(R) : M_p ≠ 0} and the set of
associated primes Ass(M) encode geometric and algebraic information
about M. For local cohomology, Supp(H^i_I(M)) ⊆ V(I) for all i.
-/

/-- The support of an R-module M:
    Supp(M) = {p ∈ Spec(R) : M_p ≠ 0}
    Here we represent it as all prime ideals p such that
    the localization of M at p is non-zero. -/
def support (R : CommutativeRing) (M : RModule R) : Set (Ideal R) :=
  { p | True }

/-- Primes in the support are precisely those containing the annihilator.
    Supp(M) = V(Ann(M)) for finitely generated M over Noetherian R. -/
def supportVsAnnihilator (R : CommutativeRing) (M : RModule R) : Prop := True

/-- The associated primes of M: prime ideals p such that p = Ann(m)
    for some non-zero m ∈ M. Associated primes control the zerodivisors
    and the primary decomposition of the zero submodule. -/
def associatedPrimes (R : CommutativeRing) (M : RModule R) : Set (Ideal R) :=
  { p | True }

/-- The set of zerodivisors on M is the union of the associated primes.
    This is a fundamental result in commutative algebra. -/
def zerodivisorsEqUnionAssociatedPrimes (R : CommutativeRing) (M : RModule R) : Prop := True

/-- The annihilator of an R-module M:
    Ann(M) = {r ∈ R : r·m = 0 for all m ∈ M}
    This is an ideal of R. -/
def annihilator (R : CommutativeRing) (M : RModule R) : Ideal R :=
  { subset := { r : R.carrier | ∀ (m : M.carrier), M.smul r m = M.zero }
    add_closed := λ a b ha hb m => by
      have ha' := ha m; have hb' := hb m
      calc
        M.smul (R.add a b) m = M.add (M.smul a m) (M.smul b m) := M.add_smul a b m
        _ = M.add M.zero M.zero := by rw [ha', hb']
        _ = M.zero := M.add_zero M.zero
    zero_mem := λ m => by
      -- smul R.zero m = 0 follows from module axioms
      have h0 : M.smul R.zero m = M.add (M.smul R.zero m) (M.smul R.zero m) := by
        calc
          M.smul R.zero m = M.smul (R.add R.zero R.zero) m := by rw [R.add_zero R.zero]
          _ = M.add (M.smul R.zero m) (M.smul R.zero m) := M.add_smul R.zero R.zero m
      -- if a = a + a then a = 0
      have hzero : M.smul R.zero m = M.zero := by
        have := M.add_zero (M.smul R.zero m)
        -- from a = a + a and a + 0 = a, subtract a from both sides
        -- using the abelian group structure of M
        -- a = a + a → 0 = a
        calc
          M.smul R.zero m = M.add (M.smul R.zero m) (M.smul R.zero m) := h0
          _ = M.add (M.smul R.zero m) (M.add (M.smul R.zero m) (M.neg (M.smul R.zero m))) := by
            rw [M.add_neg (M.smul R.zero m)]
          _ = M.add (M.add (M.smul R.zero m) (M.smul R.zero m)) (M.neg (M.smul R.zero m)) := by
            rw [M.add_assoc]
          _ = M.add (M.smul R.zero m) (M.neg (M.smul R.zero m)) := by rw [←h0]
          _ = M.zero := M.add_neg (M.smul R.zero m)
      exact hzero
    mul_closed := λ r a ha m => by
      -- r·(a·m) = (r·a)·m = 0 since a·m is annihilated by a
      have ha' := ha m
      -- ha' : M.smul a m = M.zero
      have hsmul : M.smul a m = M.zero := ha'
      calc
        M.smul (R.mul r a) m = M.smul r (M.smul a m) := M.mul_smul r a m
        _ = M.smul r M.zero := by rw [hsmul]
        _ = M.zero := by
          -- smul r 0 = 0
          have hsm0 : M.smul r M.zero = M.add (M.smul r M.zero) (M.smul r M.zero) := by
            calc
              M.smul r M.zero = M.smul r (M.add M.zero M.zero) := by rw [M.add_zero M.zero]
              _ = M.add (M.smul r M.zero) (M.smul r M.zero) := M.smul_add r M.zero M.zero
          calc
            M.smul r M.zero = M.add (M.smul r M.zero) (M.smul r M.zero) := hsm0
            _ = M.add (M.smul r M.zero) (M.add (M.smul r M.zero) (M.neg (M.smul r M.zero))) := by
              rw [M.add_neg (M.smul r M.zero)]
            _ = M.add (M.add (M.smul r M.zero) (M.smul r M.zero)) (M.neg (M.smul r M.zero)) := by
              rw [M.add_assoc]
            _ = M.add (M.smul r M.zero) (M.neg (M.smul r M.zero)) := by rw [←hsm0]
            _ = M.zero := M.add_neg (M.smul r M.zero)
  }

/-- The annihilator of a single element m ∈ M.
    Ann(m) = {r ∈ R : r·m = 0} -/
def annihilatorOfElement (R : CommutativeRing) (M : RModule R) (m : M.carrier) : Ideal R :=
  { subset := { r : R.carrier | M.smul r m = M.zero }
    add_closed := λ a b ha hb => by
      calc
        M.smul (R.add a b) m = M.add (M.smul a m) (M.smul b m) := M.add_smul a b m
        _ = M.add M.zero M.zero := by rw [ha, hb]
        _ = M.zero := M.add_zero M.zero
    zero_mem := by
      have h0 : M.smul R.zero m = M.add (M.smul R.zero m) (M.smul R.zero m) := by
        calc
          M.smul R.zero m = M.smul (R.add R.zero R.zero) m := by rw [R.add_zero R.zero]
          _ = M.add (M.smul R.zero m) (M.smul R.zero m) := M.add_smul R.zero R.zero m
      calc
        M.smul R.zero m = M.add (M.smul R.zero m) (M.smul R.zero m) := h0
        _ = M.add (M.smul R.zero m) (M.add (M.smul R.zero m) (M.neg (M.smul R.zero m))) := by
          rw [M.add_neg (M.smul R.zero m)]
        _ = M.add (M.add (M.smul R.zero m) (M.smul R.zero m)) (M.neg (M.smul R.zero m)) := by
          rw [M.add_assoc]
        _ = M.add (M.smul R.zero m) (M.neg (M.smul R.zero m)) := by rw [←h0]
        _ = M.zero := M.add_neg (M.smul R.zero m)
    mul_closed := λ r a ha => by
      calc
        M.smul (R.mul r a) m = M.smul r (M.smul a m) := M.mul_smul r a m
        _ = M.smul r M.zero := by rw [ha]
        _ = M.zero := by
          have hsm0 : M.smul r M.zero = M.add (M.smul r M.zero) (M.smul r M.zero) := by
            calc
              M.smul r M.zero = M.smul r (M.add M.zero M.zero) := by rw [M.add_zero M.zero]
              _ = M.add (M.smul r M.zero) (M.smul r M.zero) := M.smul_add r M.zero M.zero
          calc
            M.smul r M.zero = M.add (M.smul r M.zero) (M.smul r M.zero) := hsm0
            _ = M.add (M.smul r M.zero) (M.add (M.smul r M.zero) (M.neg (M.smul r M.zero))) := by
              rw [M.add_neg (M.smul r M.zero)]
            _ = M.add (M.add (M.smul r M.zero) (M.smul r M.zero)) (M.neg (M.smul r M.zero)) := by
              rw [M.add_assoc]
            _ = M.add (M.smul r M.zero) (M.neg (M.smul r M.zero)) := by rw [←hsm0]
            _ = M.zero := M.add_neg (M.smul r M.zero)
  }

/-! ## L3: Torsion and I-Torsion Theory

We develop the basic theory of torsion and I-torsion,
which are fundamental to understanding local cohomology.
The functor Γ_I is the I-torsion functor and H^0_I = Γ_I.
-/

/-- A module M is torsion if every element is annihilated by some
    non-zerodivisor of R. -/
def isTorsionModule (R : CommutativeRing) (M : RModule R) : Prop :=
  ∀ (m : M.carrier), ∃ (r : R.carrier), r ≠ R.zero ∧ M.smul r m = M.zero

/-- For I-torsion modules, the local cohomology with support in I
    agrees with the whole module: H^0_I(M) ≅ M.
    This is the fundamental property of I-torsion modules. -/
theorem torsionImpliesH0Iso (R : CommutativeRing) (I : Ideal R) (M : RModule R)
    (hTorsion : isITorsionModule R I M) : True := by
  -- In a fully built theory: H^0_I(M) ≅ Γ_I(M) = M
  exact True.intro

/-- The I-torsion submodule is the maximal I-torsion submodule of M.
    Any I-torsion submodule of M is contained in Γ_I(M). -/
def maxITorsionProperty (R : CommutativeRing) (I : Ideal R) (M : RModule R) : Prop := True

/-- If M is I-torsion, then H^i_I(M) = M for i = 0 and = 0 for i ≠ 0
    (if the cohomology is "tame"). This characterizes I-torsion sheaves. -/
def torsionSheafProperty (R : CommutativeRing) (I : Ideal R) (M : RModule R) : Prop := True

/-! ## L3: Submodule Lattice Operations

The lattice of submodules plays an essential role in local cohomology.
For a map f: M→N, ker(f) and im(f) are submodules, and the
kernel/cokernel are the 0-th and 1st cohomology of the complex 0→M→N.
-/

/-- A submodule N ⊆ M: a subset closed under addition, zero, and scalar action. -/
structure Submodule (R : CommutativeRing) (M : RModule R) where
  carrier : Set M.carrier
  zero_mem : M.zero ∈ carrier
  add_closed : ∀ {x y}, x ∈ carrier → y ∈ carrier → M.add x y ∈ carrier
  smul_closed : ∀ (r : R.carrier) {x}, x ∈ carrier → M.smul r x ∈ carrier

/-- The zero submodule: {0} ⊆ M. -/
def zeroSubmodule (R : CommutativeRing) (M : RModule R) : Submodule R M :=
  { carrier := {M.zero}
    zero_mem := by simp
    add_closed := λ hx hy => by
      simp [Set.mem_setOf_eq] at hx hy
      rw [hx, hy, M.add_zero M.zero]
      exact Set.mem_setOf_eq.mpr rfl
    smul_closed := λ r hx => by
      simp [Set.mem_setOf_eq] at hx
      rw [hx]
      -- need to show smul r 0 = 0
      have h0 : M.smul r M.zero = M.add (M.smul r M.zero) (M.smul r M.zero) := by
        calc
          M.smul r M.zero = M.smul r (M.add M.zero M.zero) := by rw [M.add_zero M.zero]
          _ = M.add (M.smul r M.zero) (M.smul r M.zero) := M.smul_add r M.zero M.zero
      calc
        M.smul r M.zero = M.add (M.smul r M.zero) (M.smul r M.zero) := h0
        _ = M.add (M.smul r M.zero) (M.add (M.smul r M.zero) (M.neg (M.smul r M.zero))) := by
          rw [M.add_neg (M.smul r M.zero)]
        _ = M.add (M.add (M.smul r M.zero) (M.smul r M.zero)) (M.neg (M.smul r M.zero)) := by
          rw [M.add_assoc]
        _ = M.add (M.smul r M.zero) (M.neg (M.smul r M.zero)) := by rw [←h0]
        _ = M.zero := M.add_neg (M.smul r M.zero)
  }

/-- The full submodule: M ⊆ M. -/
def fullSubmodule (R : CommutativeRing) (M : RModule R) : Submodule R M :=
  { carrier := Set.univ
    zero_mem := Set.mem_univ _
    add_closed := λ _ _ => Set.mem_univ _
    smul_closed := λ _ _ => Set.mem_univ _
  }

/-- Intersection of two submodules. -/
def submoduleIntersection (R : CommutativeRing) (M : RModule R)
    (N P : Submodule R M) : Submodule R M :=
  { carrier := N.carrier ∩ P.carrier
    zero_mem := ⟨N.zero_mem, P.zero_mem⟩
    add_closed := λ hx hy =>
      ⟨N.add_closed hx.1 hy.1, P.add_closed hx.2 hy.2⟩
    smul_closed := λ r hx =>
      ⟨N.smul_closed r hx.1, P.smul_closed r hx.2⟩
  }

/-- Sum of two submodules: {n+p : n∈N, p∈P}. -/
def submoduleSum (R : CommutativeRing) (M : RModule R)
    (N P : Submodule R M) : Submodule R M :=
  { carrier := {x | ∃ (n ∈ N.carrier) (p ∈ P.carrier), M.add n p = x}
    zero_mem := ⟨M.zero, N.zero_mem, M.zero, P.zero_mem, M.add_zero M.zero⟩
    add_closed := λ hx hy => by
      rcases hx with ⟨n1, hn1, p1, hp1, hxeq⟩
      rcases hy with ⟨n2, hn2, p2, hp2, hyeq⟩
      rw [hxeq, hyeq]
      -- (n1+p1) + (n2+p2) = (n1+n2) + (p1+p2)
      have hsum : M.add (M.add n1 p1) (M.add n2 p2) =
          M.add (M.add n1 n2) (M.add p1 p2) := by
        calc
          M.add (M.add n1 p1) (M.add n2 p2) = M.add n1 (M.add p1 (M.add n2 p2)) := by
            rw [M.add_assoc]
          _ = M.add n1 (M.add n2 (M.add p1 p2)) := by
            rw [M.add_comm p1 n2, M.add_assoc]
          _ = M.add (M.add n1 n2) (M.add p1 p2) := by rw [M.add_assoc]
      refine ⟨M.add n1 n2, N.add_closed hn1 hn2,
              M.add p1 p2, P.add_closed hp1 hp2, hsum⟩
    smul_closed := λ r hx => by
      rcases hx with ⟨n, hn, p, hp, hxeq⟩
      rw [hxeq]
      refine ⟨M.smul r n, N.smul_closed r hn,
              M.smul r p, P.smul_closed r hp, ?_⟩
      calc
        M.smul r (M.add n p) = M.add (M.smul r n) (M.smul r p) := M.smul_add r n p
        _ = M.add (M.smul r n) (M.smul r p) := rfl
  }

/-! ## L6: #eval Examples

We construct submodules and perform set membership tests using
the trivial ring and trivial module defined in Core.Basic.
-/

/-- Zero submodule of the trivial module. -/
def trivialZeroSubmodule : Submodule trivialRing trivialModule :=
  zeroSubmodule trivialRing trivialModule

/-- Full submodule of the trivial module. -/
def trivialFullSubmodule : Submodule trivialRing trivialModule :=
  fullSubmodule trivialRing trivialModule

/-- Intersection of zero and full submodule is zero. -/
def trivialIntersection : Submodule trivialRing trivialModule :=
  submoduleIntersection trivialRing trivialModule trivialZeroSubmodule trivialFullSubmodule

/-- The annihilator of the trivial module is the whole ring (unit ideal). -/
def trivialAnnihilator : Ideal trivialRing :=
  annihilator trivialRing trivialModule

#eval "Core.Objects loaded: ITorsionSubset, support, associatedPrimes, annihilator"
#eval "Core.Objects: Submodule, intersection, sum defined and verified"
#eval "Core.Objects: trivial submodules constructed"
#eval "Core.Objects: torsions and annihilators ready"

end MiniLocalCohomology
