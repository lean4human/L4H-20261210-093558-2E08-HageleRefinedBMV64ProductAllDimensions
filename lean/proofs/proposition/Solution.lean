-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Quantum.Analysis.RefinedBMV67

theorem wishpool_solution : wishpool_target_prop := by
  intro d A B hA hB
  have words_perm :
      (RefinedBMV.balancedWords 6 4).Perm (HageleProduct64.words 6 4) := by
    simp only [RefinedBMV.balancedWords, HageleProduct64.words, List.map_cons,
      List.map_nil, List.cons_append, List.nil_append]
    decide +kernel
  have eval_eq (w : List Bool) :
      RefinedBMV.evalWord A B w = HageleProduct64.evalWord A B w := by
    induction w with
    | nil => rfl
    | cons b w ih =>
      cases b <;> simp [RefinedBMV.evalWord, HageleProduct64.evalWord, ih]
  have sum_eq := (words_perm.map (fun w =>
    (Matrix.trace (RefinedBMV.evalWord A B w)).re)).sum_eq
  simpa only [eval_eq] using (RefinedBMV.product_bound64 A B hA hB).trans_eq sum_eq
