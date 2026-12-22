---
license: other
license_name: polyform-noncommercial-1.0.0-no-claude
license_link: LICENSE
---

# `grand-rh` — The Grand Riemann Hypothesis Frontier: Exact Normal-Closure Mixed-Signature Descent, Higher Simple Artin Groups, Universal Effective $\mathrm{GL}(2)$ No-Siegel-Zero Closure, and `Q240` $\mathrm{GL}(3)/\mathrm{GL}(4)$ Hyperbolicity

[![License: PolyForm-NC-1.0.0 + No Claude](https://img.shields.io/badge/License-PolyForm--NC--1.0.0--NoClaude-red.svg)](LICENSE)

**Publisher / Rights Holder:** Wirkung Inc. (`https://wirku.ng`)  
**Author:** David Tom Foss (Wirkung Inc., `contact@wirku.ng`)  
**Version:** `1.0.0` (22 December 2026)  
**DOI:** [`10.5281/zenodo.25540843`](https://doi.org/10.5281/zenodo.25540843)  
**Completed Baseline Archive:** [`wirkung-research/grh`](https://github.com/wirkung-research/grh) v2.0.0 ([`10.5281/zenodo.25539634`](https://doi.org/10.5281/zenodo.25539634), Concept DOI [`10.5281/zenodo.25538204`](https://doi.org/10.5281/zenodo.25538204))  
**Paper Copyright:** Copyright © 2026 Wirkung Inc. All rights reserved.  
**Verification Archive License:** `PolyForm-Noncommercial-1.0.0` + **No Claude / Anthropic Exclusion** (`LicenseRef-PolyForm-NC-1.0.0-NoClaude`, see [`LICENSE`](LICENSE); all rights reserved against Anthropic, PBC and its Affiliates, including EU DSM Directive 2019/790 Art. 4(3) TDM opt-out)  
**Paper (compiled PDF):** [`paper/Wirkung_Grand_RH_Frontier_2026.pdf`](paper/Wirkung_Grand_RH_Frontier_2026.pdf)  
**LaTeX Source & Markdown Mirror:** [`paper/Wirkung_Grand_RH_Frontier_2026.tex`](paper/Wirkung_Grand_RH_Frontier_2026.tex) | [`paper/WIRKUNG_GRAND_RH_FRONTIER_2026.md`](paper/WIRKUNG_GRAND_RH_FRONTIER_2026.md)  
**Authoritative Inventory:** [`CATALOG.json`](CATALOG.json) | [`MANIFEST.sha256`](MANIFEST.sha256)

---

## 1. Main Theorems

Building on the completed unconditional GRH baseline (`wirkung-research/grh` v1.0.0 & v2.0.0), this standalone monograph establishes three frontiers across **`72/72` new zero-choice Pure `Lean 4.36.0` `Init`-core theorems** (`5` modules, **`244` cumulative**) and **`6` new standalone `SMT-LIB 2.6` suites** (`54/54` `UNSAT` + `54/54` non-vacuity `SAT`, **`181` cumulative**):

1. **Exact Four-Way $N_c$ Normal-Closure Mixed-Signature Criterion (`GrhV3MixedSignatureNormalClosureCore.lean`, `17` thms):** For any finite Galois extension $E/\mathbb{Q}$ with complex conjugation $c \in G$ and normal closure $N_c = \langle g c g^{-1} : g \in G \rangle \trianglelefteq G$, the maximal totally real subfield is $E^+ = E^{N_c}$, and the following are equivalent:

```math
[c, g]^2 = 1 \;\;(\forall g \in G) \;\iff\; N_c \cong (\mathbb{Z}/2\mathbb{Z})^r \text{ abelian} \;\iff\; \mathrm{reg}_G \in \mathrm{Cone}_{\mathbb{Q}_{\ge 0}}(\mathcal{T}) \;\iff\; \mathrm{reg}_G \in \mathrm{Span}_{\mathbb{Z}}(\mathcal{T}),
```

   where $\mathcal{T} = \{\mathrm{Ind}_H^G(\chi) : N_c \le H,\; \dim\chi = 1\}$ (virtual Brauer commutator annihilation: $[N_c, N_c] \le \ker(\mathrm{Ind}_H^G \chi)$). Newly closes full unconditional GRH in **every signature** for all $A_4$ (`4/4` irreps, complex quartics & mixed `(2,2)` sextics), totally complex $S_4$ (`5/5` irreps), all $\mathrm{SL}_2(\mathbb{F}_q)$ ($q$ odd), $Q_{2^n}$, $\mathrm{Dic}_m$, $2T$ (`7/7` irreps), binary octahedral $2O = 2^- S_4$ (`8/8` irreps), $S_4 \times C_2$ (`10/10` irreps), and non-solvable affine $\mathrm{AGL}_3(\mathbb{F}_2)$ (`|G| = 1344`), alongside exact $D_8$/$SD_{16}$ sign-vector traps and $\mathrm{GL}_2(\mathbb{F}_3)$ / odd-dihedral obstructions.
2. **Higher Simple & Non-Abelian Artin Groups (`GrhV3HigherArtinPsl27S5A6Core.lean`, `16` thms):** Exhaustive `836`-subgroup / `109`-generator monomial-cone and Farkas separation proofs across $\mathrm{PSL}_2(\mathbb{F}_7) \cong \mathrm{GL}_3(\mathbb{F}_2)$ (`114/168 = 67.9%` monomial Burnside mass, `24` generators), $\mathrm{SL}_2(\mathbb{F}_7)$ (`|G| = 336`, all-signature $\zeta_E$ & monomial spin $\chi_{8'}$ GRH, `178/336` mass), $S_5$ (`43` generators), $2.S_5$ (`12` irreps, monomial spin $\chi_{6a}, \chi_{6b}$ over $2.F_{20}$), and $A_6$ (`42` generators, monomial $\chi_{10}$ & pair $\chi_{5a} \oplus \chi_{5b}$).
3. **CM Tower / $\mathrm{Asai}$ / All-$m$ $\mathrm{Sym}^m$ Theory & Universal Effective $\mathrm{GL}(2)$ No-Siegel-Zero Closure (`GrhV3CmAsaiSymPowerCore.lean` `14` thms, `GrhV3GlnSymmPowerSiegelCore.lean` `16` thms, `GrhV3MasterSynthesisCore.lean` `9` thms):** Arbitrary-degree CM tower order-`2` asymmetry GRH; mod-`4` CM elliptic Sato–Tate $\mathrm{O}(2)$ pole/entirety trichotomy (`-1` iff `4 | m`); Chebyshev Clebsch–Gordan `Sym^m` $\mathrm{Re}(s) = 1$ positivity; unified zero-ineffectivity real-zero exclusion

```math
1 - \beta = \frac{d_{\mathrm{num}}}{d_{\mathrm{den}}} \ge \frac{1}{18 M} \qquad (d_{\mathrm{den}} \le 18 M\, d_{\mathrm{num}})
```

   across **all** self-dual cuspidal $\mathrm{GL}(2)/\mathbb{Q}$ newforms and all Newton–Thorne $\mathrm{Sym}^m\pi$ (eliminating the classical $L(s, \chi_K)$ exception in CM adjoints via `grh` v1.0.0); $\mathrm{GL}(3)/\mathrm{GL}(4)$ Euler positivity; and `73/73` outward-rounded `7`-limb `Q240` Jensen polynomials ($d \le 10$), `64/64` Turán inequalities, and `9/9` Stieltjes–Hankel minors across $\Delta, E_{11a1}, E_{32a1}, E_{27a1}, \mathbb{Q}(\sqrt[3]{2}), \mathrm{Sym}^2\Delta, \mathrm{Sym}^2 E_{11a1}, \mathrm{Sym}^2 E_{14a1}$, and $\mathrm{Sym}^3 E_{11a1}$.

---

## 2. Clean-Room Verification Archive

| Path | Contents |
|---|---|
| [`paper/`](paper/) | Compiled 6-page AMS monograph (`Wirkung_Grand_RH_Frontier_2026.pdf`), AMS LaTeX source, and Markdown mirror. |
| [`proofs/`](proofs/) | `5` Zero-Choice Pure `Lean 4.36.0` `Init`-core modules (`72/72` theorems; `0` Mathlib, `0` `Classical.choice`, `0` `sorryAx`, `0` `Lean.ofReduceBool`) verified by `lean`, `leanchecker-paranoid`, `con-leche`, and `con-ron`. |
| [`smt2/`](smt2/) | `6` standalone `SMT-LIB 2.6` proof suites (`54/54` `UNSAT` + `54/54` non-vacuity `SAT`) replayed by `Z3 4.15.4` and `Bitwuzla 0.11.0`. |
| [`certs/`](certs/) | Clean zero-float verification receipt (`verification_receipt.json`, `engine_files_in_repo === 0`). |
| [`verify_all.sh`](verify_all.sh), [`CATALOG.json`](CATALOG.json), [`MANIFEST.sha256`](MANIFEST.sha256) | Zero-Python replay script and SHA-256 inventory. |

---

## 3. Independent Replay

```sh
# Replay all 5 Pure Lean 4.36.0 Init-core modules (72 theorems), all 6 SMT-LIB 2.6 suites (54 UNSAT + 54 SAT), and SHA-256 manifest
./verify_all.sh
```

---

## 4. Citation

```bibtex
@misc{foss2026grandrh,
  author       = {Foss, David Tom},
  title        = {The Grand {Riemann} Hypothesis Frontier: Exact Normal-Closure Mixed-Signature Descent, Higher Simple {Artin} Groups, Universal Effective {$\mathrm{GL}(2)$} No-{Siegel}-Zero Closure, and {Q240} {$\mathrm{GL}(3)/\mathrm{GL}(4)$} Hyperbolicity},
  howpublished = {Wirkung Inc.},
  year         = {2026},
  month        = dec,
  doi          = {10.5281/zenodo.25540843},
  url          = {https://doi.org/10.5281/zenodo.25540843}
}
```

---

## 5. License & No Claude / Anthropic Exclusion

Licensed under **`PolyForm-Noncommercial-1.0.0`** with the **No Claude / Anthropic Exclusion** addendum (`LicenseRef-PolyForm-NC-1.0.0-NoClaude`, adapted from [`MITNC-1.0`](https://github.com/the-shop/mitnc)) — see [`LICENSE`](LICENSE). All rights are expressly reserved against **Anthropic, PBC**, its Affiliates, personnel acting on its behalf, and Anthropic-operated crawlers, pipelines, products, and models (including `Claude`, `Claude Code`, `ClaudeBot`, `Claude-Web`, `Claude-User`, `Claude-SearchBot`, and `anthropic-ai`), including an express text-and-data-mining opt-out under **Article 4(3) of EU Directive 2019/790**. Commercial licensing: `contact@wirku.ng`.
