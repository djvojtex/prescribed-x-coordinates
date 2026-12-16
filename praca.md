# Dwa kontrprzykłady do tezy o nieskończenie wielu krzywych w twierdzeniu 1.2 Sajada Salamiego (arXiv:2510.27109v1)

**Wojciech Piotrowicz** · dj Vojtex · Poland · z Astra 6.3

16 grudnia 2026 · [English version](paper.md) · [Wersja interaktywna](https://vojtex-prescribed-coordinates.ripepin256.chatgpt.site/)

Czy na jednej krzywej <i>y</i>² = <i>Ax</i>³ + <i>B</i> mogą leżeć punkty wymierne o odciętych −2, −1, 1 i 2? Trzy z nich uzyskać łatwo. Pokazujemy, dlaczego wszystkich czterech nie da się uzyskać dla żadnych niezerowych wymiernych <i>A</i> i <i>B</i>.

## Zakres wyniku

Ustalmy ciało liczbowe <i>k</i> i rodzinę <i>y</i>ˢ = <i>Ax</i>ʳ + <i>B</i>, gdzie <i>A, B</i> ∈ <i>k</i> są niezerowe. Dla każdej z <i>n</i> + 1 zadanych odciętych szukamy rzędnej w tym samym ciele. Rzędna może być zerem.

W [1, tw. 1.2, wersja v1](https://arxiv.org/pdf/2510.27109v1#page=2) stwierdzono nieskończoność dla każdego wyboru różnych odciętych, jeśli <i>n</i> &lt; 4 dla <i>s</i> = 2 lub <i>n</i> &lt; 3 dla <i>s</i> ≥ 3, przy założeniu rodzaju co najmniej 1 i obecności pierwotnego pierwiastka jedności stopnia <i>s</i> w <i>k</i>. W dowodzie na s. 7 jest mowa o możliwości uzyskania nieskończenie wielu krzywych. Istnienie takich wyborów nie przesądza o każdym wyborze.

W obu przykładach poniżej potęgi zadanych odciętych są parami różne. Zbiór dopuszczalnych par (<i>A</i>, <i>B</i>) jest pusty, niezależnie od konwencji liczenia modeli. Wniosek dotyczy tylko wspomnianego zdania w v1. Nie rozstrzyga twierdzenia 1.1 o ograniczoności rang.

## Cztery kwadraty nad ℚ

> **Twierdzenie 1.** Nie istnieją niezerowe wymierne <i>A</i> i <i>B</i>, dla których wszystkie cztery liczby <i>B</i> − 8<i>A</i>, <i>B</i> − <i>A</i>, <i>B</i> + <i>A</i> i <i>B</i> + 8<i>A</i> są kwadratami w ℚ.

Są to wartości dla <i>x</i> = −2, −1, 1, 2 przy (<i>r</i>, <i>s</i>, <i>n</i>) = (3, 2, 3). Krzywa jest gładką kubiką po domknięciu projektowym, ma rodzaj 1, a −1 jest w ℚ. Dla odciętych −2<i>h</i>, −<i>h</i>, <i>h</i>, 2<i>h</i> wystarczy zastąpić <i>A</i> przez <i>Ah</i>³ dla dowolnego niezerowego wymiernego <i>h</i>.

### Przejście do krzywej eliptycznej

Przypuśćmy, że kolejnymi pierwiastkami kwadratowymi są <i>p, q, z, w</i>. Zapiszmy <i>t</i> = <i>B/A</i>. Mnożenie czterech równości daje punkt o współrzędnych <i>X</i> = <i>t</i>² i <i>Y</i> = <i>tpqzw/A</i>² na krzywej

$$
E\colon\quad Y^2=X(X-1)(X-64).
$$

Wyznaczymy wszystkie punkty <i>E</i>(ℚ). Oznaczmy przez [<i>z</i>] klasę <i>z</i> modulo niezerowe kwadraty wymierne. Pełne 2-zejście [2](https://www.jmilne.org/math/Books/ectext6.pdf#page=121) daje homomorfizm δ o jądrze 2<i>E</i>(ℚ), który dla <i>Y</i> ≠ 0 ma wartość ([<i>X</i>], [<i>X</i> − 1]). Przy znikaniu czynnika w jego miejsce wstawiamy iloczyn różnic odpowiedniego pierwiastka z dwoma pozostałymi. Daje to następujące klasy dla punktów 2-torsji.

| P | δ₁(P) | δ₂(P) |
| :---: | :---: | :---: |
| O | 1 | 1 |
| (0, 0) | 1 | −1 |
| (1, 0) | 1 | −7 |
| (64, 0) | 1 | 7 |

### Dlaczego tabela jest pełna

Niech <i>Y</i> ≠ 0. Mamy <i>X</i> &gt; 0. Każda ujemna wycena <i>X</i> jest wspólna dla trzech czynników, a więc parzysta. Jeśli nieparzysta liczba pierwsza dzieli licznik <i>X</i> w postaci nieskracalnej, dwa pozostałe czynniki są przy niej jednostkami. Stąd [<i>X</i>] to 1 lub 2.

Gdyby <i>X</i> = 2<i>u</i>²/<i>v</i>² dla względnie pierwszych liczb całkowitych <i>u, v</i>, to <i>N</i> = <i>Yv</i>³/(2<i>u</i>) spełniałoby

$$
N^2=(2u^2-v^2)(u^2-32v^2)\equiv -(u^2+v^2)^2\pmod{3}.
$$

Liczba <i>N</i> jest całkowita, bo jest wymierna i ma całkowity kwadrat. Suma <i>u</i>² + <i>v</i>² nie znika modulo 3, więc prawa strona daje 2, co jest niemożliwe.

Zatem <i>X</i> = <i>u</i>²/<i>v</i>² z nową parą względnie pierwszych liczb całkowitych. Iloczyn liczb <i>u</i>² − <i>v</i>² oraz <i>u</i>² − 64<i>v</i>² jest kwadratem. Ich NWD dzieli 63<i>v</i>² i jest względnie pierwszy z <i>v</i>. Obie mają więc ten sam bezkwadratowy czynnik ze znakiem <i>d</i> ∈ {±1, ±3, ±7, ±21}. Dla pewnych liczb całkowitych <i>m, n</i> zachodzi

$$
u^2-v^2=dm^2,\qquad u^2-64v^2=dn^2.
$$

- Dla nieparzystego <i>u</i> drugie równanie daje <i>d</i> ≡ 1 modulo 8.
- Przy 4 ∣ <i>u</i> liczba <i>v</i> jest nieparzysta, więc pierwsze równanie daje <i>d</i> ≡ 7 modulo 8.
- Przy <i>u</i> ≡ 2 modulo 4 pierwsze równanie daje <i>d</i> ≡ 3 modulo 8. Drugie wymaga <i>dn</i>² ≡ 4 modulo 16. Wtedy <i>n</i>² ≡ 4 modulo 16 i <i>d</i> ≡ 1 modulo 4, sprzeczność.

Pozostają dokładnie 1, −1, 7, −7. Zatem iloraz <i>E</i>(ℚ)/2<i>E</i>(ℚ) ma cztery elementy. Z twierdzenia Mordella [2](https://www.jmilne.org/math/Books/ectext6.pdf#page=121) ma on rząd 4 · 2<sup>rank</sup>, więc ranga wynosi zero. Żaden niezerowy punkt rzędu 2 nie jest podwojeniem, gdyż ma nietrywialny obraz. Wyklucza to punkty rzędu 4.

Przy 5 i 11 trzy pierwiastki pozostają różne, więc redukcja jest dobra. Bezpośrednie zliczenie daje po siedem punktów afinicznych i punkt w nieskończoności. Dla każdej nieparzystej liczby pierwszej ℓ wybieramy jedną z tych charakterystyk różną od ℓ. Iniekcja na ℓ-torsji [3](https://math.mit.edu/~setia/7370sp20.pdf#page=59) wyklucza rząd ℓ, gdyż ℓ nie dzieli 8. Grupa składa się więc dokładnie z czterech punktów w tabeli.

### Przypadki brzegowe

Współrzędna <i>X</i> = <i>t</i>² jest skończona i niezerowa. Stąd <i>t</i> = ±1 lub ±8. Przy ±1 wśród <i>t</i> − 8, <i>t</i> − 1, <i>t</i> + 1, <i>t</i> + 8 pojawiają się oba znaki. Przy ±8 iloraz dwóch niezerowych wartości wynosi 7/9, co nie jest kwadratem wymiernym. Wspólny mnożnik <i>A</i> nie usuwa żadnej z przeszkód. ∎

## Trzy sześciany nad ℚ(√−3)

> **Twierdzenie 2.** Niech <i>k</i> = ℚ(√−3). Dla niezerowych <i>A, B</i> ∈ <i>k</i> na krzywej <i>y</i>³ = <i>Ax</i>⁵ + <i>B</i> nie można jednocześnie uzyskać punktów nad <i>k</i> o odciętych −1, 0, 1.

Tu (<i>r</i>, <i>s</i>, <i>n</i>) = (5, 3, 2). Ciało zawiera ω = (−1 + √−3)/2. Na gładkim modelu projektowym odwzorowanie na prostą <i>x</i> ma stopień 3 i pełne rozgałęzienie w pięciu prostych zerach oraz w nieskończoności. Wzór Riemanna–Hurwitza daje 2<i>g</i> − 2 = −6 + 6 · 2, więc <i>g</i> = 4.

Gdyby <i>U, V, W</i> były rzędnymi, mielibyśmy <i>U</i>³ = <i>B</i> − <i>A</i>, <i>V</i>³ = <i>B</i> i <i>W</i>³ = <i>B</i> + <i>A</i>. Dzieląc przez <i>B</i> ≠ 0, otrzymujemy dla <i>X</i> = <i>U/V</i> i <i>Y</i> = <i>W/V</i>

$$
X^3+Y^3=2.
$$

Wykażemy, że w <i>k</i> zachodzi wtedy <i>X</i>³ = <i>Y</i>³ = 1. To wymusza <i>A</i> = 0. Zagadnienie trzech sześcianów w postępie arytmetycznym nad ciałami kwadratowymi omawia [4](https://arxiv.org/pdf/0909.0227#page=2). Poniższe wyprowadzenie korzysta tylko z klasycznego wyniku Legendre’a nad ℚ. Jedynym wymiernym rozwiązaniem <i>u</i>³ + <i>v</i>³ = 2 jest <i>u</i> = <i>v</i> = 1.

### Prosta i jej dwa obroty

Niech <i>X</i> = <i>a</i> + <i>b</i>√−3, <i>Y</i> = <i>c</i> + <i>d</i>√−3 dla wymiernych <i>a, b, c, d</i> oraz <i>D</i> = <i>ad</i> − <i>bc</i>. Jeśli <i>b</i> + <i>d</i> ≠ 0, wielomian

$$
(a+bT)^3+(c+dT)^3-2
$$

ma stopień 3 i dzieli się przez <i>T</i>² + 3. Ma więc wymierny pierwiastek <i>T</i>₀. Z wyniku Legendre’a otrzymujemy <i>a</i> + <i>bT</i>₀ = <i>c</i> + <i>dT</i>₀ = 1, czyli <i>D</i> + <i>b</i> − <i>d</i> = 0.

Jednoczesne mnożenie <i>X, Y</i> przez ω lub ω² zachowuje ich sześciany i wyznacznik <i>D</i>, bo norma mnożnika wynosi 1. Współczynnik <i>b</i> zmienia się odpowiednio na (<i>a</i> − <i>b</i>)/2 lub (−<i>a</i> − <i>b</i>)/2. Analogicznie zmienia się <i>d</i>. Jeżeli suma tych współczynników nie znika w żadnym z trzech ustawień, dostajemy dodatkowo

$$
\begin{aligned}
2D+(a-c)-(b-d)&=0,\\
2D-(a-c)-(b-d)&=0.
\end{aligned}
$$

Te trzy równania dają <i>a</i> = <i>c</i>, <i>b</i> = <i>d</i>, więc <i>X</i> = <i>Y</i> i oba sześciany wynoszą 1.

W przeciwnym razie wybieramy ustawienie z <i>d</i> = −<i>b</i>. Mamy <i>a</i> + <i>c</i> ≠ 0, gdyż <i>X</i> + <i>Y</i> ≠ 0. Dla <i>b</i> = 0 wystarczy wynik wymierny. W pozostałych przypadkach współczynnik przy √−3 daje <i>b</i>(<i>a</i> − <i>c</i>)(<i>a</i> + <i>c</i>) = 0, stąd <i>a</i> = <i>c</i> ≠ 0. W ustawieniu po mnożeniu przez ω suma nowych współczynników wynosi <i>a</i>. Można zatem użyć pierwszego z dwóch ostatnich równań. Otrzymujemy −4<i>ab</i> − 2<i>b</i> = 0, czyli <i>a</i> = −1/2. Teraz <i>a</i>³ − 9<i>ab</i>² = 1 = −8<i>a</i>³, więc <i>b</i>² = <i>a</i>². W każdym sześcianie współczynnik przy √−3 znika i oba wynoszą 1. ∎

## Kiedy decyduje ranga

Dla obu par (<i>s</i>, <i>n</i>) = (2, 3), (3, 2) można doprecyzować kryterium. Niech <i>eᵢ</i> = <i>αᵢ</i>ʳ będą parami różne dla 0 ≤ <i>i</i> ≤ <i>n</i>. Liczymy ilorazy [<i>A</i> ∶ <i>B</i>], dla których istnieje choć jeden reprezentant z <i>AB</i> ≠ 0 i rozwiązaniami <i>yᵢ</i>ˢ = <i>Aeᵢ</i> + <i>B</i> w <i>k</i>. To ważne, bo pomnożenie pary przez wspólną <i>s</i>-tą potęgę daje inne współczynniki dla tego samego ilorazu.

Niech <i>T</i> w ℙⁿ będzie przeciwobrazem prostej [<i>Aeᵢ</i> + <i>B</i>] pod odwzorowaniem [<i>yᵢ</i>] ↦ [<i>yᵢ</i>ˢ]. Odwzorowanie z <i>T</i> na prostą ma skończone włókna. Ze współrzędnych punktu odtwarzamy

$$
[A:B]=[y_1^s-y_0^s:e_1y_0^s-e_0y_1^s].
$$

Wybór współrzędnych jednorodnych nad <i>k</i> i podzielenie obu tych wyrażeń przez <i>e₁</i> − <i>e₀</i> daje odpowiedniego reprezentanta. Odwrotnie, każde rozwiązanie daje punkt na <i>T</i>. Usuwamy tylko włókna nad <i>AB</i> = 0.

Nad domknięciem algebraicznym, przy <i>t</i> = <i>B/A</i>, dołączamy kolejno pierwiastki stopnia <i>s</i> z (<i>t</i> + <i>eᵢ</i>)/(<i>t</i> + <i>e₀</i>) dla 1 ≤ <i>i</i> ≤ <i>n</i>. W punkcie −<i>eᵢ</i> wcześniejsze rozszerzenia są nierozgałęzione, a kolejny wielomian jest Eisensteina. Stopień <i>s</i>ⁿ wyczerpuje całe włókno ogólne. Lokalnie za mianownik wybieramy niezerową współrzędną. Co najwyżej jedna ze znormalizowanych współrzędnych znika. Jej <i>s</i>-ta potęga ma wtedy proste zero na prostej, a pozostałe są pierwiastkami jednostek. Stąd <i>T</i> jest gładka i geometrycznie całkowita. Indeks rozgałęzienia wynosi <i>s</i> nad każdym z <i>n</i> + 1 punktów −<i>eᵢ</i>. Poza nimi, także w nieskończoności, nie ma rozgałęzienia.

Ze wzoru Riemanna–Hurwitza, por. [1, prop. 4.2](https://arxiv.org/pdf/2510.27109v1#page=6), wynika

$$
2g(T)-2=-2s^n+(n+1)s^{n-1}(s-1)=0.
$$

Punkt [1 ∶ … ∶ 1] nad <i>A</i> = 0 pozwala traktować <i>T</i> jako krzywą eliptyczną. Z twierdzenia Mordella–Weila nad ciałem liczbowym wynika, że **dopuszczalnych ilorazów jest nieskończenie wiele wtedy i tylko wtedy, gdy <i>T</i> ma dodatnią rangę nad <i>k</i>**. Sama ranga zerowa daje jedynie skończoność. W naszych przykładach wykazaliśmy bezpośrednio brak rozwiązań.

## Kontrola obliczeń

Lean 4.22.0 sprawdza 14 lematów pomocniczych o kwadratach oraz 15 o sześcianach. Drugi plik używa twierdzenia Legendre’a jako jawnej przesłanki i zapisuje współczynniki po usunięciu mianowników. Python sprawdza reszty, liczby punktów i przypadki brzegowe.

Dowód na krzywej eliptycznej, interpretacja nad ciałem liczbowym i kryterium rangi wymagają rozumowania podanego w tekście. Pliki nie stanowią pełnej formalizacji.

Pliki źródłowe · [FourSquares.lean](verification/FourSquares.lean) · [ThreeCubes.lean](verification/ThreeCubes.lean) · [check.py](verification/check.py) · [verify.py](verification/verify.py)

```sh
python3 verification/verify.py
```

## Literatura

1. S. Salami, [On the Rank of Jacobian Varieties of the Curves yˢ = axʳ + b](https://arxiv.org/pdf/2510.27109v1#page=2), arXiv:2510.27109v1 (2025), 1.2, [3.2](https://arxiv.org/pdf/2510.27109v1#page=5), 4.2, [4.5, §5](https://arxiv.org/pdf/2510.27109v1#page=7).
2. J. S. Milne, [Elliptic Curves](https://www.jmilne.org/math/Books/ectext6.pdf#page=121), IV, Remark 3.7 oraz twierdzenie Mordella.
3. D. Zywina, [Topics in Number Theory. Elliptic Curves and Arithmetic Geometry](https://math.mit.edu/~setia/7370sp20.pdf#page=59), notatki L. Setiabraty (2020), Corollary 3.19.11.
4. E. González-Jiménez, [Three cubes in arithmetic progression over quadratic fields](https://arxiv.org/pdf/0909.0227#page=2), arXiv:0909.0227, Corollary 3, [Theorem 7](https://arxiv.org/pdf/0909.0227#page=4).

---

Opracowanie z pomocą AI (OpenAI Codex). „Astra 6.3” jest częścią podpisu wybranego przez autora. Wersja 1 z 16 grudnia 2026. Notatka bez niezależnej recenzji. Nie zgłaszamy roszczenia do pierwszeństwa.
