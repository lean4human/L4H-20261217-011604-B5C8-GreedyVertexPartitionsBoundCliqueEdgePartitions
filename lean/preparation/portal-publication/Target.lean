import Mathlib

private def IsEdgeCliquePartition {V : Type} (G : SimpleGraph V)
    (parts : Finset (Finset V)) : Prop :=
  (∀ C ∈ parts, 2 ≤ C.card ∧ G.IsClique (C : Set V)) ∧
    ∀ u v : V, G.Adj u v →
      ∃! C : Finset V, C ∈ parts ∧ u ∈ C ∧ v ∈ C

private def IsEdgeTrianglePartition {V : Type} (G : SimpleGraph V)
    (parts : Finset (Finset V)) : Prop :=
  IsEdgeCliquePartition G parts ∧ ∀ C ∈ parts, C.card ≤ 3

private def IsGreedyVertexCliquePartition {n : ℕ} (G : SimpleGraph (Fin n))
    (parts : Finset (Finset (Fin n))) : Prop :=
  (∀ v : Fin n, ∃! C : Finset (Fin n), C ∈ parts ∧ v ∈ C) ∧
    (∀ C ∈ parts, C.Nonempty ∧ G.IsClique (C : Set (Fin n))) ∧
      ∀ ℓ : ℕ, ∀ S : Finset (Fin n), G.IsNClique (ℓ + 1) S →
        ∃ v ∈ S, ∀ C ∈ parts, v ∈ C → ℓ < C.card

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, ∀ G : SimpleGraph (Fin n), G.CliqueFree 4 →
    ∀ Q : Finset (Finset (Fin n)), IsGreedyVertexCliquePartition G Q →
      let k := G.edgeSet.ncard
      let r := Q.card
      ∃ P : Finset (Finset (Fin n)), IsEdgeTrianglePartition G P ∧
        P.card + 2 * (k - r * (n - r)) ≤ k
