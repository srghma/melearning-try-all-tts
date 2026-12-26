{-# OPTIONS --cubical --guardedness --safe #-}
module torus-fundamental-group where

open import Cubical.Foundations.Prelude
open import Cubical.Data.Int
open import Cubical.Data.Sigma
open import Cubical.HITs.Torus.Base

-- Library-backed fundamental-group statement for the same torus HIT.
torus-pi1 : ΩTorus ≡ ℤ × ℤ
torus-pi1 = ΩTorus≡ℤ×ℤ
