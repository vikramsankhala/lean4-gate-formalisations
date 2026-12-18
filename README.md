# Lean 4 formalisations of GATE mathematics

Machine-checked Lean 4 + mathlib proofs of results that appear in the GATE
Mathematics (MA), Statistics (ST), Data Science & AI (DA) and Computer Science (CS)
syllabi: logic and sets, induction and number theory, real analysis (ε–N and ε–δ),
linear algebra, group theory, and discrete mathematics.

The project grew out of writing GATE 2027 textbooks: each result here is stated
informally in a docstring, translated into a precise Lean statement, and proved.

## Build

```bash
# needs elan (https://github.com/leanprover/elan)
lake exe cache get   # downloads prebuilt mathlib
lake build
```

CI (`.github/workflows/lean_action_ci.yml`) builds every push.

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

## How this was made

The informal statements and their Lean formalisations were chosen from my GATE
textbook material. This is a learning portfolio: the reference proofs were written with
AI assistance (Claude), checked by Lean and CI, and I am working through them and
re-proving them myself. Commits carry a co-author trailer where AI assisted.

## Author

Vikram Singh Sankhala (B.Tech (Hons.), IIT Kharagpur).
