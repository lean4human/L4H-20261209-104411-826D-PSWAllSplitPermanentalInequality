import Mathlib.LinearAlgebra.Matrix.Permanent
import Mathlib.Tactic

open Finset Matrix

/-- Every square minor with increasing row and column indices is nonnegative. -/
def PSWAllSplitsTarget.TNN {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) : Prop :=
  ∀ k : ℕ, ∀ rows cols : Fin k ↪o Fin n, 0 ≤ (A.submatrix rows cols).det

/-- The permanent of the principal submatrix with index set s. -/
noncomputable def PSWAllSplitsTarget.principalPermanent {n : ℕ}
    (A : Matrix (Fin n) (Fin n) ℝ) (s : Finset (Fin n)) : ℝ :=
  (A.submatrix (fun i : s => (i : Fin n)) (fun i : s => (i : Fin n))).permanent

/-- The paper numbers the indices from one. -/
def PSWAllSplitsTarget.evenIndices (n : ℕ) : Finset (Fin n) :=
  univ.filter (fun i => (i.val + 1) % 2 = 0)

def PSWAllSplitsTarget.prefixIndices (n h : ℕ) : Finset (Fin n) :=
  univ.filter (fun i => i.val < h)

/-- Pan–Skandera–Wang's inequality for every initial split. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 2 ≤ n → ∀ A : Matrix (Fin n) (Fin n) ℝ,
    PSWAllSplitsTarget.TNN A → ∀ h : ℕ, 1 ≤ h → h ≤ n - 1 →
      PSWAllSplitsTarget.principalPermanent A (PSWAllSplitsTarget.evenIndices n) *
          PSWAllSplitsTarget.principalPermanent A (univ \ PSWAllSplitsTarget.evenIndices n) ≤
      PSWAllSplitsTarget.principalPermanent A (PSWAllSplitsTarget.prefixIndices n h) *
          PSWAllSplitsTarget.principalPermanent A (univ \ PSWAllSplitsTarget.prefixIndices n h)
