import Lake
open Lake DSL
package «mini-derived-functor» where
@[default_target]
lean_lib «MiniDerivedFunctor» where
  roots := #[`MiniDerivedFunctor]
require «mini-commutative-algebra» from "../mini-commutative-algebra"
