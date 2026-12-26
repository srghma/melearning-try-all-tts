{-# OPTIONS --cubical --guardedness --safe #-}
module s1-cubical where

open import Cubical.Foundations.Prelude

data S¹ : Type where
  base : S¹
  loop : base ≡ base

loop² : base ≡ base
loop² = loop ∙ loop
