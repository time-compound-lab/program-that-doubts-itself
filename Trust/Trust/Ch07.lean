import Lean
open Lean Elab Tactic

/-! 第7章 嘘のタクティクを書く -/

namespace Ch07

-- 7.1 sorry を隠すタクティクは errors/Err07c.lean
-- （本書のライブラリに sorry を残さない）

-- 7.2 型の合わない項を押し込むタクティク
elab "trust_me" : tactic => do
  let g ← getMainGoal
  g.assign (mkConst ``True.intro)

-- 本文にエラーを載せる（errors/Err07a.lean）
-- theorem one_eq_two : 1 = 2 := by trust_me

-- exact は渡された項を検査する（errors/Err07b.lean）
-- theorem one_eq_two' : 1 = 2 := by exact True.intro

-- 正しい場面では、trust_me も通る
theorem true_ok : True := by trust_me

#print true_ok

end Ch07
