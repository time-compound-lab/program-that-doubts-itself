-- 第4章 4.6：Or の証明から Bool を取り出す
def pick (h : True ∨ True) : Bool :=
  Or.rec (motive := fun _ => Bool)
    (fun _ => true) (fun _ => false) h
