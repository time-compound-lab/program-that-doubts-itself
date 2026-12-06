-- 第12章 12.4：③を、エラボレータを通さずにカーネルへ
import Lean
open Lean Elab Command Meta

def R (y x : Nat) : Prop := y = x + 1

noncomputable def f (x : Nat) (a : Acc R x) : Nat :=
  Acc.rec (motive := fun _ _ => Nat)
    (fun x _ ih => ih (x + 1) rfl) a

-- ③を Eq.refl で組み、カーネルに直接渡す
elab "#kernel_rfl" : command => liftTermElabM do
  let ty ← Term.elabTerm
    (← `(∀ a : Acc R 0, f 0 a = f 1 (a.inv rfl)))
    none
  let ty ← instantiateMVars ty
  let val ← forallTelescope ty fun xs body => do
    let some (_, lhs, _) := body.eq?
      | throwError "等式ではありません"
    mkLambdaFVars xs (← mkEqRefl lhs)
  addDecl <| .thmDecl
    { name := `step3k, levelParams := [],
      type := ty, value := val }

#kernel_rfl
