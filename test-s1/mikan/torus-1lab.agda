module torus-1lab where

open import 1Lab.Prelude
open import Homotopy.Space.Circle.Base

-- A torus presented by a point, two loops, and a 2-cell.
data Torus : Type where
  point : Torus
  line1 : point ≡ point
  line2 : point ≡ point
  square : Square line1 line2 line2 line1

-- The 2-cell is precisely a loop-commutativity square.
torus-commutes : line1 ∙ line2 ≡ line2 ∙ line1
torus-commutes = square→commutes square

-- De Morgan connection filler: no diagonal face i=j is used.
double-connection-demo : (a b c : Torus) (p : a ≡ b) (q : b ≡ c) → Square p p q q
double-connection-demo a b c p q i j =
  hcomp (∂ i ∨ ∂ j) λ where
    k (k = i0) → b
    k (i = i0) → p (j ∨ ~ k)
    k (i = i1) → q (j ∧ k)
    k (j = i0) → p (i ∨ ~ k)
    k (j = i1) → q (i ∧ k)

-- The presented torus is equivalent to the product of two circles.
open is-iso

Torus≃S¹×S¹ : Torus ≡ (S¹ × S¹)
Torus≃S¹×S¹ = ua (Torus→S¹×S¹ , is-iso→is-equiv iso-pf) where
  Torus→S¹×S¹ : Torus → S¹ × S¹
  Torus→S¹×S¹ point = base , base
  Torus→S¹×S¹ (line1 i) = loop i , base
  Torus→S¹×S¹ (line2 j) = base , loop j
  Torus→S¹×S¹ (square i j) = loop i , loop j

  S¹×S¹→Torus : S¹ × S¹ → Torus
  S¹×S¹→Torus (base , base) = point
  S¹×S¹→Torus (base , loop j) = line2 j
  S¹×S¹→Torus (loop i , base) = line1 i
  S¹×S¹→Torus (loop i , loop j) = square i j

  iso-pf : is-iso Torus→S¹×S¹
  iso-pf .from = S¹×S¹→Torus
  iso-pf .rinv (base , base) = refl
  iso-pf .rinv (base , loop j) = refl
  iso-pf .rinv (loop i , base) = refl
  iso-pf .rinv (loop i , loop j) = refl
  iso-pf .linv point = refl
  iso-pf .linv (line1 i) = refl
  iso-pf .linv (line2 j) = refl
  iso-pf .linv (square i j) = refl
