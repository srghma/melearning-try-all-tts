def path (A : type) (M N : A) : type =
  [i] A [
  | i=0 → M
  | i=1 → N
  ]

-- The diagonal face i=j is part of the Cartesian extension system.
def diagonal (A : type) (p : 𝕀 → A) :
  [i j] A [ | i=j → p j ] =
  λ i j → p i

-- A torus presented by a point, two loops, and a 2-cell.
data torus where
| pt
| p/one (i : 𝕀) [∂[i] → pt]
| p/two (i : 𝕀) [∂[i] → pt]
| square (i j : 𝕀)
  [ ∂[i] → p/one j
  | ∂[j] → p/two i
  ]
