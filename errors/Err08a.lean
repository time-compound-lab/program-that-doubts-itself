-- 第8章 8.2：axiom（本書のライブラリには入れない）
axiom cheat : 1 = 2

theorem two_eq_three : 2 = 3 :=
  congrArg (· + 1) cheat

#print axioms two_eq_three
