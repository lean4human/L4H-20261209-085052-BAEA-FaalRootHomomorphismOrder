-- trureturing-ref: 837f9c718ae0607cf45876459311ba4677717d22
import Target
import D5.S3.Combinatorics.Graph.CliquePolynomial.FaalRootOrder

open Finset SimpleGraph
open scoped BigOperators
open D5.S3.Combinatorics.Graph.CliquePolynomial.FaalNonStable (C_B)

private abbrev G : SimpleGraph (Fin 6) := cycleGraph 6

private def pendantEdges : Finset (Sym2 (Fin 6)) :=
  {s(0, 1), s(1, 2), s(2, 3), s(3, 4), s(0, 4), s(0, 5)}

private def H : SimpleGraph (Fin 6) := fromEdgeSet (pendantEdges : Set (Sym2 (Fin 6)))

private instance : DecidableRel H.Adj := fun u v => by
  change Decidable (s(u, v) ∈ pendantEdges ∧ u ≠ v)
  infer_instance

private def mark : Finset (Fin 6) := {1}

private def cyclePair : FaalMarkedGraph := ⟨6, G, mark⟩

private def pendantPair : FaalMarkedGraph := ⟨6, H, mark⟩

private noncomputable def cliques (J : SimpleGraph (Fin 6)) : Finset (Finset (Fin 6)) := by
  classical
  exact (univ : Finset (Fin 6)).powerset.filter (fun K => J.IsClique (K : Set (Fin 6)))

private def commonCliques : Finset (Finset (Fin 6)) :=
  {∅, {0}, {1}, {2}, {3}, {4}, {5}, {0, 1}, {1, 2}, {2, 3}, {3, 4}, {0, 5}}

private theorem cycleCliques : cliques G = insert {4, 5} commonCliques := by
  ext K
  simp only [cliques, mem_filter, mem_powerset, subset_univ, true_and]
  revert K
  decide +kernel

private theorem pendantCliques : cliques H = insert {0, 4} commonCliques := by
  ext K
  simp only [cliques, mem_filter, mem_powerset, subset_univ, true_and]
  revert K
  decide +kernel

private theorem samePolynomial (x y : ℂ) : C_B G mark x y = C_B H mark x y := by
  change (∑ K ∈ cliques G, x ^ K.card * y ^ (K ∩ mark).card) =
    ∑ K ∈ cliques H, x ^ K.card * y ^ (K ∩ mark).card
  rw [cycleCliques, pendantCliques]
  rw [sum_insert (show ({4, 5} : Finset (Fin 6)) ∉ commonCliques by decide),
    sum_insert (show ({0, 4} : Finset (Fin 6)) ∉ commonCliques by decide)]
  have cycleCard : ({4, 5} : Finset (Fin 6)).card = 2 := by decide
  have pendantCard : ({0, 4} : Finset (Fin 6)).card = 2 := by decide
  have cycleMarked : (({4, 5} : Finset (Fin 6)) ∩ mark).card = 0 := by decide
  have pendantMarked : (({0, 4} : Finset (Fin 6)) ∩ mark).card = 0 := by decide
  rw [cycleCard, pendantCard, cycleMarked, pendantMarked]

private theorem equalEvaluations (x y : ℂ) :
    faalCliqueEval cyclePair x y = faalCliqueEval pendantPair x y :=
  samePolynomial x y

private def oddWalk : H.Walk 0 0 :=
  .cons (v := 1) (by decide) <|
  .cons (v := 2) (by decide) <|
  .cons (v := 3) (by decide) <|
  .cons (v := 4) (by decide) <|
  .cons (v := 0) (by decide) .nil

private theorem distinctClasses :
    Quotient.mk faalRootedHomSetoid cyclePair ≠ Quotient.mk faalRootedHomSetoid pendantPair := by
  intro h
  have hHom : faalRootedHom cyclePair pendantPair ∧ faalRootedHom pendantPair cyclePair :=
    Quotient.exact h
  obtain ⟨f, _⟩ := hHom.2
  let c : H.Coloring Bool := (cycleGraph.bicoloring_of_even 6 (by decide)).comp f
  have hOdd : Odd oddWalk.length := by decide
  have hColors := (c.odd_length_iff_not_congr oddWalk).mp hOdd
  tauto

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  rintro ⟨R, antisymm, containsComparison⟩
  apply distinctClasses
  apply antisymm
  · apply containsComparison
    intro y _ _ r hr hz
    exact ⟨r, hr, (equalEvaluations r y).symm.trans hz, le_rfl⟩
  · apply containsComparison
    intro y _ _ r hr hz
    exact ⟨r, hr, (equalEvaluations r y).trans hz, le_rfl⟩
