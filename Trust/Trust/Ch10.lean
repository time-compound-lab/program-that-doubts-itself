import Lean
open Lean

-- 第10章 カーネルは何を検査するか
-- 10.1 カーネルが受け取る項の形
#print Expr

namespace Ch10

def twice (f : Nat → Nat) (x : Nat) : Nat := f (f x)

#eval show MetaM Unit from do
  let some (.defnInfo d) := (← getEnv).find? ``twice
    | throwError "見つかりません"
  IO.println (repr d.value)

-- 10.2 宣言の種類
#print Declaration

end Ch10
