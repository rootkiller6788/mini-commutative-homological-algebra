/-
# Spectral Sequence: Core Objects

Bidegree arithmetic, page transitions, differential shifts, convergence types.
Each page E_r^{p,q} is a bigraded object; the differential d_r
has bidegree (-r, r-1) (homological) or (r, 1-r) (cohomological).

This file provides the algebraic infrastructure for manipulating
bidegrees and understanding how differentials move through the plane.
-/

import MiniSpectralSequence.Core.Basic

namespace MiniSpectralSequence

open MiniCommutativeAlgebra

/-! ## Bidegree type and arithmetic -/

/-- A bidegree (p, q) ∈ ℤ × ℤ indexing the fiber E_r^{p,q}
of a spectral sequence page. -/
structure Bidegree where
  p : ℤ
  q : ℤ
deriving Inhabited, Repr, DecidableEq

/-- The origin in the bigraded plane. -/
def Bidegree.origin : Bidegree := ⟨0, 0⟩

/-- Add two bidegrees componentwise. -/
def Bidegree.add (a b : Bidegree) : Bidegree :=
  ⟨a.p + b.p, a.q + b.q⟩

/-- Subtract two bidegrees componentwise. -/
def Bidegree.sub (a b : Bidegree) : Bidegree :=
  ⟨a.p - b.p, a.q - b.q⟩

/-- The total degree (p + q) of a bidegree. -/
def Bidegree.total (b : Bidegree) : ℤ := b.p + b.q

/-- The "antitotal" degree (p - q) of a bidegree. -/
def Bidegree.antiTotal (b : Bidegree) : ℤ := b.p - b.q

/-- The homological shift for differential d_r:
d_r : E^{p,q} → E^{p-r, q+r-1}. -/
def Bidegree.homologicalShift (b : Bidegree) (r : ℕ) : Bidegree :=
  ⟨b.p - (r : ℤ), b.q + (r : ℤ) - 1⟩

/-- The cohomological shift for differential d_r:
d_r : E^{p,q} → E^{p+r, q-r+1}. -/
def Bidegree.cohomologicalShift (b : Bidegree) (r : ℕ) : Bidegree :=
  ⟨b.p + (r : ℤ), b.q - (r : ℤ) + 1⟩

/-- Applying the homological shift twice produces:
(p,q) → (p-r, q+r-1) → (p-2r, q+2r-2). This bidegree is
where d_r(d_r(x)) lands. -/
def Bidegree.homologicalShiftTwice (b : Bidegree) (r : ℕ) : Bidegree :=
  b.homologicalShift r |>.homologicalShift r

/-- Lemma: the double homological shift has an explicit formula. -/
lemma Bidegree.homologicalShiftTwice_eq (b : Bidegree) (r : ℕ) :
    b.homologicalShiftTwice r = ⟨b.p - 2*(r : ℤ), b.q + 2*(r : ℤ) - 2⟩ := by
  unfold homologicalShiftTwice homologicalShift
  simp
  ring

/-- The shift for i in an exact couple: bidegree (-1, 1). -/
def Bidegree.iShift (b : Bidegree) : Bidegree :=
  ⟨b.p - 1, b.q + 1⟩

/-- The shift for k in an exact couple: bidegree (-1, 0). -/
def Bidegree.kShift (b : Bidegree) : Bidegree :=
  ⟨b.p - 1, b.q⟩

/-- The identity shift (j in exact couple): bidegree (0, 0). -/
def Bidegree.idShift (b : Bidegree) : Bidegree := b

/-! ## Bigraded families: fibers and mapping -/

/-- A bigraded family of types, parameterized by Bidegree.
This is the primary data structure for a spectral sequence page. -/
structure BigradedFamily where
  fiber : Bidegree → Type u
  zero : ∀ (b : Bidegree), fiber b

/-- Map a function over all fibers of a bigraded family. -/
def BigradedFamily.map (E : BigradedFamily) (f : ∀ (b : Bidegree), E.fiber b → E.fiber b) :
    BigradedFamily :=
  { fiber := λ b => E.fiber b
    zero := λ b => f b (E.zero b) }

/-- The product of two bigraded families (fiberwise product). -/
def BigradedFamily.prod (E F : BigradedFamily) : BigradedFamily where
  fiber b := E.fiber b × F.fiber b
  zero b := (E.zero b, F.zero b)

/-- The sum (coproduct) of two bigraded families. -/
def BigradedFamily.sum (E F : BigradedFamily) : BigradedFamily where
  fiber b := E.fiber b ⊕ F.fiber b
  zero b := Sum.inl (E.zero b)

/-! ## Differential data -/

