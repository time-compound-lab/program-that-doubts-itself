-- 第7章 7.1：sorry を隠すタクティク
macro "obviously" : tactic => `(tactic| sorry)

theorem no_cubes (x y z : Nat) :
    x ^ 3 + y ^ 3 ≠ z ^ 3 := by obviously

#print axioms no_cubes
