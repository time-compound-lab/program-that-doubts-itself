/-! 第3章 帰納型と再帰子 -/

namespace Ch03

-- 3.1 カーネルに渡すのは「作り方の一覧」
inductive N where
  | zero : N
  | succ : N → N

#print N

inductive Color where
  | red | green | blue

#check @Color.rec

-- 3.2 カーネルが作る再帰子と、その計算規則
#print N.rec

example (z : Nat) (s : N → Nat → Nat) :
    N.rec (motive := fun _ => Nat) z s .zero
      = z := rfl

example (z : Nat) (s : N → Nat → Nat) (n : N) :
    N.rec (motive := fun _ => Nat) z s (.succ n)
      = s n (N.rec (motive := fun _ => Nat) z s n) :=
  rfl

noncomputable def double : N → N :=
  N.rec .zero (fun _ r => .succ (.succ r))

#reduce double (.succ (.succ .zero))

-- 3.3 ほかの道具は再帰子から作られる
#print N.casesOn

-- 3.4 カーネルが断る定義（本文にエラーを載せる）
-- inductive Bad where
--   | mk : (Bad → False) → Bad

-- 3.5 入れ子の帰納型
inductive Tree where
  | node : List Tree → Tree

#check @Tree.rec

mutual
  inductive Tree' where
    | node : Forest → Tree'
  inductive Forest where
    | nil : Forest
    | cons : Tree' → Forest → Forest
end

#check @Tree'.rec

-- 3.6 消えるパラメータ
inductive L (α : Type) (b : Bool) : Type where
  | mk

#print L

end Ch03
