# 『自分を疑うプログラム』のコード

AI が証明を書く時代に、最後に何を信じるか

Time & Compound Lab の本『自分を疑うプログラム』（コール・デュケイド）に載っているコードの全部です。

## 手に入れ方

- 緑の「Code」ボタン →「Download ZIP」で、まとめて手に入ります。
- git を使うなら：`git clone https://github.com/time-compound-lab/program-that-doubts-itself.git`

## 動かし方

必要なもの：Lean 4 v4.35.0（elan で入れる。版は lean-toolchain で決まる）。Mathlib は使わない。外部の検査器と集合のモデルは Python 3.9 以上（標準ライブラリだけ）

例：

```
cd Trust
lake build
```

## フォルダ

`Trust/` は本書の本体の Lake プロジェクトで、`Trust/Trust/Ch01.lean` が第1章のように、章ごとに 1 つのファイルです。`Trust` で `lake build` が通れば、本体の全章のコードを Lean が受け入れたということです。1 章だけなら `lake build Trust.Ch05`。本体に入れていない例（第7章の嘘のタクティク `Trust/Lie/Skip.lean`、第12章の `Trust/Exp/`、第16章の `Trust/Ext/`）は `lake build Trust.Lie.Skip` のように名前を指定して組み立てます。`Judge/` は第9章の `lake comparator` のプロジェクト（`cheats/` はすり替えの例）。`python/` は第14〜16章の Python（`checker.py` が外部の検査器）。`errors/` は本の中でわざとエラーや抜け穴を見せたコードで、`ErrNNx.lean` の NN が章の番号です。`Trust` の中で `lake env lean ../errors/Err02a.lean` のように 1 つずつ検査すると、本と同じエラーが出ます。

## 使ってよい範囲

MIT ライセンスです。自由に写し、直し、使ってください。
