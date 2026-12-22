module

public import Mathlib.Analysis.Asymptotics.Defs
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import Mathlib.Data.Finset.Prod
public import Mathlib.Data.Set.Card
public import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
public import Mathlib.MeasureTheory.Measure.Hausdorff
public import Mathlib.Order.Filter.AtTopBot.Basic
public import verification.SemanticBridge

/-!
# Proved Solution for JSP-000824 (Erdős Problem #991)

Delegates directly to the verified pure-Mathlib semantic bridge in `verification/SemanticBridge.lean`.
-/

@[expose] public section

open Filter Asymptotics MeasureTheory MeasureTheory.Measure Metric Set
open scoped ENNReal RealInnerProductSpace Topology

namespace JSP000824Palomar

theorem ambient_erdos_991_finset_hausdorff
    (A : ℕ → Finset (EuclideanSpace ℝ (Fin 3)))
    (hA_sph : ∀ n : ℕ, (↑(A n) : Set (EuclideanSpace ℝ (Fin 3))) ⊆ Metric.sphere 0 1)
    (hA_card : ∀ n : ℕ, (A n).card = n)
    (hA_max : ∀ (n : ℕ) (B : Finset (EuclideanSpace ℝ (Fin 3))),
      (↑B : Set (EuclideanSpace ℝ (Fin 3))) ⊆ Metric.sphere 0 1 → B.card = n →
      ∏ q ∈ B.offDiag, dist q.1 q.2 ≤ ∏ q ∈ (A n).offDiag, dist q.1 q.2) :
    ((fun n : ℕ ↦
      ⨆ (u : Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) (t : ℝ),
        |(((A n : Set (EuclideanSpace ℝ (Fin 3))) ∩
            {x ∈ Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1 |
              t ≤ inner ℝ x (u : EuclideanSpace ℝ (Fin 3))}).ncard : ℝ) -
          (μH[2] {x ∈ Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1 |
              t ≤ inner ℝ x (u : EuclideanSpace ℝ (Fin 3))} /
            μH[2] (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)).toReal * (n : ℝ)|)
      =o[Filter.atTop] (fun n : ℕ ↦ (n : ℝ))) ∧
    ((fun n : ℕ ↦
      ⨆ (u : Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) (t : ℝ),
        |(((A n : Set (EuclideanSpace ℝ (Fin 3))) ∩
            {x ∈ Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1 |
              t < inner ℝ x (u : EuclideanSpace ℝ (Fin 3))}).ncard : ℝ) -
          (μH[2] {x ∈ Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1 |
              t < inner ℝ x (u : EuclideanSpace ℝ (Fin 3))} /
            μH[2] (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)).toReal * (n : ℝ)|)
      =o[Filter.atTop] (fun n : ℕ ↦ (n : ℝ))) :=
  JSP000824Audit.ambient_erdos_991_finset_hausdorff A hA_sph hA_card hA_max

theorem ambient_erdos_991_brauchart_hausdorff
    (A : ℕ → Finset (EuclideanSpace ℝ (Fin 3)))
    (hA_sph : ∀ n : ℕ, (↑(A n) : Set (EuclideanSpace ℝ (Fin 3))) ⊆ Metric.sphere 0 1)
    (hA_card : ∀ n : ℕ, (A n).card = n)
    (hA_max : ∀ (n : ℕ) (B : Finset (EuclideanSpace ℝ (Fin 3))),
      (↑B : Set (EuclideanSpace ℝ (Fin 3))) ⊆ Metric.sphere 0 1 → B.card = n →
      ∏ q ∈ B.offDiag, dist q.1 q.2 ≤ ∏ q ∈ (A n).offDiag, dist q.1 q.2) :
    ((fun n : ℕ ↦
      ⨆ (u : Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) (t : ℝ),
        |(((A n : Set (EuclideanSpace ℝ (Fin 3))) ∩
            {x ∈ Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1 |
              t ≤ inner ℝ x (u : EuclideanSpace ℝ (Fin 3))}).ncard : ℝ) -
          (μH[2] {x ∈ Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1 |
              t ≤ inner ℝ x (u : EuclideanSpace ℝ (Fin 3))} /
            μH[2] (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)).toReal * (n : ℝ)|)
      =O[Filter.atTop] (fun n : ℕ ↦ (n : ℝ) ^ ((3 : ℝ) / 4))) ∧
    ((fun n : ℕ ↦
      ⨆ (u : Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) (t : ℝ),
        |(((A n : Set (EuclideanSpace ℝ (Fin 3))) ∩
            {x ∈ Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1 |
              t < inner ℝ x (u : EuclideanSpace ℝ (Fin 3))}).ncard : ℝ) -
          (μH[2] {x ∈ Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1 |
              t < inner ℝ x (u : EuclideanSpace ℝ (Fin 3))} /
            μH[2] (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)).toReal * (n : ℝ)|)
      =O[Filter.atTop] (fun n : ℕ ↦ (n : ℝ) ^ ((3 : ℝ) / 4))) :=
  JSP000824Audit.ambient_erdos_991_brauchart_hausdorff A hA_sph hA_card hA_max

