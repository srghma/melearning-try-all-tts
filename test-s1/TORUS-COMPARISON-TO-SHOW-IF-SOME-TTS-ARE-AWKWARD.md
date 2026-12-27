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

========

> the task was formalize something to show the the difference btw cartesitan and demorgan cub tt. mainly demonstrate me where cartesian shines and demorgain is awkward. analize if goal was accomplished

### Verdict

**Partially — it shows a real syntactic difference, but it does *not* accomplish the main goal of demonstrating where Cartesian shines and De Morgan is awkward.**

If anything, the current collection occasionally demonstrates the **opposite** (showing where Cartesian's lack of primitive connections requires extra `hcom` boilerplate, and where Cubical Agda's library makes the torus look cleaner). Even `TORUS-COMPARISON-TO-SHOW-IF-SOME-TTS-ARE-AWKWARD.md` effectively concedes this by reframing the set as showing *"a concrete syntactic difference, not a general theorem."*

---

### What *was* accomplished

The examples do accurately exhibit two genuine structural differences:

1. **Diagonal cofibrations (`i=j`) in Cartesian systems**
   - `cooltt/torus-diagonal.cooltt` — `diagonal-coe` expresses the subtype `sub {A j} {i=j} x` and relies on `coe A i i x` reducing definitionally to `x` for an arbitrary family `A`.
   - `redtt/torus-diagonal.red` — `diagonal` uses the extension-type boundary `[ | i=j → p j ]`.
   - `cctt/torus-diagonal.cctt` — `connAnd` uses `i=j. sq i` inside an `hcom` tube so that `connAndDiag` (`p = λ i. connAnd A a b p i i`) holds definitionally by `λ _. p`.
2. **Interval algebra (`∧`, `∨`, `~`) in De Morgan systems**
   - `agda/torus-cubical.agda` — `double-connection-demo` builds a square from `p : a ≡ b` and `q : b ≡ c` using `hcomp` with `∨`, `∧`, and `~` instead of a diagonal face.

*(Note: `mikan/torus-1lab.agda` is listed in the markdown table, so it wasn't available to inspect here.)*

---

### Where it falls short of the goal

#### 1. The torus itself does not showcase Cartesian advantages
None of the torus definitions (`redtt`, `cctt`, `agda`) use diagonal faces `i=j` at all — they only use endpoints (`0`/`1`). On the torus comparison itself, De Morgan looks *more* ergonomic:
- `agda/torus-cubical.agda`: `torus-commutes = Square→compPath square` is a one-liner.
- `agda/torus-fundamental-group.agda`: gets `ΩTorus ≡ ℤ × ℤ` straight from the library.
- `cooltt/torus-diagonal.cooltt`: cannot declare user HITs and falls back to `circle × circle`.

#### 2. `connAnd` / `connAndDiag` is actually *worse* for the "Cartesian shines" narrative
- In `cctt/torus-diagonal.cctt`, `connAnd` needs a helper `sq` and a 5-face `hcom` (including `i=j`) just to construct a standard connection, because Cartesian lacks primitive `∧`/`∨`.
- In De Morgan, the exact same `connAnd A a b p` is literally **`λ i j → p (i ∧ j)`** — no `hcom` at all.
- Its diagonal `connAndDiag` is **also** `refl` in De Morgan, because `i ∧ i = i` definitionally in a De Morgan algebra.
- Meanwhile, `agda/torus-cubical.agda` shows `double-connection-demo`, which solves a *stronger* problem (joining two arbitrary paths `p : a ≡ b` and `q : b ≡ c`, not `refl` and `p`), making the visual comparison against `cctt`'s `connAnd` apples-to-oranges.

#### 3. `eckmann-hilton.cctt` illustrates *Cartesian* awkwardness, not De Morgan awkwardness
- It explicitly avoids `i=j` (`connAnd'`: *"Connection filler without using the diagonal face"*).
- It then has to manually prove `connAndRefl : connAnd' A a a refl = refl` using two `hcom`s — whereas with De Morgan's primitive connection `λ i j → p (i ∧ j)`, applying it to `refl` yields `λ i j → a` definitionally (`connAndRefl = refl`).
- There is no De Morgan `eckmann-hilton` counterpart to compare it against anyway.

#### 4. No De Morgan pain point is actually formalized
The two genuinely Cartesian-only definitions (`diagonal-coe` in `cooltt` and `diagonal` in `redtt`) are tiny one-line stubs with **no De Morgan counterpart attempting to express the same statement**:
- `redtt`'s `diagonal` returns `λ i j → p i` — it proves the type system accepts `i=j`, not why lacking it hurts.
- `cooltt`'s `diagonal-coe` demonstrates something genuinely hard/impossible to state directly in De Morgan (`sub {A j} {i=j} x` and two-endpoint `coe` regularity on arbitrary `A`), yet there is no Agda file showing how De Morgan has to work around it with `transp` and its constancy side condition.

---

### What would actually accomplish the goal

To genuinely show where Cartesian shines and De Morgan gets awkward, formalize the **same non-trivial construction** in both systems where `i=j` or two-endpoint `coe` is actually needed:

1. **A square / `hcom` with an arbitrary prescribed diagonal `i=j`**
   - For example, given `p, q, r` starting at `a`, produce a square `s : I → I → A` with `s i 0 = p i`, `s 0 j = q j`, and `s i i = r i` **definitionally**.
   - In Cartesian, that is a single `hcom` with `[i=0. q; j=0. p; i=j. r]`.
   - In De Morgan, `(i = j)` is not a valid face constraint in `hcomp`, so you must subdivide/encode via extra `hcomp`s or dependent paths and settle for a propositional (non-definitional) diagonal equality.
2. **General `coe` regularity (`coe A i i x = x`) for a non-constant line `A`**
   - In Cartesian, `coe A i j x` takes two interval endpoints and computes to `x` definitionally whenever `i = j`, regardless of `A`.
   - In De Morgan, `transp` takes a single constancy cofibration `φ` (only computing when `A` is constant on `φ`), so even recovering the two-endpoint `coe` interface and proving `coe A i i x ≡ x` requires extra `transp` / `transpFill` boilerplate and produces a path instead of a definitional equality.
3. **A HIT or extension type whose boundary genuinely uses `i=j`**
   - Rather than a torus (whose boundaries are just `∂[i]` and `∂[j]`), choose a type/lemma whose specification naturally constrains a diagonal face (e.g. a simplex/triangle boundary or diagonal coherence), and implement the same lemma in both `redtt`/`cctt` and Cubical Agda.

Finally, to stay intellectually honest, pair it with the reverse trade-off (which `cctt/eckmann-hilton.cctt` already hints at): Cartesian shines on diagonal constraints and two-endpoint `coe`, while De Morgan shines on primitive connections (`∧`/`∨`), `~`, and library-level path algebra.
