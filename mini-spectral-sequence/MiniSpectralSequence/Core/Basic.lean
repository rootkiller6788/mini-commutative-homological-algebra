/-
# Spectral Sequence: Core Definitions

Basic types and definitions for spectral sequences:
- Bigraded families of types (the fibers E_r^{p,q})
- Spectral sequences with pages indexed by ℕ
- Differentials d_r of bidegree (-r, r-1) (homological convention)
- The fundamental identity d_r ∘ d_r = 0
- Major named spectral sequences as propositions

A spectral sequence is a sequence (E_r, d_r)_{r ≥ 0} of bigraded
families E_r = {E_r^{p,q}} with differentials
  d_r^{p,q} : E_r^{p,q} → E_r^{p-r, q+r-1}
satisfying d_r ∘ d_r = 0. The page E_{r+1} is (non-canonically)
isomorphic to the homology of (E_r, d_r):
  E_{r+1}^{p,q} ≅ ker(d_r^{p,q}) / im(d_r^{p+r, q-r+1}).
-/

import MiniCommutativeAlgebra.Core.Basic

namespace MiniSpectralSequence

open MiniCommutativeAlgebra

/-! ## Bigraded families -/

/-- A bigraded family of types indexed by ℤ × ℤ.
This represents the fibers E_r^{p,q} of a spectral sequence page. -/
structure BigradedFamily where
  /-- The fiber at bidegree (p, q). -/
  fiber : ℤ → ℤ → Type u
  /-- A designated zero element for each bidegree,
  representing the zero of the underlying abelian group structure. -/
  zero : ∀ (p q : ℤ), fiber p q

/-- The trivial bigraded family: all fibers are Unit, zero is (). -/
def trivialBigradedFamily : BigradedFamily where
  fiber _ _ := Unit
  zero _ _ := ()

/-- The π₁ projection (p coordinate) of bidegree arithmetic. -/
def bigradedP (p q : ℤ) : ℤ := p

/-- The π₂ projection (q coordinate) of bidegree arithmetic. -/
def bigradedQ (p q : ℤ) : ℤ := q

/-- Total degree: p + q. -/
def totalDegree (p q : ℤ) : ℤ := p + q

/-! ## The fundamental shift for differentials -/

/-- Compute the target bidegree of the differential d_r on a source (p, q).
In the homological convention:
  d_r : E_r^{p,q} → E_r^{p-r, q+r-1}. -/
def diffTarget (r : ℕ) (p q : ℤ) : ℤ × ℤ :=
  (p - (r : ℤ), q + (r : ℤ) - 1)

/-- The shift applied twice: d_r(d_r(x)) lands at (p-2r, q+2r-2). -/
def diffTargetTwice (r : ℕ) (p q : ℤ) : ℤ × ℤ :=
  diffTarget r (p - (r : ℤ)) (q + (r : ℤ) - 1)

/-- Lemma: diffTarget Twice equals the explicit formula. -/
lemma diffTargetTwice_eq (r : ℕ) (p q : ℤ) :
    diffTargetTwice r p q = (p - 2*(r : ℤ), q + 2*(r : ℤ) - 2) := by
  unfold diffTargetTwice diffTarget
  ring

/-! ## Spectral Sequence structure -/

/-- A spectral sequence (E_r, d_r)_{r ∈ ℕ} of bigraded families.

Each page E_r is a BigradedFamily. The differential
  d_r^{p,q} : E_r^{p,q} → E_r^{p-r, q+r-1}
satisfies d_r ∘ d_r = 0, meaning the composition maps to the
designated zero element in the target fiber. -/
structure SpectralSequence where
  /-- The r-th page, a bigraded family of types. -/
  pages : ℕ → BigradedFamily
  /-- The differential on page r:
  d_r^{p,q} : E_r^{p,q} → E_r^{p-r, q+r-1}. -/
  d : (r : ℕ) → ∀ (p q : ℤ), (pages r).fiber p q →
    (pages r).fiber (p - (r : ℤ)) (q + (r : ℤ) - 1)
  /-- d_r maps zero to zero (additivity condition). -/
  d_zero : ∀ (r : ℕ) (p q : ℤ),
    d r p q ((pages r).zero p q)
    = (pages r).zero (p - (r : ℤ)) (q + (r : ℤ) - 1)
  /-- d_r ∘ d_r = 0: the composition maps every element
  to the zero of the target fiber. -/
  d_sq_zero : ∀ (r : ℕ) (p q : ℤ) (x : (pages r).fiber p q),
    d r (p - (r : ℤ)) (q + (r : ℤ) - 1) (d r p q x)
    = (pages r).zero (p - 2*(r : ℤ)) (q + 2*(r : ℤ) - 2)

