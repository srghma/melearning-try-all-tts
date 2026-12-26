{-# OPTIONS --cubical --guardedness --safe #-}
module torus-cubical where

open import Cubical.Foundations.Prelude
open import Cubical.Foundations.Path

-- A torus presented by a point, two loops, and a 2-cell.
data Torus : Type₀ where
  point : Torus
  line1 : point ≡ point
  line2 : point ≡ point
  square : PathP (λ i → line1 i ≡ line1 i) line2 line2

-- The 2-cell is precisely a loop-commutativity square.
torus-commutes : line1 ∙ line2 ≡ line2 ∙ line1
torus-commutes = Square→compPath square

-- De Morgan connection filler: no diagonal face i=j is used.
double-connection-demo : (a b c : Torus) (p : a ≡ b) (q : b ≡ c) → PathP (λ i → p i ≡ q i) p q
double-connection-demo a b c p q i j =
  hcomp (λ k → λ {
    (i = i0) → p (j ∨ ~ k)
    ; (i = i1) → q (j ∧ k)
    ; (j = i0) → p (i ∨ ~ k)
    ; (j = i1) → q (i ∧ k) }) b
