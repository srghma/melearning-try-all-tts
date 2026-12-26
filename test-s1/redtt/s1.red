def path (A : type) (M N : A) : type =
  [i] A [
  | i=0 → M
  | i=1 → N
  ]

data S¹ where
| base
| loop (i : 𝕀) [∂[i] → base]

def ΩS¹ : type = path S¹ base base

def loop1 : ΩS¹ = λ i → loop i

def S¹-rec (C : type) (b : C) (l : path C b b) : S¹ → C =
  elim [
  | base → b
  | loop i → l i
  ]