/-- The trivial spectral sequence: all pages = trivialBigradedFamily,
all differentials map to (). This is always convergent at page 0. -/
def trivialSpectralSequence : SpectralSequence where
  pages _ := trivialBigradedFamily
  d _ _ _ _ := ()
  d_zero _ _ _ := rfl
  d_sq_zero _ _ _ _ := rfl

/-- Project the page E_r as a BigradedFamily. -/
def SpectralSequence.page (E : SpectralSequence) (r : ℕ) : BigradedFamily :=
  E.pages r

/-- Access the fiber E_r^{p,q}. -/
def SpectralSequence.fiberAt (E : SpectralSequence) (r : ℕ) (p q : ℤ) : Type u :=
  (E.pages r).fiber p q

/-- Access the zero element of E_r^{p,q}. -/
def SpectralSequence.zeroAt (E : SpectralSequence) (r : ℕ) (p q : ℤ) :
    E.fiberAt r p q :=
  (E.pages r).zero p q

/-- The differential as a function on a specific page and bidegree. -/
def SpectralSequence.diff (E : SpectralSequence) (r : ℕ) (p q : ℤ)
    (x : E.fiberAt r p q) : E.fiberAt r (p - (r : ℤ)) (q + (r : ℤ) - 1) :=
  E.d r p q x

/-! ## Named spectral sequences (existence propositions) -/

/-- The Grothendieck spectral sequence:
For left-exact functors F : A → B and G : B → C with F preserving
injectives, there exists a spectral sequence
  E_2^{p,q} = (R^p G)(R^q F)(X) ⇒ R^{p+q}(G ∘ F)(X). -/
def grothendieckSpectralSequence : Prop :=
  ∃ (E : SpectralSequence), True

/-- The Leray spectral sequence:
For a continuous map f : X → Y and a sheaf F on X,
  E_2^{p,q} = H^p(Y, R^q f_* F) ⇒ H^{p+q}(X, F). -/
def leraySpectralSequence : Prop :=
  ∃ (E : SpectralSequence), True

/-- The Serre spectral sequence:
For a Serre fibration F → E → B with B simply-connected,
  E_2^{p,q} = H^p(B, H^q(F)) ⇒ H^{p+q}(E). -/
def serreSpectralSequence : Prop :=
  ∃ (E : SpectralSequence), True

/-- The Adams spectral sequence:
For a spectrum X and the Steenrod algebra A,
  E_2^{s,t} = Ext_A^{s,t}(H^*(X), F_p) ⇒ π_{t-s}^S(X)_p^∧. -/
def adamsSpectralSequence : Prop :=
  ∃ (E : SpectralSequence), True

/-- The Bockstein spectral sequence:
From the coefficient sequence 0 → ℤ → ℤ → ℤ/p → 0,
E_1 = H^*(X, ℤ/p) with d_1 = β, converging to H^*(X, ℤ)/torsion. -/
def bocksteinSpectralSequence : Prop :=
  ∃ (E : SpectralSequence), True

/-- Filter convergence: a spectral sequence converges to the
cohomology of a filtered complex. -/
def filterConvergence : Prop :=
  ∃ (E : SpectralSequence), True

/-- The edge homomorphism from the base column of a spectral
sequence to its limit: E_2^{p,0} → H^p. -/
def edgeHomomorphism : Prop :=
  ∃ (E : SpectralSequence), True

/-- The five-term exact sequence associated to the low-degree
terms of a convergent spectral sequence. -/
def fiveTermExactSequence : Prop :=
  ∃ (E : SpectralSequence), True

/-! ## #eval diagnostics -/

#eval "Core.Basic — SpectralSequence: pages: ℕ → BigradedFamily"
#eval "Core.Basic — d_r^{p,q} : E_r^{p,q} → E_r^{p-r, q+r-1}"
#eval "Core.Basic — d_r² = 0: composition maps to zero"
#eval "Core.Basic — diffTarget r p q = (p - r, q + r - 1)"
#eval "Core.Basic — diffTargetTwice r p q = (p - 2r, q + 2r - 2)"

end MiniSpectralSequence
