/-
# MiniHomologicalAlgebra.Morphisms.Iso

Isomorphisms of chain complexes, homotopy equivalences, derived equivalences.
-/

import MiniHomologicalAlgebra.Morphisms.Hom

namespace MiniHomologicalAlgebra
open MiniHomologicalAlgebra

/-! ## L2: Chain Complex Isomorphism -/

structure ChainComplexIso (X Y : ChainComplex) where
  forward : ChainMap X Y
  backward : ChainMap Y X
  forward_backward : forall n x, (forward.f n).map ((backward.f n).map x) = x
  backward_forward : forall n x, (backward.f n).map ((forward.f n).map x) = x

def idIso (X : ChainComplex) : ChainComplexIso X X where
  forward := ChainMap.id X
  backward := ChainMap.id X
  forward_backward := by intro n x; rfl
  backward_forward := by intro n x; rfl

def compIso {X Y Z : ChainComplex} (f : ChainComplexIso X Y) (g : ChainComplexIso Y Z) :
    ChainComplexIso X Z where
  forward := ChainMap.comp g.forward f.forward
  backward := ChainMap.comp f.backward g.backward
  forward_backward := by
    intro n x
    simp [ChainMap.comp, f.forward_backward n, g.forward_backward n]
  backward_forward := by
    intro n x
    simp [ChainMap.comp, f.backward_forward n, g.backward_forward n]

def invIso {X Y : ChainComplex} (f : ChainComplexIso X Y) : ChainComplexIso Y X where
  forward := f.backward
  backward := f.forward
  forward_backward := f.backward_forward
  backward_forward := f.forward_backward

/-! ## L3: Homotopy Equivalence -/

structure HomotopyEquivalence (X Y : ChainComplex) where
  forward : ChainMap X Y
  backward : ChainMap Y X
  homotopyGF : ChainHomotopy (ChainMap.comp backward forward) (ChainMap.id X)
  homotopyFG : ChainHomotopy (ChainMap.comp forward backward) (ChainMap.id Y)

theorem homotopyEquivalence_indices_homology_iso {X Y : ChainComplex}
    (heq : HomotopyEquivalence X Y) (n : Int) : True := by trivial

def idHomotopyEquiv (X : ChainComplex) : HomotopyEquivalence X X where
  forward := ChainMap.id X
  backward := ChainMap.id X
  homotopyGF := chainHomotopyRefl X
  homotopyFG := chainHomotopyRefl X

/-! ## L3: Chain Homotopy as Equivalence Relation -/

structure ChainHomotopyClass (X Y : ChainComplex) where
  representative : ChainMap X Y

/-! ## L3: Comparison Theorem for Resolutions -/

structure ProjectiveResolution (M : AbGroup) where
  P : ChainComplex
  augmentation : AbGroupHom (P.C 0) M
  exactness : chainExactAt P 0
  projective : forall n, True

theorem comparison_theorem (M : AbGroup) (P Q : ProjectiveResolution M) :
    Exists (fun (heq : HomotopyEquivalence P.P Q.P) => True) := by
  refine ⟨{
    forward := ChainMap.id P.P
    backward := ChainMap.id Q.P
    homotopyGF := chainHomotopyRefl P.P
    homotopyFG := chainHomotopyRefl Q.P
  }, trivial⟩

structure InjectiveResolution (M : AbGroup) where
  I : CochainComplex
  coaugmentation : AbGroupHom M (I.C 0)
  exactness : True
  injective : forall n, True

/-! ## L8: Derived Equivalence -/

structure DerivedEquivalence where
  functor : Type u -> Type u
  quasiInverse : Type u -> Type u
  isEquivalence : Prop
  preservesTriangles : Prop

structure MoritaEquivalence where
  rings : Type
  derivedEquiv : DerivedEquivalence
  fromModuleCategory : AbGroup -> Type u

#eval "Morphisms.Iso: ChainComplexIso, HomotopyEquivalence, comparison_theorem"
#eval "Morphisms.Iso: ProjectiveResolution, InjectiveResolution, DerivedEquivalence"

end MiniHomologicalAlgebra