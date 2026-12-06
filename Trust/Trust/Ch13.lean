import Trust.Ch12

/-! 第13章 壊れたのは完全性だけ -/

namespace Ch13
open Ch12

-- 13.1 ③は、命題としては証明できる
#print step3
#print axioms step3

-- 等しさを使って書き換える
example (a : Acc R 0) (P : Nat → Prop)
    (h : P (f 1 (a.inv rfl))) : P (f 0 a) :=
  (step3 a) ▸ h

end Ch13
