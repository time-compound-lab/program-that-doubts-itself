import Lean
open Lean Elab Tactic Meta

-- 第12章 12.5：カーネルを飛ばして、③を rfl で登録
-- （本書のライブラリには入れない）
namespace Exp
def R (y x : Nat) : Prop := y = x + 1

noncomputable def f (x : Nat) (a : Acc R x) : Nat :=
  Acc.rec (motive := fun _ _ => Nat)
    (fun x _ ih => ih (x + 1) rfl) a

set_option debug.skipKernelTC true in
theorem trans3 (a : Acc R 0) :
    f 0 a = f 1 (a.inv rfl) := by
  run_tac do
    let g ← getMainGoal
    let some (_, lhs, _) := (← g.getType).eq?
      | throwError "等式ではありません"
    g.assign (← mkEqRefl lhs)
end Exp