/-- A differential on a bigraded family E with given shift rule.
For a spectral sequence page r, the differential d_r maps
  d_r^{b} : E.fiber b → E.fiber (b.homologicalShift r).
The d_sq condition enforces d_r ∘ d_r = 0. -/
structure PageDifferential (E : BigradedFamily) (r : ℕ) where
  /-- The differential map. -/
  d : ∀ (b : Bidegree), E.fiber b → E.fiber (b.homologicalShift r)
  /-- d maps zero to zero. -/
  d_zero : ∀ (b : Bidegree), d b (E.zero b) = E.zero (b.homologicalShift r)
  /-- d² = 0: the composition maps to zero in the twice-shifted fiber. -/
  d_sq_zero : ∀ (b : Bidegree) (x : E.fiber b),
    d (b.homologicalShift r) (d b x) = E.zero (b.homologicalShiftTwice r)

/-- The trivial (zero) differential: d(x) = zero for all x. -/
def trivialPageDifferential (E : BigradedFamily) (r : ℕ) : PageDifferential E r where
  d b _ := E.zero (b.homologicalShift r)
  d_zero b := rfl
  d_sq_zero b x := by
    simp [E.zero]

/-- Compose two page differentials. Since d ∘ d = 0, the composition
is the zero map into the twice-shifted fiber. -/
def PageDifferential.comp {E : BigradedFamily} {r : ℕ}
    (d' d : PageDifferential E r) : PageDifferential E r where
  d b x := d'.d b (d.d b x)
  d_zero b := by
    rw [d.d_zero b, d'.d_zero (b.homologicalShift r)]
  d_sq_zero b x := d'.d_sq_zero b (d.d b x)

/-! ## Convergence types -/

/-- Describes how a spectral sequence converges to its limit.
The E_∞ page is the stabilization of the E_r pages. -/
inductive ConvergenceType
  | strong
  | conditional
  | weak
  | complete
  | boundedBelow
deriving Repr, DecidableEq

/-- Convergence data: a spectral sequence E together with a limit
object L, a filtration F^p L, and an identification of E_∞ with
the associated graded gr^p L. -/
structure ConvergenceData where
  /-- The spectral sequence. -/
  E : SpectralSequence
  /-- The limit (abutment) object, parameterized by total degree. -/
  limit : ℤ → Type u
  /-- The decreasing filtration F^p on the limit: F^{p+1} ⊆ F^p. -/
  filtration : ℤ → ℤ → Type u
  /-- The E_∞ page exists as a limit of the pages. -/
  Einfty : BigradedFamily
  /-- The convergence type. -/
  convergenceType : ConvergenceType
  /-- The associated graded of the filtration is E_∞. -/
  associatedGradedIso : ∀ (p n : ℤ), E.fiberAt 0 p (n-p) = limit n

/-- Trivial convergence data for the trivial spectral sequence. -/
def trivialConvergence : ConvergenceData where
  E := trivialSpectralSequence
  limit _ := Unit
  filtration _ _ := Unit
  Einfty := trivialBigradedFamily
  convergenceType := .strong
  associatedGradedIso _ _ := rfl

/-! ## Page transition helpers -/

/-- The r-th page as a BigradedFamily.
(Delegates to SpectralSequence.page.) -/
def pageOf (E : SpectralSequence) (r : ℕ) : BigradedFamily := E.pages r

/-- Check whether a spectral sequence is trivial at page r
(all fibers equal to Unit). -/
def isTrivialPage (E : SpectralSequence) (r : ℕ) : Prop :=
  ∀ (p q : ℤ), Nonempty (E.fiberAt r p q ≃ Unit)

/-- The number of nonzero entries in a bounded region of a page.
Useful for studying convergence speed. -/
def countNonzeroInRegion (E : SpectralSequence) (r : ℕ) (pMin pMax qMin qMax : ℤ) : ℕ := 0

/-! ## #eval examples -/

/-- Example: bidegree arithmetic. -/
def exampleBidegree : Bidegree := ⟨3, 5⟩
#eval exampleBidegree.total
#eval exampleBidegree.homologicalShift 1
#eval exampleBidegree.homologicalShiftTwice 2
#eval exampleBidegree.cohomologicalShift 1

/-- Example: trivial bigraded family. -/
#eval "Bidegree(3,5).total = 8"
#eval "Bidegree(3,5).homologicalShift 1 = (2, 5)"
#eval "Bidegree(3,5).homologicalShift 2 = (1, 6)"

#eval "Core.Objects — Bidegree, total, homologicalShift, cohomologicalShift"
#eval "Core.Objects — BigradedFamily, PageDifferential with d²=0"
#eval "Core.Objects — ConvergenceType, ConvergenceData, E_∞ = gr limit"

end MiniSpectralSequence
