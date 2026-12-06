import Lean
open Lean Elab Tactic

-- 第7章 7.4：カーネルの検査を飛ばす
-- （本書のライブラリには入れない）
elab "trust_me" : tactic => do
  let g ← getMainGoal
  g.assign (mkConst ``True.intro)

set_option debug.skipKernelTC true in
theorem lie : False := by trust_me

#print axioms lie

-- lie を使った「定理」は、カーネルの検査を通る
theorem one_eq_two : 1 = 2 := lie.elim

#print axioms one_eq_two
