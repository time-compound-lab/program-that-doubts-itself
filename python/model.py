# 第14章：型を集合として読む、小さなモデル
from itertools import product

# 集合は frozenset で表す
EMPTY = frozenset()  # 空集合 ∅
DOT = EMPTY  # 証明の「点」• は ∅ と決める
UNIT = frozenset({DOT})  # {•}

# 命題の宇宙：偽 = ∅、真 = {•}
PROP = frozenset({EMPTY, UNIT})
BOOL = frozenset({0, 1})
NAT3 = frozenset({0, 1, 2})  # 0〜2 だけの自然数

def arrow(a, b):
    """A → B：A から B への関数をすべて集めた集合"""
    xs = sorted(a, key=repr)
    funcs = set()
    bs = sorted(b, key=repr)
    for ys in product(bs, repeat=len(xs)):
        funcs.add(frozenset(zip(xs, ys)))
    return frozenset(funcs)

def forall_prop(dom, fam):
    """∀ x : A, P x（P x が命題）：
    すべての x で P x に要素があれば {•}、
    なければ ∅"""
    if all(len(fam(x)) > 0 for x in dom):
        return UNIT
    return EMPTY

def imp(p, q):
    """p → q（p も q も命題）：∀ _ : p, q と同じ"""
    return forall_prop(p, lambda _: q)

def name(s):
    if s == EMPTY:
        return "∅（偽）"
    if s == UNIT:
        return "{•}（真）"
    return f"{len(s)} 個の要素"

print("Bool → Bool      :", name(arrow(BOOL, BOOL)))
print("Nat3 → Bool      :", name(arrow(NAT3, BOOL)))
print("Prop → Prop      :", name(arrow(PROP, PROP)))
print("False            :", name(EMPTY))
print("True → False     :", name(imp(UNIT, EMPTY)))
print("False → False    :", name(imp(EMPTY, EMPTY)))
print("True → True      :", name(imp(UNIT, UNIT)))
print("∀ p, p → p       :",
      name(forall_prop(PROP, lambda p: imp(p, p))))
print("∀ p, p           :",
      name(forall_prop(PROP, lambda p: p)))
print("∀ b : Bool, True :",
      name(forall_prop(BOOL, lambda b: UNIT)))

# 命題の意味は、どれも要素が高々 1 個
# （証明の無関係性）
props = [EMPTY, UNIT, imp(UNIT, UNIT),
         forall_prop(PROP, lambda p: imp(p, p))]
print("要素が 2 個以上の命題:",
      [q for q in props if len(q) >= 2])
