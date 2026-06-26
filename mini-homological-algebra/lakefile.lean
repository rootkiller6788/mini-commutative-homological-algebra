import Lake
open Lake DSL
package «mini-homological-algebra» where
  -- leanOptions := #[]
@[default_target]
lean_lib «MiniHomologicalAlgebra» where
  roots := #[`MiniHomologicalAlgebra]
-- Self-contained module: no external dependencies
