-- trureturing-ref: 338f2bbc502a672036225eb6ee3ff513f7b68b87
import Target
import D5.S3.Arith.Additive.HouZhaoFirstOrderRange

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  intro n hn d
  exact D5.S3.Arith.Additive.HouZhaoFirstOrderRange.houZhaoFirstOrderRange n hn d
