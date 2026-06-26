import Lake
open Lake DSL
package «mini-homological-dimensions» where
@[default_target]
lean_lib «MiniHomologicalDimensions» where
  roots := #[`MiniHomologicalDimensions]
require «mini-projective-injective» from "../mini-projective-injective"
require «mini-homological-algebra» from "../mini-homological-algebra"
