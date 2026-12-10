-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Combinatorics.TraceAvoidingArrays.HardinA233124SquareStrip

open D5.S3.Combinatorics.TraceAvoidingArrays.HardinA233124SquareStrip (Legal a bonds result)
open D5.S3.Combinatorics.TraceAvoidingArrays.HardinA233251TriangleStrip
  (rowLegal widthLegal widthNormal)

private theorem hardinA233124_normalized_iff {n : ℕ} (A : Fin n × Fin 3 → Fin 6) :
    widthNormal (false, false) (fun i j => A (i, j)) ↔ hardinA233124Normalized A := by
  change (∀ (i : Fin n) (j : Fin 3),
    ((A (i, j) = 2 ∨ A (i, j) = 3 ∨ A (i, j) = 4) →
      false = true ∨ hardinA233124Prior A i j 1) ∧
    (A (i, j) = 3 → false = true ∨ hardinA233124Prior A i j 2)) ↔
      hardinA233124Normalized A
  simp [hardinA233124Normalized]

private theorem hardinA233124_legal_iff {n : ℕ} (A : Fin n × Fin 3 → Fin 6) :
    hardinA233124Legal A ↔ Legal A := by
  simp only [hardinA233124Legal, hardinA233124Bond, Legal, widthLegal, rowLegal, bonds,
    hardinA233124_normalized_iff]

private theorem hardinA233124_count_eq (n : ℕ) : hardinA233124Count n = a n := by
  unfold hardinA233124Count a
  apply congrArg Finset.card
  apply Finset.ext
  intro A
  simp only [Finset.mem_filter, Finset.mem_univ, true_and, hardinA233124_legal_iff]

theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop, hardinA233124_count_eq] using result
