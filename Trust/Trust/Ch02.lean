/-! 第2章 前作の型チェッカーを Lean に写す -/

namespace Ch02

-- 2.2 自然数を自分で定義する
inductive N where
  | zero : N
  | succ : N → N

def two : N := .succ (.succ .zero)
def three : N := .succ two

#check N.succ two

-- 2.3 足し算（1つ目の引数で場合分けする）
def add : N → N → N
  | .zero, n => n
  | .succ k, n => .succ (add k n)

example : add two three = add three two := rfl

-- 2.4 0 + n = n は計算だけで分かる
theorem zero_add (n : N) : add .zero n = n := rfl

-- n + 0 = n は rfl では通らない（本文にエラーを載せる）
-- theorem add_zero (n : N) : add n .zero = n := rfl

-- 2.5 再帰子
#check @N.rec

theorem cong (f : N → N) (a c : N) (e : a = c) :
    f a = f c :=
  Eq.subst (motive := fun x => f a = f x) e rfl

theorem sym (a c : N) (e : a = c) : c = a :=
  Eq.subst (motive := fun x => x = a) e rfl

theorem trans (a c d : N) (e1 : a = c)
    (e2 : c = d) : a = d :=
  Eq.subst (motive := fun x => a = x) e2 e1

theorem add_zero (n : N) : add n .zero = n :=
  N.rec (motive := fun k => add k .zero = k)
    rfl
    (fun k ih => cong .succ (add k .zero) k ih)
    n

-- 2.6 足し算の交換法則
theorem add_succ (m n : N) :
    add m (.succ n) = .succ (add m n) :=
  N.rec (motive := fun k =>
      add k (.succ n) = .succ (add k n))
    rfl
    (fun k ih => cong .succ (add k (.succ n))
      (.succ (add k n)) ih)
    m

theorem add_comm (m n : N) : add m n = add n m :=
  N.rec (motive := fun k => add k n = add n k)
    (sym (add n .zero) n (add_zero n))
    (fun k ih =>
      trans (.succ (add k n)) (.succ (add n k))
        (add n (.succ k))
        (cong .succ (add k n) (add n k) ih)
        (sym (add n (.succ k)) (.succ (add n k))
          (add_succ n k)))
    m

#print axioms add_comm

-- 2.7 Lean に補わせる
theorem add_comm' (m n : N) : add m n = add n m :=
  N.rec (motive := fun k => add k n = add n k)
    (add_zero n).symm
    (fun k ih =>
      (congrArg N.succ ih).trans (add_succ n k).symm)
    m

set_option pp.explicit true in
#print add_comm'

-- 間違えた証明（本文にエラーを載せる）
-- theorem bad (m n : N) : add m n = add n m :=
--   N.rec (motive := fun k => add k n = add n k)
--     (add_zero n)
--     (fun k ih =>
--       (congrArg N.succ ih).trans (add_succ n k).symm)
--     m

-- 2.8 add の中身
#print add

end Ch02
