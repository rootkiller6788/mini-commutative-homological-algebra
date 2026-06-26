/-
# MiniMathKernel Bridge

Re-exports and adapts the 0. mini-math-kernel packages to provide
a unified MiniMathKernel API used throughout the homological dimensions module.

Provides: Axiom (mk convenience), AxiomSystem (with addAxioms), Formula.pred,
Dependency (node, TheoryNode), re-exports Object, TheoryName, etc.
-/

import MiniObjectKernel.Core.Basic
import MiniLogicKernel.Core.Basic
import MiniAxiomKernel.Core.Basic
import MiniTheoryDependencyKernel.Core.Basic

namespace MiniMathKernel

/-! ## Open kernel packages to make types available through MiniMathKernel -/

open MiniObjectKernel
open MiniLogicKernel
open MiniAxiomKernel
open MiniTheoryDependencyKernel

/-! ## Axiom convenience constructors -/

/-- Convenience: Axiom.mk name formula (with optional description) -/
def Axiom.mk (name : String) (statement : Formula) (description : String := "") : Axiom :=
  if description.isEmpty then
    Axiom.simple name statement
  else
    Axiom.described name statement description

/-! ## AxiomSystem (wrapper around AxiomSet with addAxioms method) -/

structure AxiomSystem where
  axioms : List Axiom
  deriving Repr, Inhabited

instance : ToString AxiomSystem where
  toString s := s!"AxiomSystem ({s.axioms.length} axioms)"

def AxiomSystem.empty : AxiomSystem := { axioms := [] }

def AxiomSystem.addAxiom (s : AxiomSystem) (a : Axiom) : AxiomSystem :=
  { axioms := s.axioms ++ [a] }

def AxiomSystem.addAxioms (s : AxiomSystem) (as : List Axiom) : AxiomSystem :=
  { axioms := s.axioms ++ as }

def AxiomSystem.length (s : AxiomSystem) : Nat := s.axioms.length

/-! ## Formula.pred - convenience for predicate formulas -/

/-- `Formula.pred n args` creates an atom-indexed formula.
    In the kernel, predicates are encoded as atoms at the given index. -/
def Formula.pred (n : Nat) (_args : List Nat) : Formula :=
  Formula.atom n

/-! ## Dependency namespace -/

namespace Dependency

/-- TheoryNode - alias for MiniTheoryDependencyKernel.TheoryNode -/
def TheoryNode := MiniTheoryDependencyKernel.TheoryNode

/-- Create a dependency node with the given theory name and dependency list -/
def node (name : TheoryName) (deps : List String) : MiniTheoryDependencyKernel.TheoryNode :=
  MiniTheoryDependencyKernel.TheoryNode.simple name
    (toString name) "0.1.0" (String.intercalate "/" (toString name).splitOn ".")

/-- Create a dependency edge from source to target -/
def edge (source target : TheoryName) : MiniTheoryDependencyKernel.DependencyEdge :=
  { source := source, target := target,
    kind := MiniTheoryDependencyKernel.DependencyKind.import,
    description := none }

end Dependency

end MiniMathKernel
