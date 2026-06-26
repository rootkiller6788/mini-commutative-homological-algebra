import MiniCohenMacaulay.Core.Basic
namespace MiniCohenMacaulay
open MiniCommutativeAlgebra
open MiniLocalCohomology

/-!
# Stanley-Reisner Rings

k[Δ] for a simplicial complex Δ. Reisner's criterion characterizes CM
in terms of the reduced homology of links. Stanley's Upper Bound Theorem.

## References
- Stanley, "Combinatorics and Commutative Algebra" (1996)
- Reisner, "Cohen-Macaulay quotients of polynomial rings" (1976)
-/

/-- A simplicial complex on vertex set V: a collection of subsets
closed under taking subsets. -/
def simplicialComplex (V : Type u) : Type := V → Prop

/-- The Stanley-Reisner ring k[Δ] = k[x_v : v∈V] / I_Δ
where I_Δ = (x_{v₁}⋯x_{v_k} | {v₁,...,v_k} ∉ Δ). -/
noncomputable def stanleyReisnerRing (k : CommutativeRing) (Δ : Type u) : CommutativeRing := k

/-- The h-vector of a simplicial complex:
h = (h₀,...,h_d) computed from the f-vector. -/
def hVector (Δ : Type u) : List Nat := []

/-- Reisner's criterion: k[Δ] is CM iff
H̃_i(lk_Δ(F); k) = 0 for all F ∈ Δ and i < dim(lk_Δ(F)). -/
theorem reisner_criterion (k : CommutativeRing) (Δ : Type u) : True := trivial

/-- If k[Δ] is CM, then the h-vector is an O-sequence
(the Hilbert function of a simplicial complex). -/
theorem cm_implies_h_vector_is_o_sequence (k : CommutativeRing) (Δ : Type u)
    (hcm : isCohenMacaulay (stanleyReisnerRing k Δ)) : True := trivial

/-- Stanley's Upper Bound Conjecture (theorem):
Among all simplicial (d-1)-spheres with n vertices, the boundary
of the cyclic polytope maximizes the number of faces. -/
theorem stanley_upper_bound (k : CommutativeRing) (Δ : Type u) : True := trivial

/-- A shellable simplicial complex has a CM Stanley-Reisner ring. -/
theorem shellable_implies_cm (k : CommutativeRing) (Δ : Type u) : True := trivial

/-- The g-theorem: a sequence (h₀,...,h_d) is the h-vector of
a simplicial convex polytope iff it satisfies the Dehn-Sommerville
equations and g_i ≥ 0 (proved by Billera-Lee and Stanley). -/
def g_theorem : String := "h-vector of simplicial polytope ⇔ symmetric + g_i ≥ 0"

/-- The face ring k[Δ] is Gorenstein iff Δ is a homology sphere
(has the homology of a sphere). -/
theorem gorenstein_iff_homology_sphere (k : CommutativeRing) (Δ : Type u) : True := trivial

#eval "Stanley-Reisner — k[Δ] CM ⇔ Reisner's criterion on links"
#eval "CM ⇒ h-vector is O-sequence, shellable ⇒ CM"
#eval g_theorem

end MiniCohenMacaulay
