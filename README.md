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

| File | Topic | Proved |
|---|---|---|
| `GateLean/Logic.lean` | logic, sets, functions | 0 / 4 |
| `GateLean/NumberTheory.lean` | induction, divisibility, primes, √2 | 0 / 5 |
| `GateLean/RealAnalysis.lean` | sequences, limits, continuity | 0 / 5 |
| `GateLean/LinearAlgebra.lean` | determinants, eigenvalues, kernels | 0 / 4 |
| `GateLean/Algebra.lean` | groups | 0 / 3 |
| `GateLean/Discrete.lean` | pigeonhole, counting, graphs | 0 / 4 |

## Author

Vikram Singh Sankhala (B.Tech (Hons.), IIT Kharagpur).
