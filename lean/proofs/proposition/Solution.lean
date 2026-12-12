-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S1.Recurrence.Parity.QCatalanSquareSumParity

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  intro n
  exact D5.S1.Recurrence.Parity.QCatalanSquareSumParity.hanna_conjecture n
