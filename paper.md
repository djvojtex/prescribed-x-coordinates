# Two counterexamples to the claim of infinitely many curves in Sajad Salami’s Theorem 1.2 (arXiv:2510.27109v1)

**Wojciech Piotrowicz** · dj Vojtex · Poland · z Astra 6.3

16 December 2026 · [Wersja polska](praca.md) · [Interactive edition](https://vojtex-prescribed-coordinates.ripepin256.chatgpt.site/en)

Can a single curve <i>y</i>² = <i>Ax</i>³ + <i>B</i> have rational points at −2, −1, 1 and 2? Three are easy to realize. We show why all four are impossible for any nonzero rational <i>A</i> and <i>B</i>.

## Scope of the result

Fix a number field <i>k</i> and the family <i>y</i>ˢ = <i>Ax</i>ʳ + <i>B</i> with nonzero <i>A, B</i> ∈ <i>k</i>. For each of <i>n</i> + 1 prescribed x-coordinates we require a y-coordinate in the same field. We allow zero y-coordinates.

In [1, Theorem 1.2, version v1](https://arxiv.org/pdf/2510.27109v1#page=2) the infinitude assertion is stated for every choice of distinct x-coordinates when <i>n</i> &lt; 4 for <i>s</i> = 2 or <i>n</i> &lt; 3 for <i>s</i> ≥ 3, assuming genus at least one and a primitive <i>s</i>-th root of unity in <i>k</i>. The proof on page 7 discusses the possibility of infinitely many curves. Existence for some choices leaves the universal assertion open.

In each example the prescribed x-coordinates have pairwise distinct <i>r</i>-th powers. There is no admissible coefficient pair (<i>A</i>, <i>B</i>), regardless of how models are counted. The observation concerns only the stated infinitude assertion in v1. It does not settle the rank bound in Theorem 1.1.

## Four squares over ℚ

> **Proposition 1.** There are no nonzero rationals <i>A</i> and <i>B</i> for which <i>B</i> − 8<i>A</i>, <i>B</i> − <i>A</i>, <i>B</i> + <i>A</i> and <i>B</i> + 8<i>A</i> are all squares in ℚ.

These are the values at <i>x</i> = −2, −1, 1, 2 for (<i>r</i>, <i>s</i>, <i>n</i>) = (3, 2, 3). The projective cubic is smooth of genus one, and −1 belongs to ℚ. Replacing <i>A</i> by <i>Ah</i>³ handles −2<i>h</i>, −<i>h</i>, <i>h</i>, 2<i>h</i> for every nonzero rational <i>h</i>.

### Passing to an elliptic curve

Suppose the respective square roots are <i>p, q, z, w</i>. Put <i>t</i> = <i>B/A</i>. Multiplying the four equalities gives a point with <i>X</i> = <i>t</i>² and <i>Y</i> = <i>tpqzw/A</i>² on the curve

$$
E\colon\quad Y^2=X(X-1)(X-64).
$$

We determine all of <i>E</i>(ℚ). Write [<i>z</i>] for the class of <i>z</i> modulo nonzero rational squares. By full 2-descent [2](https://www.jmilne.org/math/Books/ectext6.pdf#page=121) there is a homomorphism δ with kernel 2<i>E</i>(ℚ) given for <i>Y</i> ≠ 0 by ([<i>X</i>], [<i>X</i> − 1]). A vanishing factor is replaced by the product of the differences of that root from the other two. This yields the following classes on the 2-torsion.

| P | δ₁(P) | δ₂(P) |
| :---: | :---: | :---: |
| O | 1 | 1 |
| (0, 0) | 1 | −1 |
| (1, 0) | 1 | −7 |
| (64, 0) | 1 | 7 |

### Why the table exhausts the image

Take <i>Y</i> ≠ 0. Then <i>X</i> &gt; 0. Any negative prime valuation of <i>X</i> is shared by all three factors and hence is even. At every odd prime dividing the reduced numerator of <i>X</i>, the other two factors are units. Thus [<i>X</i>] is 1 or 2.

If <i>X</i> = 2<i>u</i>²/<i>v</i>² with coprime integers <i>u, v</i>, then <i>N</i> = <i>Yv</i>³/(2<i>u</i>) would satisfy

$$
N^2=(2u^2-v^2)(u^2-32v^2)\equiv -(u^2+v^2)^2\pmod{3}.
$$

The rational number <i>N</i> has integral square, so is integral. The sum <i>u</i>² + <i>v</i>² is nonzero modulo 3. The right side is therefore 2 modulo 3, a contradiction.

Thus <i>X</i> = <i>u</i>²/<i>v</i>² with a new pair of coprime integers. The product of <i>u</i>² − <i>v</i>² and <i>u</i>² − 64<i>v</i>² is a square. Their gcd divides 63<i>v</i>² and is coprime to <i>v</i>. They have the same signed squarefree part <i>d</i> ∈ {±1, ±3, ±7, ±21}. For some integers <i>m, n</i> we have

$$
u^2-v^2=dm^2,\qquad u^2-64v^2=dn^2.
$$

- For odd <i>u</i> the second equation gives <i>d</i> ≡ 1 modulo 8.
- If 4 ∣ <i>u</i>, then <i>v</i> is odd and the first equation gives <i>d</i> ≡ 7 modulo 8.
- If <i>u</i> ≡ 2 modulo 4, the first equation gives <i>d</i> ≡ 3 modulo 8. The second requires <i>dn</i>² ≡ 4 modulo 16. This forces <i>n</i>² ≡ 4 modulo 16 and <i>d</i> ≡ 1 modulo 4, a contradiction.

Precisely 1, −1, 7, −7 remain. Thus <i>E</i>(ℚ)/2<i>E</i>(ℚ) has four elements. By Mordell’s theorem [2](https://www.jmilne.org/math/Books/ectext6.pdf#page=121) its order is 4 · 2<sup>rank</sup>, so the rank is zero. No point of order 2 is a double, since each has nontrivial image. This rules out order 4.

The three roots remain distinct at 5 and 11, giving good reduction. Direct counting gives seven affine points plus the point at infinity in each case. For any odd prime ℓ choose one of these characteristics different from ℓ. Injectivity on ℓ-torsion [3](https://math.mit.edu/~setia/7370sp20.pdf#page=59) rules out order ℓ since ℓ does not divide 8. The table therefore lists the entire group.

### Boundary cases

The coordinate <i>X</i> = <i>t</i>² is finite and nonzero. Thus <i>t</i> = ±1 or ±8. At ±1 the numbers <i>t</i> − 8, <i>t</i> − 1, <i>t</i> + 1, <i>t</i> + 8 have both signs. At ±8 two nonzero values have ratio 7/9, which is not a rational square. A common factor <i>A</i> cannot remove either obstruction. ∎

## Three cubes over ℚ(√−3)

> **Proposition 2.** Put <i>k</i> = ℚ(√−3). For nonzero <i>A, B</i> ∈ <i>k</i> the curve <i>y</i>³ = <i>Ax</i>⁵ + <i>B</i> cannot have points over <i>k</i> at all three x-coordinates −1, 0, 1.

Here (<i>r</i>, <i>s</i>, <i>n</i>) = (5, 3, 2). The field contains ω = (−1 + √−3)/2. On the smooth projective model the degree-three map to the <i>x</i>-line is totally ramified at five simple roots and at infinity. Riemann–Hurwitz gives 2<i>g</i> − 2 = −6 + 6 · 2, hence <i>g</i> = 4.

If the y-coordinates were <i>U, V, W</i>, we would have <i>U</i>³ = <i>B</i> − <i>A</i>, <i>V</i>³ = <i>B</i> and <i>W</i>³ = <i>B</i> + <i>A</i>. Dividing by <i>B</i> ≠ 0 and putting <i>X</i> = <i>U/V</i> and <i>Y</i> = <i>W/V</i> gives

$$
X^3+Y^3=2.
$$

We show that this forces <i>X</i>³ = <i>Y</i>³ = 1 over <i>k</i>, which gives <i>A</i> = 0. For the theory of three cubes in arithmetic progression over quadratic fields see [4](https://arxiv.org/pdf/0909.0227#page=2). The derivation below uses only Legendre’s classical result over ℚ. The only rational solution of <i>u</i>³ + <i>v</i>³ = 2 is <i>u</i> = <i>v</i> = 1.

### A line and its two rotations

Write <i>X</i> = <i>a</i> + <i>b</i>√−3 and <i>Y</i> = <i>c</i> + <i>d</i>√−3 with rational <i>a, b, c, d</i> and put <i>D</i> = <i>ad</i> − <i>bc</i>. If <i>b</i> + <i>d</i> ≠ 0, the polynomial

$$
(a+bT)^3+(c+dT)^3-2
$$

has degree three and is divisible by <i>T</i>² + 3. It therefore has a rational root <i>T</i>₀. Legendre’s result gives <i>a</i> + <i>bT</i>₀ = <i>c</i> + <i>dT</i>₀ = 1, hence <i>D</i> + <i>b</i> − <i>d</i> = 0.

Simultaneous multiplication of <i>X, Y</i> by ω or ω² preserves the cubes and the determinant <i>D</i>, since the multiplier has norm one. The coefficient <i>b</i> becomes (<i>a</i> − <i>b</i>)/2 or (−<i>a</i> − <i>b</i>)/2, respectively, and similarly for <i>d</i>. If the sum of these coefficients is nonzero in all three orientations, we also obtain

$$
\begin{aligned}
2D+(a-c)-(b-d)&=0,\\
2D-(a-c)-(b-d)&=0.
\end{aligned}
$$

The three equations give <i>a</i> = <i>c</i> and <i>b</i> = <i>d</i>, so <i>X</i> = <i>Y</i> and both cubes are 1.

Otherwise choose an orientation with <i>d</i> = −<i>b</i>. We have <i>a</i> + <i>c</i> ≠ 0 since <i>X</i> + <i>Y</i> ≠ 0. If <i>b</i> = 0 the rational result suffices. Otherwise the coefficient of √−3 gives <i>b</i>(<i>a</i> − <i>c</i>)(<i>a</i> + <i>c</i>) = 0, hence <i>a</i> = <i>c</i> ≠ 0. After multiplication by ω the new coefficient sum is <i>a</i>. We may thus use the first of the last two equations. It gives −4<i>ab</i> − 2<i>b</i> = 0, so <i>a</i> = −1/2. Now <i>a</i>³ − 9<i>ab</i>² = 1 = −8<i>a</i>³ implies <i>b</i>² = <i>a</i>². The √−3 term in each cube vanishes and both cubes equal 1. ∎

## When rank decides the question

For both pairs (<i>s</i>, <i>n</i>) = (2, 3), (3, 2) one can give a precise criterion. Let <i>eᵢ</i> = <i>αᵢ</i>ʳ be pairwise distinct for 0 ≤ <i>i</i> ≤ <i>n</i>. Count ratios [<i>A</i> ∶ <i>B</i>] admitting at least one representative with <i>AB</i> ≠ 0 and solutions <i>yᵢ</i>ˢ = <i>Aeᵢ</i> + <i>B</i> in <i>k</i>. This convention matters since scaling by a common <i>s</i>-th power gives other coefficients for the same ratio.

Let <i>T</i> in ℙⁿ be the inverse image of the line [<i>Aeᵢ</i> + <i>B</i>] under [<i>yᵢ</i>] ↦ [<i>yᵢ</i>ˢ]. The map from <i>T</i> to the line has finite fibers. We recover

$$
[A:B]=[y_1^s-y_0^s:e_1y_0^s-e_0y_1^s].
$$

Choosing homogeneous coordinates over <i>k</i> and dividing both expressions by <i>e₁</i> − <i>e₀</i> gives a valid representative. Conversely each solution gives a point of <i>T</i>. Only the fibers over <i>AB</i> = 0 are removed.

Over an algebraic closure, with <i>t</i> = <i>B/A</i>, successively adjoin the <i>s</i>-th roots of (<i>t</i> + <i>eᵢ</i>)/(<i>t</i> + <i>e₀</i>) for 1 ≤ <i>i</i> ≤ <i>n</i>. At −<i>eᵢ</i> the previous extensions are unramified and the next polynomial is Eisenstein. The degree <i>s</i>ⁿ accounts for the entire generic fiber. Locally take a nonzero coordinate as denominator. At most one normalized coordinate vanishes. Its <i>s</i>-th power then has a simple zero on the line, while the others are roots of units. Thus <i>T</i> is smooth and geometrically integral. Ramification has index <i>s</i> above each of the <i>n</i> + 1 points −<i>eᵢ</i> and is absent elsewhere, including at infinity.

Riemann–Hurwitz, cf. [1, Proposition 4.2](https://arxiv.org/pdf/2510.27109v1#page=6), gives

$$
2g(T)-2=-2s^n+(n+1)s^{n-1}(s-1)=0.
$$

The point [1 ∶ … ∶ 1] over <i>A</i> = 0 makes <i>T</i> an elliptic curve. By Mordell–Weil over a number field, **there are infinitely many admissible ratios if and only if <i>T</i> has positive rank over <i>k</i>**. Rank zero by itself gives only finiteness. Our examples establish emptiness directly.

## Verification

Lean 4.22.0 checks 14 supporting lemmas on squares and 15 on cubes. The second file takes Legendre’s theorem as an explicit hypothesis and clears denominators. Python checks the residues, point counts and boundary cases.

The elliptic curve argument, the interpretation over the number field and the rank criterion rely on the written proofs. The files are a partial formalization.

Source files · [FourSquares.lean](verification/FourSquares.lean) · [ThreeCubes.lean](verification/ThreeCubes.lean) · [check.py](verification/check.py) · [verify.py](verification/verify.py)

```sh
python3 verification/verify.py
```

## References

1. S. Salami, [On the Rank of Jacobian Varieties of the Curves yˢ = axʳ + b](https://arxiv.org/pdf/2510.27109v1#page=2), arXiv:2510.27109v1 (2025), 1.2, [3.2](https://arxiv.org/pdf/2510.27109v1#page=5), 4.2, [4.5, §5](https://arxiv.org/pdf/2510.27109v1#page=7).
2. J. S. Milne, [Elliptic Curves](https://www.jmilne.org/math/Books/ectext6.pdf#page=121), IV, Remark 3.7 and Mordell’s theorem.
3. D. Zywina, [Topics in Number Theory. Elliptic Curves and Arithmetic Geometry](https://math.mit.edu/~setia/7370sp20.pdf#page=59), notes by L. Setiabrata (2020), Corollary 3.19.11.
4. E. González-Jiménez, [Three cubes in arithmetic progression over quadratic fields](https://arxiv.org/pdf/0909.0227#page=2), arXiv:0909.0227, Corollary 3, [Theorem 7](https://arxiv.org/pdf/0909.0227#page=4).

---

Prepared with AI assistance (OpenAI Codex). “Astra 6.3” is part of the byline chosen by the author. Version 1, 16 December 2026. This note has not been independently peer reviewed. No priority claim is made.
