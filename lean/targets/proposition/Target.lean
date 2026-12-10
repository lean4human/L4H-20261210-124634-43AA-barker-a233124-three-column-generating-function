import Mathlib

/-- The cell at (r, k) precedes (i, j) in row-major order if its row is earlier
or if it is in the same row and its column is earlier. -/
def hardinA233124Prior {n : ℕ} (A : Fin n × Fin 3 → Fin 6)
    (i : Fin n) (j : Fin 3) (d : Fin 6) : Prop :=
  ∃ (r : Fin n) (k : Fin 3), (r < i ∨ r = i ∧ k < j) ∧ A (r, k) = d

/-- Each occurrence of 2, 3 or 4 needs an earlier 1. Each 3 also needs an earlier 2. -/
def hardinA233124Normalized {n : ℕ} (A : Fin n × Fin 3 → Fin 6) : Prop :=
  ∀ (i : Fin n) (j : Fin 3),
    ((A (i, j) = 2 ∨ A (i, j) = 3 ∨ A (i, j) = 4) →
      hardinA233124Prior A i j 1) ∧
    (A (i, j) = 3 → hardinA233124Prior A i j 2)

/-- Adjacent entries differ and cannot be complementary colours. -/
def hardinA233124Bond (c d : Fin 6) : Prop :=
  c ≠ d ∧ c.val + d.val ≠ 5

/-- The top-left cell is zero, and all horizontal and vertical bonds are legal. -/
def hardinA233124Legal {n : ℕ} (A : Fin n × Fin 3 → Fin 6) : Prop :=
  (∃ i : Fin n, i.val = 0 ∧ A (i, 0) = 0) ∧
  (∀ (i : Fin n) (j : Fin 2), hardinA233124Bond (A (i, j.castSucc)) (A (i, j.succ))) ∧
  (∀ (i : Fin n) (h : i.val + 1 < n) (j : Fin 3),
    hardinA233124Bond (A (i, j)) (A (⟨i.val + 1, h⟩, j))) ∧
  hardinA233124Normalized A

/-- The literal array count. Height zero contributes zero because row zero is absent. -/
noncomputable def hardinA233124Count (n : ℕ) : ℕ := by
  classical
  exact (Finset.univ.filter (fun A : Fin n × Fin 3 → Fin 6 => hardinA233124Legal A)).card

open PowerSeries

/-- Barker's generating-function conjecture for OEIS A233124, after clearing the denominator. -/
def wishpool_target_prop : Prop :=
  (1 - 8 * X) * (1 - 40 * X + 128 * X ^ 2) *
    (PowerSeries.mk fun n => (hardinA233124Count n : ℤ)) =
    X * (3 - 64 * X + 192 * X ^ 2)
