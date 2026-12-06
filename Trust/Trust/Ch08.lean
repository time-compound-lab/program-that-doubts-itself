/-! 第8章 抜け穴を数える -/

namespace Ch08

-- 8.3 partial
partial def spin (n : Nat) : Nat := spin (n + 1)

#print spin
#print axioms spin

-- 8.6 標準の三つの公理
#print propext
#print Quot.sound
#print Classical.choice

#print axioms funext
#print axioms Classical.em

noncomputable def pick (h : ∃ n : Nat, n > 3) : Nat :=
  Classical.choose h

end Ch08
