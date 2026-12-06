-- 第7章 7.2：嘘の項はカーネルが弾く
import Lean
open Lean Elab Tactic

elab "trust_me" : tactic => do
  let g ← getMainGoal
  g.assign (mkConst ``True.intro)

theorem one_eq_two : 1 = 2 := by trust_me

#print axioms one_eq_two
