-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Factorization.Cyclotomic.FioreNasrStoneMidpointRefutation

open D5.S3.Factorization.Cyclotomic.FioreNasrStoneMidpointRefutation in
theorem wishpool_disproof : ¬ wishpool_target_prop := by
  simpa only [wishpool_target_prop, claim, midpointA, midpointB] using result
