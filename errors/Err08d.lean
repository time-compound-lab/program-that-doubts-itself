-- 第8章 8.6：選択公理を使う定義は実行できない
def pick (h : ∃ n : Nat, n > 3) : Nat :=
  Classical.choose h
