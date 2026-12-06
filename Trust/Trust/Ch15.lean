/-! 第15章 宇宙と到達不能基数 -/

namespace Ch15

-- 15.1 Type は関数の型を作っても外に出ない
#check ((Nat → Nat) → Nat)
#check ((n : Nat) → Fin n → Bool)

-- Type を受け取るものは一つ上へ
#check (Type → Nat)
#check ((α : Type) → List α)

end Ch15
