-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S1.Recurrence.Parity.QCatalanSquareSumParity

open D5.S1.Recurrence.Parity.QCatalanSquareSumParity

private theorem oeisA376527Row_eq_qCatalanRow (n : ℕ) :
    oeisA376527Row n = qCatalanRow n := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
      cases n with
      | zero => simp only [oeisA376527Row, qCatalanRow]
      | succ n =>
          rw [oeisA376527Row, qCatalanRow_succ]
          apply Finset.sum_congr rfl
          intro i _hi
          rw [ih (i : ℕ) i.isLt, ih (n - (i : ℕ)) (by omega)]

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  intro n
  simpa only [oeisA376527SquareSum, squareSum, oeisA376527Coeff, qCatalanCoeff,
    oeisA376527Row_eq_qCatalanRow] using hanna_conjecture n
