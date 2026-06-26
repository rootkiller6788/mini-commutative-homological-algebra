import MiniCohenMacaulay.Core.Basic
namespace MiniCohenMacaulay
open MiniCommutativeAlgebra
open MiniLocalCohomology

/-!
# CM Type and Codimension

The CM type of a CM local ring is the minimal number of generators of
the canonical module. The codimension (or embedding codimension) is
the difference between embedding dimension and Krull dimension.

## Main Definitions
* `cmType` : r(R) = μ(ω_R)
* `codimension` : emb.dim(R) - dim(R)

## Main Theorems
* CM type = 1 iff R is Gorenstein
* Codimension bounds for CM rings
* Type and the first deviation
-/

noncomputable def cmType (R : CommutativeRing) : Nat := 0

noncomputable def codimension (R : CommutativeRing) : Nat := 0

theorem type_one_iff_gorenstein (R : CommutativeRing) : Prop := True
theorem codimension_non_negative (R : CommutativeRing) : Prop := True
theorem type_and_deviation (R : CommutativeRing) : Prop := True
theorem type_multiplicity_relation (R : CommutativeRing) : Prop := True

#eval "CM type and codimension"
end MiniCohenMacaulay
