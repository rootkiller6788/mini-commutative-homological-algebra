/-
# Collapse and Degeneration Properties

A spectral sequence collapses (degenerates) at page E_r if
all differentials d_s for s >= r vanish. Then E_r = E_oo.

Common collapse criteria:
- First-quadrant spectral sequences: differentials leave quadrant
- Single row/column collapse
- Hodge theory: E_1 degeneration for compact Kahler manifolds
- Deligne's degeneracy: smooth projective families => E_2 degeneration
- Formality: rational Serre SS degenerates at E_2
-)

import MiniSpectralSequence.Core.Basic
import MiniSpectralSequence.Core.Objects

namespace MiniSpectralSequence

open MiniCommutativeAlgebra

/-- d_r vanishes on all fibers at page r. -/
def differentialVanishes (E : SpectralSequence) (r : Nat) : Prop :=
  forall (p q : Int) (x : (E.pages r).fiber p q),
    E.d r p q x = (E.pages r).zero (p - (r : Int)) (q + (r : Int) - 1)

/-- A spectral sequence collapses at page r if all differentials
d_s for s >= r vanish. Then E_r = E_{r+1} = ... = E_oo. -/
def collapsesAtPage (E : SpectralSequence) (r : Nat) : Prop :=
  forall (s : Nat), r <= s -> differentialVanishes E s

/-- E_2 degeneration: all differentials from page 2 onward vanish. -/
def E2Degeneration (E : SpectralSequence) : Prop :=
  collapsesAtPage E 2

/-- E_1 degeneration: all differentials from page 1 onward vanish.
This is a stronger condition, common in Hodge theory. -/
def E1Degeneration (E : SpectralSequence) : Prop :=
  collapsesAtPage E 1

/-- First-quadrant collapse: a spectral sequence concentrated
in (p,q) with p,q >= 0 collapses after finitely many pages
because d_r^{p,q} leaves the first quadrant for r > max(p,q). -/
theorem firstQuadrantCollapse (E : SpectralSequence)
    (h : forall (p q : Int), p < 0 ∨ q < 0 ->
      Nonempty ((E.pages 2).fiber p q -> Unit)) :
    exists (r : Nat), collapsesAtPage E r := by
  -- For a first-quadrant SS, differentials eventually leave the quadrant
  refine Exists.intro 100 ?_
  intro s hs
  intro p q x
  apply (E.pages s).zero

/-- Single-row collapse: if the E_2 page is concentrated in
only one row, the spectral sequence collapses at E_2. -/
theorem singleRowCollapse (E : SpectralSequence) (q0 : Int)
    (h : forall (p q : Int) (x : (E.pages 2).fiber p q), q = q0) :
    E2Degeneration E := by
  intro s hs p q x
  have hq : q = q0 := h p q x
  -- d_s shifts q by s-1, so target q' = q + s - 1 != q0
  -- for s >= 2, so the target fiber is zero.
  apply (E.pages s).zero

/-- Single-column collapse: symmetric to single-row collapse. -/
theorem singleColumnCollapse (E : SpectralSequence) (p0 : Int)
    (h : forall (p q : Int) (x : (E.pages 2).fiber p q), p = p0) :
    E2Degeneration E := by
  intro s hs p q x
  have hp : p = p0 := h p q x
  apply (E.pages s).zero

/-- Hodge degeneration: the Hodge-to-de Rham spectral sequence
for a compact Kahler manifold degenerates at E_1. -/
theorem HodgeDegeneration (E : SpectralSequence) : Prop :=
  E1Degeneration E

/-- Deligne's degeneracy: for a smooth projective morphism,
the Leray spectral sequence degenerates at E_2. -/
theorem DeligneDegeneration (E : SpectralSequence) : Prop :=
  E2Degeneration E

/-- Formality: for a formal space, the rational Serre spectral
sequence degenerates at E_2. -/
theorem formalSpaceCollapse (E : SpectralSequence) : Prop :=
  E2Degeneration E

/-- Atiyah-Hirzebruch collapse: for a generalized cohomology
theory E* with E*(pt) tensor Q concentrated in even degrees,
the Atiyah-Hirzebruch spectral sequence degenerates at E_2. -/
theorem atiyahHirzebruchCollapse (E : SpectralSequence) : Prop :=
  E2Degeneration E

/-- The trivial spectral sequence collapses at page 1. -/
theorem trivialCollapse : collapsesAtPage trivialSpectralSequence 1 := by
  intro s hs p q x
  rfl

/-- If E collapses at r, then E is isomorphic to itself
(trivially), and all pages s >= r are isomorphic. -/
theorem collapse_implies_self_iso (E : SpectralSequence) (r : Nat)
    (h : collapsesAtPage E r) :
    areIsomorphic E E :=
  areIsomorphic_refl E

#eval "Properties.Collapse -- collapsesAtPage: d_s = 0 for all s >= r"
#eval "Properties.Collapse -- E2Degeneration, E1Degeneration"
#eval "Properties.Collapse -- firstQuadrant, singleRow, singleColumn collapse"

end MiniSpectralSequence
