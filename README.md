# Rank-2 BSD Computational & Lean 4 Verification Suite (`v1.0.0`)

Reproducible archival suite combining **PARI/GP**, dual-path **C++ (AVX2+FMA and portable scalar fallback)**, **pure Python stdlib `BigInt`**, **SageMath**, and **pure Lean 4.36.0** (zero external dependencies, zero `native_decide`, zero `sorry` in `BSDRank2` / `Audit`) to verify Shafarevich–Tate vanishing $\mathrm{Sha}(E/\mathbb{Q})[p^\infty] = 0$ and $p$-adic Birch–Swinnerton-Dyer congruences on rank-two prime-conductor elliptic curves.

> **Author Submission Placeholders:** Replace `[Author Name]`, `[Affiliation]`, `[author@example.org]`, and ORCID `0000-0000-0000-0000` in [`CITATION.cff`](CITATION.cff), [`paper/main.tex`](paper/main.tex), [`web/bsd_rank2_explorer.html`](web/bsd_rank2_explorer.html), and below prior to archival DOI minting or submission.

---

## Key Verified Results

1. **`389a1` ($N = 389$, rank $2$):**
   - **All $5,133$ primes $p < 50,000$ settled with $\mathrm{Sha}(389a1/\mathbb{Q})[p^\infty] = 0$**, pushing Stein–Wuthrich's 2013 bound ($p < 48,859$) across all $109$ good ordinary primes in $[48,859, 50,000)$, plus $p = 2, 3$, split multiplicative $p = 389$, and exceptional ordinary $p_1 = 16,231$.
   - **All $28$ supersingular primes $p < 100,000$** verified via Pollack–Perrin-Riou ($c_0 = 0, c_1 \equiv 0, -c_2^+ \equiv \mathrm{Reg}_\omega \not\equiv 0 \pmod p$).
   - **All $195$ anomalous primes $5 \le p \le 62,000,000$** satisfy $v_p(\mathrm{Reg}_p) = 0$.
   - **Second exceptional ordinary prime $p_2 = 32,667,367$:** Exact Katz–Serre–Ramanujan $e_2 \equiv 5,365,795 \pmod{p_2}$ computed via Harvey's Frobenius algorithm yields $\mathrm{Reg}_{p_2} \equiv 20,362,221 \cdot p_2^3 \pmod{p_2^4}$ identically on minimal model $E$ and shifted model $E'$. Unconditionally, $32,667,367 \mid c_2(L_{32667367}(389a1, T))$ via Skinner–Urban (and $\mid L_{32667367}^*(0)$ conditionally on $\mathrm{Sha}[p_2^\infty]$ finite).
2. **All $8$ Prime-Conductor Rank-2 Curves ($N < 1,000$) Scanned $5 \le p \le 100,000$:**
   - Complete atlas over `389a1`, `433a1`, `563a1`, `571b1`, `643a1`, `709a1`, `997b1`, and `997c1` identifying all $11$ exceptional ordinary primes.
   - **Double regulator degeneracy at `709a1@7`** ($\mathrm{ord}_7(\mathrm{Reg}_7) = 4$, verified via MTT $L_7^*(0) \equiv 98 \equiv 2 \cdot 7^2 \pmod{343}$ and Path B Kurihara pair $(43, 757) \Rightarrow \tilde{\delta}_{32551} \equiv 4 \pmod 7$).
   - **Generalized 1-pass Pollack--Stevens overconvergent solver $\pmod{p^2}$:** `12/12` exact PARI matches across `433a1@{7,11,13}`, `997c1@{5,7,37,811}`, `571b1@{7,4211}`, and `563a1@{7,4723,15773}` ($c_0 = c_1 = 0, c_2 \equiv 2764 \cdot 15773 \pmod{15773^2}$).
   - **Anomalous `563a1@5`:** Settled via $E(\mathbb{Q}_5)[5] = 0$ and Kurihara pair $(151, 251) \Rightarrow \tilde{\delta}_{37901} \equiv 3 \pmod 5$.
3. **Explicit Quintic Kolyvagin Point $P_{19}^{\mathrm{Kol}}$ & Chan-Ho Kim Theorem 2.3:**
   - Canonical quintic $T_5(x) = x^5 - 19x^2 + 38x - 95$ ($\mathrm{disc}(F_5) = 7^2 \cdot 19^4$), exact Weierstrass identity matching 220-digit analytic CM to $4.88 \times 10^{-226}$, and mod-$809$ proof that $[160] P_{19}^{\mathrm{Kol}} \equiv (126, 472) \neq \mathcal{O}$ ($\partial^{(1)}(\kappa^{\mathrm{Heeg}}) = 0$).

---

## Pure Lean 4.36.0 Four-Tier Trusted Computing Base

| Tier | Modules | Guarantee & Contents |
|---|---|---|
| **Tier 1** | `lean/BSDRank2CertsBase.lean`, `BSDRank2CertsMid.lean`, `BSDRank2Certs.lean` | Zero-Mathlib Pocklington/Pratt primality, $\mathbb{P}^1(\mathbb{F}_N)$ Manin/$T_2$ tables, `5,671` Pollack CFs at $p=107$, Kurihara $p=7$ |
| **Tier 2** | `lean/BSDRank2.lean` (§0–§6a) | $O(\log p)$ division-polynomial ladders, Hasse-window pinning, strict primitive-root checks, $P_{19}^{\mathrm{Kol}}$, `109`-prime cover `[48859..50000)` |
| **Tier 3** | `lean/BSDRank2.lean` (§6b bridges) | Exact proposition bridges binding concrete kernel proofs (`TablesAndManinT2Prop`, `KuriharaP5OrdersProp`, `c2LpDiv`, conditional `L_p^*`) |
| **Tier 4** | `lean/Audit.lean`, `lean/OpenConjecture.lean` | `#print axioms` audit across all `55` exported theorems (**0 `sorryAx`**, **0 `ofReduceBool`**, **0 `trustCompiler`**); open conjecture `sha389_finite` isolated |

