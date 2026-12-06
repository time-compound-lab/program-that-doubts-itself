-- 第4章 4.5：Type の恒等関数は、自分の型を受け取れない
def idType : (α : Type) → α → α :=
  fun _ a => a

#check idType ((α : Type) → α → α) idType
