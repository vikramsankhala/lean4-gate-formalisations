# Lean 4 formalisations of GATE mathematics

Machine-checked Lean 4 + mathlib proofs of results that appear in the GATE
Mathematics (MA), Statistics (ST), Data Science & AI (DA) and Computer Science (CS)
syllabi: logic and sets, induction and number theory, real analysis (ε–N and ε–δ),
linear algebra, group theory, and discrete mathematics.

The project grew out of writing GATE 2027 textbooks: each result here is stated
informally in a docstring, translated into a precise Lean statement, and proved.

## Companion textbook

**Proofs You Can Run: Lean 4 and Mathlib through GATE Mathematics** walks through every theorem here:
the informal statement and intuition, the formal statement read token by token, the proof idea, the Lean
proof line by line with the real infoview after each line, the terminal commands to check it, and the
real output Lean prints when things go right or wrong.

- Student book: https://claude.ai/artifact/7LV1rgYFJAuSAM1VAPGYXq

## Build

```bash
# needs elan (https://github.com/leanprover/elan) and git
lake exe cache get        # download prebuilt Mathlib (do this first, and after any Mathlib change)
lake build                # check the 25 theorems in GateLean/
lake build Examples       # check the textbook's alternative proofs
lake build Projects       # check your project work (one warning per remaining sorry)
lake env lean GateLean/Logic.lean   # check one file and print its messages
```

On Windows, if `lake` is not recognised, add `%USERPROFILE%\.elan\bin` to your PATH and reopen the terminal.

CI (`.github/workflows/lean_action_ci.yml`) builds every push, fails if `sorry` or `admit` appears in
`GateLean/` or `Examples/Alternatives.lean`, and checks that the alternative proofs and project statements compile.

## Layout

| Path | Contents |
|---|---|
| `GateLean/` | The 25 theorems, one file per topic (all proved) |
| `Examples/Alternatives.lean` | Alternative, more hands-on proofs used in the textbook |
| `Examples/BreakIt/` | Deliberately broken files: each produces one kind of Lean error or warning, explained in the book (not part of the build) |
| `Projects/` | Ten projects with `sorry` for you to complete; hints, options and suggestions are in the book, Part IV |

## Status

All 25 results are proved, with no `sorry`; CI fails if any `sorry` or `admit` appears.

| File | Topic | Proved |
|---|---|---|
| `GateLean/Logic.lean` | logic, sets, functions | 4 / 4 |
| `GateLean/NumberTheory.lean` | induction, divisibility, primes, √2 | 5 / 5 |
| `GateLean/RealAnalysis.lean` | ε–N limits (uniqueness, sums, link to `Tendsto`), ε–δ continuity | 5 / 5 |
| `GateLean/LinearAlgebra.lean` | determinants, eigenvalues of idempotents, kernels | 4 / 4 |
| `GateLean/Algebra.lean` | groups | 3 / 3 |
| `GateLean/Discrete.lean` | pigeonhole, counting, handshake lemma | 4 / 4 |

## Projects

| File | Project | Area | Level |
|---|---|---|---|
| `Projects/P01_Cantor.lean` | Cantor's theorem | Logic and sets | Medium |
| `Projects/P02_SumCubes.lean` | Nicomachus: sum of cubes | Induction | Easy |
| `Projects/P03_TwoSquares.lean` | Sums of two squares mod 4 | Number theory | Easy–Medium |
| `Projects/P04_Squeeze.lean` | Squeeze theorem, boundedness, constant multiples | Real analysis | Medium–Hard |
| `Projects/P05_Matrices.lean` | Trace and nilpotent matrices | Linear algebra | Easy–Medium |
| `Projects/P06_Conjugation.lean` | Powers of conjugates, unique inverses | Groups | Easy |
| `Projects/P07_CompleteGraph.lean` | Counting in the complete graph | Graphs | Easy |
| `Projects/P08_Markov.lean` | Markov's inequality for data | Statistics | Medium |
| `Projects/P09_ListSum.lean` | Verifying a recursive program | Computer science | Easy |
| `Projects/P10_CauchySchwarz.lean` | Cauchy–Schwarz for finite sums | Inequalities | Capstone |

Every project statement has been checked to be provable as written (reference solutions are in the instructor guide).

## How this was made

The informal statements and their Lean formalisations were chosen from my GATE
textbook material. This is a learning portfolio: the reference proofs were written with
AI assistance (Claude), checked by Lean and CI, and I am working through them and
re-proving them myself. The textbook, the alternative proofs, the break-it examples and the project
statements were also prepared with AI assistance and checked by Lean. Commits carry a co-author trailer where AI assisted.

## Author

Vikram Singh Sankhala (B.Tech (Hons.), IIT Kharagpur).
