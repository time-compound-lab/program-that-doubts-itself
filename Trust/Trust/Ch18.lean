/-! 第18章 ゲーデルの壁 -/

namespace Ch18

-- 18.2 小さな型の体系（前作の単純型付きラムダ計算）
inductive Ty where
  | bot : Ty
  | arr : Ty → Ty → Ty

-- 変数：文脈 Γ の中の、型 a の変数
inductive Var : List Ty → Ty → Type where
  | here {Γ a} : Var (a :: Γ) a
  | there {Γ a b} : Var Γ a → Var (b :: Γ) a

-- 項：文脈 Γ で、型 a を持つ項
inductive Tm : List Ty → Ty → Type where
  | var {Γ a} : Var Γ a → Tm Γ a
  | lam {Γ a b} : Tm (a :: Γ) b → Tm Γ (.arr a b)
  | app {Γ a b} : Tm Γ (.arr a b) → Tm Γ a → Tm Γ b

-- 型の意味：⊥ は空の型、矢印は関数の型
def Ty.den : Ty → Type
  | .bot => Empty
  | .arr a b => a.den → b.den

-- 文脈の意味：変数に入る値の組
def Env : List Ty → Type
  | [] => Unit
  | a :: Γ => a.den × Env Γ

def Var.den {Γ a} : Var Γ a → Env Γ → a.den
  | .here, (x, _) => x
  | .there v, (_, ρ) => v.den ρ

-- 項の意味：型の意味の要素
def Tm.den {Γ a} : Tm Γ a → Env Γ → a.den
  | .var v, ρ => v.den ρ
  | .lam t, ρ => fun x => t.den (x, ρ)
  | .app f x, ρ => f.den ρ (x.den ρ)

-- 無矛盾性：文脈なしで ⊥ の型を持つ項はない
theorem consistent (t : Tm [] .bot) : False :=
  nomatch t.den ()

#print axioms consistent

-- ⊥ → ⊥ の項なら作れる
def idBot : Tm [] (.arr .bot .bot) :=
  .lam (.var .here)

end Ch18
