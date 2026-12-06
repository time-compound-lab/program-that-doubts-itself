-- 出題ファイル：人間が読むのは、このファイルだけ
def collatz (n : Nat) : Nat :=
  if n % 2 == 0 then n / 2 else 3 * n + 1

def iter : Nat → Nat → Nat
  | 0, n => n
  | k + 1, n => iter k (collatz n)

-- 1 から 10 までは、20 回以内に 1 に着く
theorem small : ∀ n, n < 11 → 0 < n →
    ∃ k, k < 21 ∧ iter k n = 1 := by
  sorry
