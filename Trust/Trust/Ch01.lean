/-! 第1章 コラッツ予想が反証された夏 -/

namespace Ch01

-- 偶数なら半分に、奇数なら3倍して1を足す
def collatz (n : Nat) : Nat :=
  if n % 2 == 0 then n / 2 else 3 * n + 1

-- 1 に着くまでの回数（fuel は打ち切りの上限）
def steps : Nat → Nat → Nat
  | 0, _ => 0
  | fuel + 1, n =>
    if n ≤ 1 then 0 else steps fuel (collatz n) + 1

#eval steps 1000 27

-- collatz を k 回くり返す
def iter : Nat → Nat → Nat
  | 0, n => n
  | k + 1, n => iter k (collatz n)

-- 正しく書いた予想
def Conjecture : Prop :=
  ∀ n, 0 < n → ∃ k, iter k n = 1

-- 「0 < n」を書き忘れた予想
def Careless : Prop :=
  ∀ n, ∃ k, iter k n = 1

theorem stay_zero (k : Nat) :
    iter k 0 = 0 := by
  induction k with
  | zero => rfl
  | succ k ih => exact ih

theorem not_careless : ¬ Careless := by
  intro h
  obtain ⟨k, hk⟩ := h 0
  rw [stay_zero k] at hk
  exact absurd hk (by decide)

#print axioms not_careless

end Ch01
