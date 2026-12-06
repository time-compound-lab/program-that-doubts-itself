-- 第3章 3.6：消えるパラメータに、型の合わない式を置く
import Lean
open Lean Elab Command

structure C where
  b : Bool

inductive W : Type where
  | mk (p : Bool)

inductive L (α : Type) (b : Bool) : Type where
  | mk

def send : CommandElabM Unit := do
  let w := mkBVar 0
  -- w.1.1：W の中身（Bool）を、C だと思ってほどく
  let bad := mkProj ``C 0 (mkProj ``C 0 w)
  -- E の型：W → Type
  let ty := mkForall `w .default (mkConst ``W)
    (mkSort 1)
  -- E.mk の型：(w : W) → L (E w) w.1.1 → E w
  let arg := mkApp2 (mkConst ``L)
    (mkApp (mkConst `E) w) bad
  let ctor := mkForall `w .default (mkConst ``W)
    (mkForall `l .default arg
      (mkApp (mkConst `E) (mkBVar 1)))
  logInfo ctor
  -- エラボレータを通さず、カーネルに直接渡す
  liftCoreM <| addDecl <| .inductDecl [] 1
    [{ name := `E, type := ty,
       ctors := [{ name := `E.mk, type := ctor }] }]
    false
  logInfo "E accepted"

elab "send_E" : command => send

send_E
