import Mathlib

def wishpool_target_prop : Prop := (
∀ (V : Type*) (G : SimpleGraph V),
  let colorCardinal (W : Type _) (K : SimpleGraph W) :=
    sInf {κ : Cardinal | κ ≤ Cardinal.mk W ∧
      ∃ (C : Type _) (_ : Cardinal.mk C = κ), Nonempty (K.Coloring C)}
  Cardinal.aleph0 ≤ colorCardinal V G →
    ∀ (r : ℕ),
      ∃ (H : G.Subgraph), colorCardinal H.verts H.coe = colorCardinal V G ∧
        ∀ (v : H.verts) (c : H.coe.Walk v v), c.IsCycle → Odd c.length → c.length > r
)
