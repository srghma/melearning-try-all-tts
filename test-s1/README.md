# S¹ tests by repository

Each directory contains the inputs for the repository/tool that checks them:

| Directory | Input and checker |
| --- | --- |
| `agda/` | Cubical Agda and standard-library Agda tests, including torus/diagonal examples |
| `mikan/` | 1lab circle and torus tests checked by Mikan |
| `anders/` | Anders circle module |
| `cctt/` | CCTT higher-inductive circle |
| `cooltt/` | Cooltt circle and its `cooltt-lib` anchor |
| `cubicaltt/` | Cubicaltt circle |
| `hyperion-tt/` | Hyperion CHM higher-inductive circle |
| `NumLin/` | Linear rotation transpiler input |
| `narya/` | Narya circle axioms |
| `redtt/` | Redtt circle, rotation artifact, and `redlib` anchor |
| `rzk/` | Rzk circle |
| `smalltt/` | Smalltt Church-encoded circle |
| `yacctt/` | Yacctt circle |
| `q-cdtt/` | Reserved for the Lean/q-cdtt encoding; see its README |

The Agda and Mikan directories contain `.agda-lib` project manifests so they
can also be used as libraries. The `redlib` and `cooltt-lib` files are required
library-root anchors, not optional metadata.

Run all of the checks from the repository root with:

```sh
just test-s1
```

The Mikan/1lab check is a full dependency check and can take several minutes
on a clean checkout. The recipe uses Mikan's normal interface cache so later
runs are faster; generated `_build/` and `.mki` files are ignored by git.

## Torus/diagonal comparison

The test target also checks the focused torus, diagonal-face, connection-filler,
and Eckmann–Hilton examples in cooltt, redtt, cctt, Cubical Agda, and Mikan.
See [COMPARISON.md](COMPARISON.md) for the exact claims, library-backed results,
and the correction to the Cartesian/De Morgan classification.