*Note on §7 Interface Audit:* `section6_axioms_consistent` (`goodModel`) and `section6_axioms_independent_of_shaFinite` (`counterModel` falsifying `Sha[50021^∞] = 0` at `p_0 = 50,021 = nextprime(50,000)`) formally check that local §6b interface hypotheses do not syntactically entail global `ShaFinite E389` without a global rank-2 Euler system.

---

## Repository Layout

```text
bsd_rank2/
├── lean/             # Pure Lean 4.36.0 formalization (BSDRank2Certs*, BSDRank2, Audit, OpenConjecture)
├── src/cpp/          # C++20/AVX2+FMA + scalar fallback engines (ordinary_50k, ps_general, supersing_all, ...)
├── src/gp/           # PARI/GP scripts (provenance, 100k atlas, 32.6M verification, Kurihara, P_19^Kol)
├── src/python/       # Independent stdlib BigInt crosscheck_independent.py
├── src/sage/         # SageMath crosscheck_sagemath.py
├── data/             # Provenance-verified P^1(F_N) modular-symbol tables (p1_{433a1,563a1,571b1,997c1}.txt)
├── checkpoints/      # Binary seed checkpoints (*.bin, git-ignored; SHA-256 digests pinned below)
├── results/          # Verified plain-text outputs and lean_axioms_audit.txt
├── paper/            # AMS LaTeX manuscript (main.tex, refs.bib)
├── web/              # Offline self-contained interactive HTML explorer (zero external CDNs)
├── scripts/          # verify_fast.sh (7-stage gate) & verify_full.sh (full sweep)
├── Makefile          # Build & audit entry points
├── MANIFEST.sha256   # Archival SHA-256 manifest of all tracked repository files
├── CITATION.cff      # Citation metadata (author placeholders)
└── LICENSE           # MIT (code) / CC-BY-4.0 (manuscript & data)
```

---

## Reproducibility & Verification Commands

```bash
# Fast 7-stage verification gate (provenance, Python, GP, C++ AVX2+scalar, Lean 4 build & audit, LaTeX, SHA-256):
make verify-fast

# Build & run Lean 4 proof audit standalone:
make lean-audit

# Full extended verification sweep (100k GP atlas, 419 Harvey primes, 28 ss < 100k, 109 ordinary 50k, 12/12 ps_general):
make verify-full
```

---

## Pinned Input & Binary Checkpoint Digests

### Provenance-Verified `data/p1_*.txt`
- `data/p1_433a1.txt` (`996` B): `59d73ee5407907dd276c17906c302bc09a2ea48728ce4819b73b9acd5d68e537`
- `data/p1_563a1.txt` (`1262` B): `6426f0a489537b575c8a409bc7901c3f7d3542fb91cfb5103868d4785efb6ed3`
- `data/p1_571b1.txt` (`1316` B): `aa66d6211b3bc5d442f7f4b022094b24ebe530ad31b6d6beab1a42d57e9d318b`
- `data/p1_997c1.txt` (`2278` B): `8adc387e5420d9248bc4c2474161143de521f89146571b19e4a42fdd6034b765`

### Atomic `checkpoints/ps_seeds_*.bin` Digests (Git-ignored binary caches)
- `checkpoints/ps_seeds_16231.bin`: `60df28581f23ebebb8585847d162697daaab57ef0d6735bfae332ec11e52fff8`
- `checkpoints/ps_seeds_563_15773.bin`: `ab6574d4f6c1b68ba31c3fe5c554fa2d496fc2e080ed7842610c71b30dda0935`
- `checkpoints/ps_seeds_997_811.bin`: `bd608155dd9eb495d653ffd6005cd5b9a0d7b588897e3804d728d2f26bebfc9d`
- `checkpoints/ps_seeds_997_37.bin`: `df4c2e6a765b794eea2d464fd7f5694db83a8c49909a7e500733893e9c1f6c55`
- `checkpoints/ps_seeds_997_7.bin`: `25306da4b83e6865123f4c34e810cda81147c0099519f8f6c447692615b`
- `checkpoints/ps_seeds_997_5.bin`: `73e7fd6efa4af78509a411c1837742ac645d6bb1ce6bf487750b34619840e8ee`
- `checkpoints/ps_seeds_433_13.bin`: `3444bc02b2ed10a2e3d4daccd3032a4cfe529a55e5fad67ce9955873d62a8dee`

*(Verify locally with `sha256sum checkpoints/ps_seeds_*.bin`.)*

---

## License & Citation

- **Code & Lean 4 formalization:** MIT License ([`LICENSE`](LICENSE)).
- **Manuscript, modular-symbol data, & result logs:** CC-BY-4.0 ([`LICENSE`](LICENSE)).
- Cite via [`CITATION.cff`](CITATION.cff) after filling in `[Author Name]`, `[Affiliation]`, `[author@example.org]`, and ORCID.
