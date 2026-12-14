import Mathlib

def wishpool_target_prop : Prop := (
∀ (V : Type*) (G : SimpleGraph V),
  Cardinal.aleph0 ≤ G.chromaticCardinal →
    ∀ (r : ℕ),
      ∃ (H : G.Subgraph), H.coe.chromaticCardinal = G.chromaticCardinal ∧
        ∀ (v : H.verts) (c : H.coe.Walk v v), c.IsCycle → Odd c.length → c.length > r
)
