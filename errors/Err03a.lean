-- 第3章 3.4：カーネルが断る定義
inductive Bad where
  | mk : (Bad → False) → Bad
