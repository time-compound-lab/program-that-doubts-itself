# 第15章：累積階層 V_0, V_1, V_2, … を作る
from itertools import combinations
from math import floor, log10

def powerset(s):
    """s の部分集合をすべて集めた集合（べき集合）"""
    xs = list(s)
    return frozenset(
        frozenset(c)
        for r in range(len(xs) + 1)
        for c in combinations(xs, r))

V = [frozenset()]  # V_0 = ∅
for n in range(4):
    V.append(powerset(V[-1]))  # V_{n+1} = P(V_n)

for n, v in enumerate(V):
    print(f"V_{n} の要素の数: {len(v)}")

# V_5 から先は、作らずに数だけ計算する
v5 = 2 ** len(V[4])
print(f"V_5 の要素の数: {v5}")
# V_6 は 2 の v5 乗。その桁数
digits = floor(v5 * log10(2)) + 1
print(f"V_6 の要素の数: {digits} 桁の数")
