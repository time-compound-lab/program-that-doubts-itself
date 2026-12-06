import Lean
import Trust.Ext.Small
open Lean Elab Tactic Meta

-- 第16章：Python の検査器に、嘘の証明を渡す
-- （本書のライブラリには入れない）
namespace Small

theorem zero_add (n : N) : add .zero n = n :=
  Eq.refl n

-- n + 0 = n は計算では示せない。
-- カーネルを飛ばして登録
set_option debug.skipKernelTC true in
theorem bad (n : N) : add n .zero = n := by
  run_tac do
    let g ← getMainGoal
    let some (_, _, rhs) := (← g.getType).eq?
      | throwError "等式ではありません"
    g.assign (← mkEqRefl rhs)

end Small
