import Lake
open Lake DSL

package «SIDE-omega-b» where
  leanOptions := #[
    ⟨`pp.unicode.fun, true⟩
  ]

@[default_target]
lean_lib SIDEOmegaB where
