# q-cdtt circle/W-type test

This directory is reserved for the Lean 4/q-cdtt counterpart of the S¹ test.

The current q-cdtt core grammar (`LeanProof/QCDTT/Syntax.lean`) has `univ`,
`base`, `pi`, `tensor`, `iPath`, and `hom`, but no W-type or higher-inductive
type former. A genuine circle/W-type encoding therefore needs either a
clearly labelled Lean meta-level encoding or an extension to q-cdtt's grammar.
No approximation is included yet; a `lakefile.toml` analogue can be added with
the chosen encoding.
