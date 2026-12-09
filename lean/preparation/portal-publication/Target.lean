import Mathlib.Analysis.Complex.Basic
import Mathlib.Combinatorics.SimpleGraph.Clique
import Mathlib.Data.Finset.Powerset

open scoped BigOperators

structure FaalMarkedGraph where
  order : ℕ
  graph : SimpleGraph (Fin order)
  mark : Finset (Fin order)

/-- Evaluation of the bivariate clique polynomial, including the empty clique. -/
noncomputable def faalCliqueEval (A : FaalMarkedGraph) (x y : ℂ) : ℂ := by
  classical
  exact ∑ K ∈ (Finset.univ : Finset (Fin A.order)).powerset.filter
    (fun K : Finset (Fin A.order) => A.graph.IsClique (K : Set (Fin A.order))),
    x ^ K.card * y ^ (K ∩ A.mark).card

def faalRootedHom (A B : FaalMarkedGraph) : Prop :=
  ∃ f : A.graph →g B.graph, ∀ v ∈ A.mark, f v ∈ B.mark

def faalRootedHomSetoid : Setoid FaalMarkedGraph where
  r A B := faalRootedHom A B ∧ faalRootedHom B A
  iseqv := by
    constructor
    · intro A
      exact ⟨⟨SimpleGraph.Hom.id, fun _ hv => hv⟩, ⟨SimpleGraph.Hom.id, fun _ hv => hv⟩⟩
    · rintro A B ⟨h, k⟩
      exact ⟨k, h⟩
    · rintro A B C ⟨⟨f, hf⟩, ⟨g, hg⟩⟩ ⟨⟨h, hh⟩, ⟨k, hk⟩⟩
      exact ⟨⟨h.comp f, fun v hv => hh (f v) (hf v hv)⟩,
        ⟨g.comp k, fun v hv => hg (k v) (hk v hv)⟩⟩

/-- Compare the greatest negative real roots on the closed unit interval.
An empty set of negative zeros represents bottom. -/
def faalRootCompare (A B : FaalMarkedGraph) : Prop :=
  ∀ y : ℝ, 0 ≤ y → y ≤ 1 →
    ∀ r : ℝ, r < 0 → faalCliqueEval A (r : ℂ) (y : ℂ) = 0 →
      ∃ s : ℝ, s < 0 ∧ faalCliqueEval B (s : ℂ) (y : ℂ) = 0 ∧ r ≤ s

def wishpool_target_prop : Prop :=
  ∃ R : Quotient faalRootedHomSetoid → Quotient faalRootedHomSetoid → Prop,
    (∀ a b, R a b → R b a → a = b) ∧
    (∀ A B : FaalMarkedGraph, faalRootCompare A B →
      R (Quotient.mk faalRootedHomSetoid A) (Quotient.mk faalRootedHomSetoid B))
