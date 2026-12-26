# Torus, diagonal faces, and Eckmann–Hilton

This is a focused, executable comparison of the torus/loop-square example. It
is not an implementation of the full Seifert–van Kampen or James constructions.

## Important correction to the motivating explanation

In this checkout, **cooltt, redtt, and cctt are Cartesian cubical type
theories**. Cubical Agda and Mikan/1lab use De Morgan cubical methods. The
Cartesian systems can write a diagonal cofibration such as `i=j`; the De Morgan
examples below instead use the interval operations `∧`, `∨`, and `~` in
`hcomp` systems.

Redtt and cctt do not have primitive connection operations: their connection
constructions are derived using composition and diagonal faces. Cooltt has a
richer cofibration formula language. Thus the examples show a concrete syntactic
difference, not a general theorem that one family of proof assistants is always
"uglier" than another.

## Checked examples

| System | Files | What they demonstrate |
| --- | --- | --- |
| cooltt | `cooltt/torus-diagonal.cooltt` | `diagonal-coe` uses the diagonal constraint `{i=j}` in a coercion. Since cooltt has no user HIT declarations, the torus is encoded as `circle × circle`, with two generating loops and a coordinate square. |
| redtt | `redtt/torus-diagonal.red` | An extension type with the native diagonal face `i=j`, followed by a torus HIT with two loop constructors and a 2-cell constructor. |
| cctt | `cctt/torus-diagonal.cctt` | `connAnd` uses `i=j` in an `hcom` system and `connAndDiag` checks the resulting diagonal identification. The file also defines the torus HIT. |
| cctt | `cctt/eckmann-hilton.cctt` | A self-contained double-loop Eckmann–Hilton fragment, including the connection filler and dependent-path statement used by cctt's Brunerie development. |
| Cubical Agda | `agda/torus-cubical.agda` | An explicit `PathP` torus square, `Square→compPath` for loop commutation, and a raw De Morgan `hcomp` connection filler using `∨`, `∧`, and `~`. |
| Cubical Agda | `agda/torus-fundamental-group.agda` | A library-backed check of `ΩTorus ≡ ℤ × ℤ`, using `Cubical.HITs.Torus.Base`. This is a wrapper around the library proof, not a new proof of the fundamental group. |
| Mikan/1lab | `mikan/torus-1lab.agda` | The 1lab `Square` convention and `square→commutes`, a raw De Morgan connection filler, and a locally checked equivalence between the presented torus and `S¹ × S¹` using only `Circle.Base`. |

All of these files are run by `just test-s1` from the repository root.

## Scope of the mathematical claims

The torus 2-cell and the checked loop-commutation statements illustrate the
Eckmann–Hilton/path-square phenomenon. The full computation
`π₁(T²) ≅ ℤ × ℤ` is available in the Cubical Agda library as
`ΩTorus≡ℤ×ℤ`; the additional Agda file checks that result directly. The other
examples should not be read as independently reproving that full computation.

The raw connection fillers are included to make the De Morgan side visible
instead of hiding all the work behind library lemmas. Library abstracts can of
course make either style substantially shorter.
