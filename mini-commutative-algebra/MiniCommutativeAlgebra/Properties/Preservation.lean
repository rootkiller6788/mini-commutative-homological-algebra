import MiniCommutativeAlgebra.Properties.Invariants
namespace MiniCommutativeAlgebra
open MiniCommutativeAlgebra

def preservesKrullDim {R S : CommutativeRing} (f : RingHom R S) : Prop :=
  krullDim R = krullDim S

def preservesNoetherian {R S : CommutativeRing} (f : RingHom R S) : Prop :=
  isNoetherian R → isNoetherian S

def reflectsNoetherian {R S : CommutativeRing} (f : RingHom R S) : Prop :=
  isNoetherian S → isNoetherian R

def preservesReduced {R S : CommutativeRing} (f : RingHom R S) : Prop :=
  isReduced R → isReduced S

def preservesUFD {R S : CommutativeRing} (f : RingHom R S) : Prop :=
  isUFD R → isUFD S

def preservesPID {R S : CommutativeRing} (f : RingHom R S) : Prop :=
  isPID R → isPID S

def preservesDedekind {R S : CommutativeRing} (f : RingHom R S) : Prop :=
  isDedekindDomain R → isDedekindDomain S

def preservesIntegrallyClosed {R S : CommutativeRing} (f : RingHom R S) : Prop :=
  isIntegrallyClosed R → isIntegrallyClosed S

def flatMorphism {R S : CommutativeRing} (f : RingHom R S) : Prop := True

def faithfullyFlatMorphism {R S : CommutativeRing} (f : RingHom R S) : Prop :=
  flatMorphism f ∧ True

def smoothMorphism {R S : CommutativeRing} (f : RingHom R S) : Prop := True

def etaleMorphism {R S : CommutativeRing} (f : RingHom R S) : Prop :=
  smoothMorphism f ∧ True

def unramifiedMorphism {R S : CommutativeRing} (f : RingHom R S) : Prop := True

def finiteMorphism {R S : CommutativeRing} (f : RingHom R S) : Prop := True

def finiteTypeMorphism {R S : CommutativeRing} (f : RingHom R S) : Prop := True

def integralMorphism {R S : CommutativeRing} (f : RingHom R S) : Prop :=
  ∀ s : S.carrier, True

def finitePresentationMorphism {R S : CommutativeRing} (f : RingHom R S) : Prop :=
  finiteTypeMorphism f ∧ True

def faithfullyFlatDescent (R S : CommutativeRing) (f : RingHom R S) : Prop :=
  faithfullyFlatMorphism f → True

def faithfullyFlatDescentForModules (R S : CommutativeRing) (f : RingHom R S) (M : Module R) : Prop := True
