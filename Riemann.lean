import Mathlib.NumberTheory.LSeries.RiemannZeta

#check RiemannHypothesis

namespace Riemann

/-- Specialize the trivial-zero theorem to its first zero. -/
theorem zetaAtNegTwo : riemannZeta (-2) = 0 := by
  simpa using riemannZeta_neg_two_mul_nat_add_one 0

#print axioms zetaAtNegTwo

end Riemann
