axiom S1 : Type

axiom base : S1

axiom loop : Id S1 base base

axiom S1_rec : (C : Type) (b : C) (l : Id C b b) → S1 → C
