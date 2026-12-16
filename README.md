# Two counterexamples to the claim of infinitely many curves in Sajad Salami’s Theorem 1.2 (arXiv:2510.27109v1)

**Wojciech Piotrowicz** · dj Vojtex · Poland · z Astra 6.3

[Read the paper in English](paper.md) · [Przeczytaj po polsku](praca.md) · [Interactive example](https://vojtex-prescribed-coordinates.ripepin256.chatgpt.site/en)

Can one curve $y^2 = Ax^3 + B$ have rational points at $x = -2,-1,1,2$? With $A=1$ and $B=8$, the four values of $y^2$ are $0,7,9,16$. Three are squares. **No choice of nonzero rational coefficients makes all four squares.**

The note gives two examples where the prescribed coordinates admit no coefficient pair with $AB \ne 0$. They concern the universal infinitude assertion in [S. Salami, Theorem 1.2, arXiv:2510.27109v1](https://arxiv.org/pdf/2510.27109v1#page=2). Theorem 1.1 on rank bounds is outside the scope of this note.

| Curve | Field | Prescribed values of x | Proof |
| --- | --- | --- | --- |
| $y^2 = Ax^3 + B$ | ℚ | −2, −1, 1, 2 | Full 2-descent on an auxiliary elliptic curve |
| $y^3 = Ax^5 + B$ | ℚ(√−3) | −1, 0, 1 | Three cubes in arithmetic progression |

The paper also explains when a positive rank on the auxiliary curve gives infinitely many coefficient ratios in these two cases.

## Reproduce the checks

Use Python 3.9 or later and Lean 4.22.0. No third-party Python packages or Mathlib are required. From the repository root, run

```sh
python3 verification/verify.py
```

On Windows use `python verification/verify.py`. If Lean is outside your search path, add `--lean` followed by the path to its executable.

| File | Scope |
| --- | --- |
| [check.py](verification/check.py) | Exact residue calculations, finite-field point counts and boundary cases for the four squares |
| [FourSquares.lean](verification/FourSquares.lean) | 14 supporting lemmas, including the map to the elliptic curve |
| [ThreeCubes.lean](verification/ThreeCubes.lean) | 15 supporting lemmas, with the classical rational theorem of Legendre as an explicit hypothesis |
| [verify.py](verification/verify.py) | Runs the checks, reads the Lean axiom reports and tests that two deliberately altered identities fail |

The Python checks can also be run alone with `python3 verification/check.py`. The two reductions each have eight points including infinity. The surviving signed squarefree classes are −7, −1, 1 and 7.

**Scope of verification.** The Lean files cover parts of the arithmetic. The arguments using elliptic curve theory, the interpretation over a quadratic field and the rank criterion are given in the written proofs.

## Po polsku

[Pełna notatka](praca.md) przedstawia dwa zestawy odciętych, dla których nie istnieje ani jedna dopuszczalna krzywa. [Na stronie z przykładem](https://vojtex-prescribed-coordinates.ripepin256.chatgpt.site/) można zmienić znak współczynnika i zobaczyć, dla której wartości x brakuje punktu wymiernego.

---

Version 1 · 16 December 2026. Prepared with AI assistance (OpenAI Codex). “Astra 6.3” is part of the author's chosen byline. This note has not been independently peer reviewed. No priority claim is made.
