import Lake
open Lake DSL
package «mini-derived-functor» where
@[default_target]
lean_lib «MiniDerivedFunctor» where
  roots := #[`MiniDerivedFunctor]
require «mini-homological-algebra» from "../mini-homological-algebra"
require «mini-projective-injective» from "../mini-projective-injective"
