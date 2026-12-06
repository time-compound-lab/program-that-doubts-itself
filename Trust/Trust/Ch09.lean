/-! 第9章 その命題は、言いたいことを言っているか -/

namespace Ch09

-- 9.2 自然数の引き算
#eval (2 - 3 : Nat)
#eval (2 - 3 : Int)

theorem sub_le' (a b : Nat) : a - b ≤ a :=
  Nat.sub_le a b

theorem not_sub_le : ¬ ∀ a b : Int, a - b ≤ a :=
  fun h => absurd (h 0 (-1)) (by decide)

-- 0 での割り算
#eval (1 / 0 : Nat)

theorem div_zero_one : (1 : Nat) / 0 = 0 := rfl

-- 9.3 満たせない仮定
theorem neg_sq (x : Nat) (h : x < 0) :
    x * x > 100 :=
  absurd h (Nat.not_lt_zero x)

end Ch09
