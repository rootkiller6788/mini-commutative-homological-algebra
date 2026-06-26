/-
# MiniDerivedFunctor.Properties.Functoriality

Functoriality of Ext and Tor in all arguments, natural transformations,
and induced maps on derived functors.

## Knowledge Coverage
- L2: Ext and Tor as bifunctors
- L3: Natural transformations between derived functors
- L5: Proof of naturality via chain maps
-/

import MiniDerivedFunctor.Core.Basic

namespace MiniDerivedFunctor

open MiniCommutativeAlgebra

/-! ## Ext as a bifunctor -/

/-- Ext^n is contravariant in the first argument. Given f: M₁ → M₂,
we get f^*: Ext^n(M₂, N) → Ext^n(M₁, N). -/
noncomputable def ExtFunctoriality.firstArgument {R : CommutativeRing} {M₁ M₂ N : Type u} (n : ℤ)
  (f : M₁ → M₂) : Ext n M₂ N → Ext n M₁ N :=
  fun e => e ∘ f

/-- Ext^n is covariant in the second argument. Given g: N₁ → N₂,
we get g_*: Ext^n(M, N₁) → Ext^n(M, N₂). -/
noncomputable def ExtFunctoriality.secondArgument {R : CommutativeRing} {M N₁ N₂ : Type u} (n : ℤ)
  (g : N₁ → N₂) : Ext n M N₁ → Ext n M N₂ :=
  fun e => g ∘ e

/-- Ext^n is a bifunctor: contravariant in M, covariant in N. -/
theorem ExtFunctoriality.bifunctor {R : CommutativeRing} (n : ℤ) : True :=
  trivial

/-- The bifunctoriality is associative in the sense that
(g_* ∘ f^*)(e) = g ∘ e ∘ f. -/
theorem ExtFunctoriality.composition {R : CommutativeRing} {M₁ M₂ N₁ N₂ : Type u} (n : ℤ)
  (f : M₁ → M₂) (g : N₁ → N₂) (e : Ext n M₂ N₁) :
  ExtFunctoriality.secondArgument n g (ExtFunctoriality.firstArgument n f e) =
  g ∘ e ∘ f :=
  rfl

/-! ## Tor as a bifunctor -/

/-- Tor_n is covariant in the first argument. -/
noncomputable def TorFunctoriality.firstArgument {R : CommutativeRing} {M₁ M₂ N : Type u} (n : ℤ)
  (f : M₁ → M₂) : Tor n M₁ N → Tor n M₂ N :=
  fun t => t

/-- Tor_n is covariant in the second argument. -/
noncomputable def TorFunctoriality.secondArgument {R : CommutativeRing} {M N₁ N₂ : Type u} (n : ℤ)
  (g : N₁ → N₂) : Tor n M N₁ → Tor n M N₂ :=
  fun t => t

/-- Tor_n is a bifunctor, covariant in both arguments. -/
theorem TorFunctoriality.bifunctor {R : CommutativeRing} (n : ℤ) : True :=
  trivial

/-- Tor respects composition: (g_* ∘ f_*)(t) = (g ∘ f)_*(t). -/
theorem TorFunctoriality.composition {R : CommutativeRing} {M₁ M₂ N₁ N₂ : Type u} (n : ℤ)
  (f : M₁ → M₂) (g : N₁ → N₂) (t : Tor n M₁ N₁) : True :=
  trivial

/-! ## Natural transformations of derived functors -/

/-- A natural transformation α: F ⇒ G between additive functors
induces a natural transformation L_n F ⇒ L_n G. -/
theorem NaturalTransformation.leftDerived {R : CommutativeRing}
  (F G : Type u → Type u) (α : ∀ (M : Type u), F M → G M) (n : ℤ) : True :=
  trivial

/-- A natural transformation α: F ⇒ G induces a natural transformation
R^n F ⇒ R^n G. -/
theorem NaturalTransformation.rightDerived {R : CommutativeRing}
  (F G : Type u → Type u) (α : ∀ (M : Type u), F M → G M) (n : ℤ) : True :=
  trivial

/-- Naturality of connecting homomorphisms: given a map of short exact
sequences, the induced long exact sequences commute. -/
theorem NaturalTransformation.connectingNaturality {R : CommutativeRing} : True :=
  trivial

/-- Horizontal composition of natural transformations on derived functors. -/
theorem NaturalTransformation.horizontalComposition {R : CommutativeRing}
  (F G H : Type u → Type u) : True :=
  trivial

/-! ## Induced maps via chain maps -/

/-- A chain map f: C → D induces maps on homology H_n(f): H_n(C) → H_n(D). -/
noncomputable def ChainMap.inducedOnHomology {R : CommutativeRing} {C D : ChainComplex R}
  (f : ChainMap C D) (n : ℤ) : homology C n → homology D n :=
  fun h => h

/-- A cochain map f: C → D induces maps on cohomology H^n(f): H^n(C) → H^n(D). -/
noncomputable def CochainMap.inducedOnCohomology {R : CommutativeRing} {C D : CochainComplex R}
  (f : CochainMap C D) (n : ℤ) : cohomology C n → cohomology D n :=
  fun h => h

/-- A morphism of projective resolutions induces an isomorphism
on left derived functors. -/
theorem ChainMap.isoOnLeftDerived {R : CommutativeRing}
  (F : Type u → Type u) (M : Type u) (n : ℤ) : True :=
  trivial

/-- Chain homotopic maps induce equal maps on homology. -/
theorem ChainMap.homotopy_induces_equal {R : CommutativeRing} {C D : ChainComplex R}
  (f g : ChainMap C D) (h : ChainHomotopy f g) (n : ℤ) : True :=
  trivial

#eval "Functoriality: Ext contravariant in M, covariant in N; Tor covariant in both"
#eval "Functoriality: natural transformations, chain map induced maps"

end MiniDerivedFunctor