theorem ambient_erdos_991_epsilon_N_caps_and_balls
    (A : ℕ → Finset (EuclideanSpace ℝ (Fin 3)))
    (hA_sph : ∀ n : ℕ, (↑(A n) : Set (EuclideanSpace ℝ (Fin 3))) ⊆ Metric.sphere 0 1)
    (hA_card : ∀ n : ℕ, (A n).card = n)
    (hA_max : ∀ (n : ℕ) (B : Finset (EuclideanSpace ℝ (Fin 3))),
      (↑B : Set (EuclideanSpace ℝ (Fin 3))) ⊆ Metric.sphere 0 1 → B.card = n →
      ∏ q ∈ B.offDiag, dist q.1 q.2 ≤ ∏ q ∈ (A n).offDiag, dist q.1 q.2) :
    ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n : ℕ, N ≤ n →
      (∀ (a : EuclideanSpace ℝ (Fin 3)) (t : ℝ),
        |(((A n : Set (EuclideanSpace ℝ (Fin 3))) ∩
            {x ∈ Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1 | t ≤ inner ℝ x a}).ncard : ℝ) -
          (μH[2] {x ∈ Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1 | t ≤ inner ℝ x a} /
            μH[2] (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)).toReal * (n : ℝ)| <
          ε * (n : ℝ)) ∧
      (∀ (a : EuclideanSpace ℝ (Fin 3)) (t : ℝ),
        |(((A n : Set (EuclideanSpace ℝ (Fin 3))) ∩
            {x ∈ Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1 | t < inner ℝ x a}).ncard : ℝ) -
          (μH[2] {x ∈ Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1 | t < inner ℝ x a} /
            μH[2] (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)).toReal * (n : ℝ)| <
          ε * (n : ℝ)) ∧
      (∀ (c : EuclideanSpace ℝ (Fin 3)) (r : ℝ),
        |(((A n : Set (EuclideanSpace ℝ (Fin 3))) ∩
            (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1 ∩ Metric.closedBall c r)).ncard : ℝ) -
          (μH[2] (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1 ∩ Metric.closedBall c r) /
            μH[2] (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)).toReal * (n : ℝ)| <
          ε * (n : ℝ)) ∧
      (∀ (c : EuclideanSpace ℝ (Fin 3)) (r : ℝ),
        |(((A n : Set (EuclideanSpace ℝ (Fin 3))) ∩
            (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1 ∩ Metric.ball c r)).ncard : ℝ) -
          (μH[2] (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1 ∩ Metric.ball c r) /
            μH[2] (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)).toReal * (n : ℝ)| <
          ε * (n : ℝ)) :=
  JSP000824Audit.ambient_erdos_991_epsilon_N_caps_and_balls A hA_sph hA_card hA_max

theorem ambient_erdos_991_tuple_upperTriangular
    (w : (n : ℕ) → Fin n → EuclideanSpace ℝ (Fin 3))
    (hw_sph : ∀ (n : ℕ) (i : Fin n), w n i ∈ Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)
    (hw_max : ∀ (n : ℕ) (v : Fin n → EuclideanSpace ℝ (Fin 3)),
      (∀ i : Fin n, v i ∈ Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) →
      (∏ i : Fin n, ∏ j ∈ Finset.univ.filter (i < ·), dist (v i) (v j)) ≤
        ∏ i : Fin n, ∏ j ∈ Finset.univ.filter (i < ·), dist (w n i) (w n j)) :
    (fun n : ℕ ↦
      ⨆ (u : Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) (t : ℝ),
        |((((Finset.univ.image (w n) : Finset (EuclideanSpace ℝ (Fin 3))) :
              Set (EuclideanSpace ℝ (Fin 3))) ∩
            {x ∈ Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1 |
              t ≤ inner ℝ x (u : EuclideanSpace ℝ (Fin 3))}).ncard : ℝ) -
          (μH[2] {x ∈ Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1 |
              t ≤ inner ℝ x (u : EuclideanSpace ℝ (Fin 3))} /
            μH[2] (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)).toReal * (n : ℝ)|)
      =o[Filter.atTop] (fun n : ℕ ↦ (n : ℝ)) :=
  JSP000824Audit.ambient_erdos_991_tuple_upperTriangular w hw_sph hw_max

theorem ambient_exists_max_finset (n : ℕ) :
    ∃ A : Finset (EuclideanSpace ℝ (Fin 3)),
      (↑A : Set (EuclideanSpace ℝ (Fin 3))) ⊆ Metric.sphere 0 1 ∧
      A.card = n ∧
      ∀ B : Finset (EuclideanSpace ℝ (Fin 3)),
        (↑B : Set (EuclideanSpace ℝ (Fin 3))) ⊆ Metric.sphere 0 1 → B.card = n →
        ∏ q ∈ B.offDiag, dist q.1 q.2 ≤ ∏ q ∈ A.offDiag, dist q.1 q.2 :=
  JSP000824Audit.ambient_exists_max_finset n

theorem ambient_exists_max_tuple (n : ℕ) :
    ∃ w : Fin n → EuclideanSpace ℝ (Fin 3),
      (∀ i : Fin n, w i ∈ Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) ∧
      ∀ v : Fin n → EuclideanSpace ℝ (Fin 3),
        (∀ i : Fin n, v i ∈ Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) →
        (∏ i : Fin n, ∏ j ∈ Finset.univ.filter (i < ·), dist (v i) (v j)) ≤
          ∏ i : Fin n, ∏ j ∈ Finset.univ.filter (i < ·), dist (w i) (w j) :=
  JSP000824Audit.ambient_exists_max_tuple n

end JSP000824Palomar
