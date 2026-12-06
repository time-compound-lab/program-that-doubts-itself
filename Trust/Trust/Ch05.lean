/-! 第5章 by の中身 -/

namespace Ch05

-- 5.1 第2章の N と add
inductive N where
  | zero : N
  | succ : N → N

def add : N → N → N
  | .zero, n => n
  | .succ k, n => .succ (add k n)

-- 5.2 intro と exact
theorem imp_self (p : Prop) : p → p := by
  intro h
  exact h

#print imp_self

-- apply
theorem mp (p q : Prop) (hpq : p → q) (hp : p) :
    q := by
  apply hpq
  exact hp

#print mp

-- ゴールを表示させる
theorem both (p q : Prop) (hp : p) (hq : q) :
    p ∧ q := by
  constructor
  trace_state
  · exact hp
  · exact hq

#print both

-- obtain
theorem and_swap (p q : Prop) : p ∧ q → q ∧ p := by
  intro h
  obtain ⟨hp, hq⟩ := h
  exact ⟨hq, hp⟩

#print and_swap

-- 5.3 induction は再帰子
theorem add_zero (n : N) : add n .zero = n := by
  induction n with
  | zero => rfl
  | succ k ih => exact congrArg N.succ ih

#print add_zero

-- 5.4 rw は Eq.mpr
theorem use_rw (a b : N) (h : a = b) :
    add a .zero = b := by
  rw [add_zero]
  exact h

#print use_rw

-- 5.5 第1章の証明を読む
def collatz (n : Nat) : Nat :=
  if n % 2 == 0 then n / 2 else 3 * n + 1

def iter : Nat → Nat → Nat
  | 0, n => n
  | k + 1, n => iter k (collatz n)

def Careless : Prop :=
  ∀ n, ∃ k, iter k n = 1

theorem stay_zero (k : Nat) :
    iter k 0 = 0 := by
  induction k with
  | zero => rfl
  | succ k ih => exact ih

#print stay_zero

theorem not_careless : ¬ Careless := by
  intro h
  obtain ⟨k, hk⟩ := h 0
  rw [stay_zero k] at hk
  exact absurd hk (by decide)

#print not_careless

-- 5.6 項で書いても同じ
theorem not_careless' : ¬ Careless :=
  fun h =>
    match h 0 with
    | ⟨k, hk⟩ =>
      absurd ((stay_zero k) ▸ hk) (by decide)

end Ch05
