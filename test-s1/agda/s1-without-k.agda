{-# OPTIONS --without-K #-}
module s1-without-k where

open import Agda.Primitive
open import Relation.Binary.PropositionalEquality

postulate
  S¹ : Set
  base : S¹
  loop : base ≡ base
  S¹-rec : ∀ {ℓ} {C : Set ℓ} (b : C) (l : b ≡ b) → S¹ → C
  S¹-rec-base : ∀ {ℓ} {C : Set ℓ} (b : C) (l : b ≡ b) → S¹-rec b l base ≡ b
