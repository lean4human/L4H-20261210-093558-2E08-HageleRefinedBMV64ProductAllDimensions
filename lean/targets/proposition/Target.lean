import Mathlib

open scoped ComplexOrder MatrixOrder Matrix.Norms.L2Operator

/-- Enumerate all ordered words with the given letter counts.
The first letter is true and the second is false.
Adapted from TrureTuring's RefinedBMVWords (Apache-2.0). -/
def HageleProduct64.words : ℕ → ℕ → List (List Bool)
  | 0, 0 => [[]]
  | 0, b + 1 => (words 0 b).map (false :: ·)
  | a + 1, 0 => (words a 0).map (true :: ·)
  | a + 1, b + 1 => (words a (b + 1)).map (true :: ·) ++
      (words (a + 1) b).map (false :: ·)

/-- Evaluate a word by multiplying its matrices in the listed order. -/
noncomputable def HageleProduct64.evalWord {d : ℕ}
    (A B : Matrix (Fin d) (Fin d) ℂ) : List Bool → Matrix (Fin d) (Fin d) ℂ
  | [] => 1
  | true :: w => A * evalWord A B w
  | false :: w => B * evalWord A B w

/-- The product trace bound with six copies of A and four copies of B.
Multiply the mean inequality by 210 and compare real parts. -/
def wishpool_target_prop : Prop :=
  ∀ (d : ℕ) (A B : Matrix (Fin d) (Fin d) ℂ), A.PosSemidef → B.PosSemidef →
    (210 : ℝ) * (Matrix.trace (((A ^ (6 / 4 : ℝ)) * B) ^ (4 : ℕ))).re ≤
      ((HageleProduct64.words 6 4).map fun w =>
        (Matrix.trace (HageleProduct64.evalWord A B w)).re).sum
