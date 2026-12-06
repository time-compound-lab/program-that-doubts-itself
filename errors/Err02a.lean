-- 第2章 2.4：n + 0 = n は rfl では通らない


-- 2.2 自然数を自分で定義する
inductive N where
  | zero : N
  | succ : N → N

def two : N := .succ (.succ .zero)
def three : N := .succ two

#check N.succ two

def add : N → N → N
  | .zero, n => n
  | .succ k, n => .succ (add k n)

theorem add_zero (n : N) : add n .zero = n := rfl
