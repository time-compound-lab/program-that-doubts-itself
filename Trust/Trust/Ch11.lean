/-! 第11章 前作の約束 -/

namespace Ch11

-- 11.2 止まらない定義は断られる（errors/Err11a.lean）
-- def bad (n : Nat) : Nat := bad n + 1

-- 11.3 止まることを証明して定義する
def log2 (n : Nat) : Nat :=
  if n < 2 then 0 else log2 (n / 2) + 1

#eval log2 1000
#print log2

-- 組 (m, n) の辞書式の順序で減る再帰
def ack : Nat → Nat → Nat
  | 0, n => n + 1
  | m + 1, 0 => ack m 1
  | m + 1, n + 1 => ack m (ack (m + 1) n)
termination_by m n => (m, n)

#eval ack 2 3

#print WellFounded

-- decide は止まる（errors/Err11b.lean）
-- example : log2 8 = 3 := by decide

example : log2 8 = 3 := by decide +kernel

unseal log2 in
example : log2 8 = 3 := rfl

end Ch11
