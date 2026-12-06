/-! 第4章 Prop・Type・宇宙 -/

namespace Ch04

-- 4.1 型の型
#check Nat
#check Type
#check Type 1

-- Type : Type は通らない（本文にエラーを載せる）
-- #check (Type : Type)

-- 4.2 宇宙の大きさの検査
-- inductive Big : Type where
--   | mk : Type → Big

inductive Big : Type 1 where
  | mk : Type → Big

-- 4.3 命題の宇宙
#check Prop
#check (2 + 2 = 4 : Prop)
#print True
#print False
#check @False.rec

theorem anything (p : Prop) (h : False) : p :=
  False.rec (motive := fun _ => p) h

-- Sort
#check Sort 0
#check Sort 1

universe u

def myId {α : Sort u} (a : α) : α := a
#check myId 3
#check myId trivial

-- 4.4 証明の無関係性
example (p : Prop) (h1 h2 : p) : h1 = h2 := rfl

-- Bool の二つの値は等しくない（本文にエラーを載せる）
-- example (a b : Bool) : a = b := rfl

example : (Or.inl trivial : True ∨ True)
    = Or.inr trivial := rfl

-- 4.5 非可述な Prop
#check ∀ p : Prop, p → p
#check (α : Type) → α → α

theorem idProp : ∀ p : Prop, p → p :=
  fun _ h => h

#check idProp (∀ p : Prop, p → p) idProp

-- 4.6 証明から値を取り出せない
#check @Or.rec
#check @And.rec

-- Or の証明から Bool を取り出す（本文にエラーを載せる）
-- def pick (h : True ∨ True) : Bool :=
--   Or.rec (motive := fun _ => Bool)
--     (fun _ => true) (fun _ => false) h

example (h : True ∧ True) : Bool :=
  And.rec (motive := fun _ => Bool)
    (fun _ _ => true) h

-- 4.7 例外：中身が一通りしかない命題
#check @Acc.rec

end Ch04
