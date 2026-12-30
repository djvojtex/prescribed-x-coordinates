# A computer-assisted lower bound of 154 for nine real separated subset sums

**Wojciech Piotrowicz (djvojtex), human contributor and research direction; Nel (OpenAI ChatGPT), AI-generated mathematical development, implementation, and exact computational checks.** December 30, 2026.

**Statement.** If nine positive real numbers have all 512 subset sums pairwise at least one unit apart, their largest number is at least 154.

The earlier bound 153 follows from the [formal conditional Lean result](https://isitsolved.com/lean/receipts/8a47cf892d3c) and its established hypotheses. The new computer-assisted bound is 154; the known integer construction with maximum 161 remains an upper bound. The exact real optimum is still open. To the best of our literature search, we found no previous bound of 154 or higher; priority is not guaranteed.

The proof extends Scott Schubr's [circular-gap and rank-profile framework](https://doi.org/10.5281/zenodo.24803361) (CC BY 4.0). All 202 root positions closed in a solver-free exact replay, covering **502,280 rational dual certificates and 236,653 signed splits**. Independent enumeration of the structural catalogues and a separate exact arithmetic audit agreed. Numerical LP is used only to discover certificates, never to accept them without exact checks.

- [Complete mathematical proof](nine-subset-sums-154-PROOF.md)
- [Exact root manifest](nine-subset-sums-154-verified-manifest.json)
- [Full archived certificate and verification package](nine-real-separated-subset-sums-154-reproducibility.zip). A DOI deposit is being prepared; this branch will be updated with its persistent link.

**Disclosure:** research development and writing were AI-generated under the human contributor's direction. No independent human verification, peer review, or publication priority is claimed. This work is shared to enable independent mathematical review.

Derived research text and verification code are released under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/), with attribution to Scott Schubr for the adapted framework and code. Prior results are credited in the proof.

**Version 1.1 (30 December 2026):** The connectivity argument now proves the stronger maximal-gap estimate M-14 using pair-sum separation. This supplies the previously insufficient numerical comparison 2W-M > M-8. The theorem, exact certificates, and replay results are unchanged.
