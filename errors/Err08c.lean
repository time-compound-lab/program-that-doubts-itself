-- 第8章 8.3：unsafe な定義は定理に使えない
unsafe def loop : Nat → Nat := fun n => loop n

theorem useLoop : loop 0 = loop 0 := rfl
