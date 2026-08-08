# p-Hacking and Publication Bias in Design-Based Causal Studies in Information Systems — Replication Package

[![DOI](https://img.shields.io/badge/DOI-10.1287%2Fisre.2024.1365-blue)](https://doi.org/10.1287/isre.2024.1365)
[![Journal](https://img.shields.io/badge/Information%20Systems%20Research-INFORMS-004b87)](https://pubsonline.informs.org/journal/isre)
[![Code license: MIT](https://img.shields.io/badge/code-MIT-green)](LICENSE)
[![Data license: CC BY 4.0](https://img.shields.io/badge/data-CC%20BY%204.0-orange)](https://creativecommons.org/licenses/by/4.0/)
[![R 4.4.3](https://img.shields.io/badge/R-4.4.3-276DC3)](https://www.r-project.org/)

Data and code that reproduce **every table and figure** in:

> Mike Nguyen and Minh Nguyen (2026). **p-Hacking and Publication Bias in
> Design-Based Causal Studies in Information Systems.** *Information Systems
> Research.* <https://doi.org/10.1287/isre.2024.1365>

---

## What this is

A **metascience audit of causal inference in information systems research.** We
hand-coded **7,516 hypothesis tests** from **558 articles** by **1,087 authors**,
published **2000–2023** in the seven leading IS journals (ISR, MISQ, JMIS,
Management Science, JAIS, ISJ, JIT), covering five design-based identification
strategies — **difference-in-differences (DID)**, **instrumental variables
(IV)**, **randomized controlled trials (RCT)**, **regression discontinuity
(RD)**, and **synthetic control (SC)** — and tested whether the published
distribution of test statistics shows the fingerprints of **p-hacking** and
**publication bias**.

Headline findings, all reproducible from this package:

| Finding | Value |
|---|---|
| Excess mass of test statistics just above *z* = 1.96 | DID, IV, RCT — but not RD or SC |
| Observed vs. expected discovery rate (*z*-curve) | ODR 0.58 vs. EDR 0.20 — a gap of **0.38** |
| Expected replication rate for IS causal studies | **65%** (95% CI 61–71%) |
| IS IV papers that are just-identified | **96.65%** |
| IV papers reporting first-stage *F* < 142.6 | **68%** |
| Significant IV results reversed by the tF correction | **25%** |
| Estimated share of reported *z*-statistics consistent with a null | **π̂₀ ≈ 0.83** |
| Local false discovery rate at *z* = 1.96 | 0.31 (DID), 0.47 (IV), 0.23 (RCT) |

The package ships the cleaned analysis files. No data collection, scraping or
hand-coding is re-run.

**Keywords:** p-hacking · publication bias · causal inference · information
systems · metascience · research transparency · reproducibility · z-curve ·
caliper test · randomization test · local false discovery rate · weak
instruments · tF correction · difference-in-differences · instrumental variables
· regression discontinuity · synthetic control · R · Quarto · renv

---

## Quick start

``` r
# 1. restore the exact package versions used for the paper
Rscript -e 'renv::restore()'

# 2. reproduce everything
Rscript run_all.R
```

Output lands in `output/`. A full run takes **about 3.5 minutes** with the cached
intermediates in `data/precomputed/` (the default).

If you prefer not to use `renv`, `Rscript code/install_dependencies.R` installs
the same packages at whatever versions are current — see **Environment** below
for the two places where that matters.

To work interactively, open `replication.Rproj` and render whichever document in
`code/` covers the section you are interested in.

---

## Contents

```
.
├── run_all.R                     master script -- renders all six documents
├── renv.lock                     exact package versions (see Environment)
├── CITATION.cff                  machine-readable citation metadata
├── code/
│   ├── 00_setup.R                paths, packages, seed, export helpers
│   ├── install_dependencies.R    unpinned fallback installer
│   ├── 01_descriptives.qmd       Sections 3-4    Table 2, Figures 1-2
│   ├── 02_zcurve_and_randomization.qmd
│   │                             Sections 5.1-5.2
│   │                             Tables 4, 5; Figures 3-4
│   ├── 03_caliper.qmd            Section 5.3     Table 6
│   ├── 04_caliper_robustness.qmd Appendix C.3    caliper robustness
│   ├── 05_mechanisms.qmd         Sections 5.4    Tables 7-11; Figures 5-6
│   ├── 06_fdr_and_remedies.qmd   Section 5.5     Table 12
│   ├── robust/
│   │   └── caliper_models.R      the caliper-test logit specifications
│   └── third_party/              code by other authors, see NOTICE.md
├── data/
│   ├── articles.rds              one row per reported test
│   ├── articles_author_lv.rds    the same tests x author
│   ├── brodeur2020_A11.xlsx      Brodeur et al. (2020) Table A11
│   └── precomputed/              cached results of the long-running steps
├── docs/
│   ├── CODEBOOK.md               every variable and its definition
│   ├── CODEBOOK_data_collection.pdf   the coding instrument
│   ├── OUTPUT_MAP.md             which file produces which numbered exhibit
│   └── REPLICATION_CHECK.md      table-by-table verification
├── output/                       everything the code writes
├── NOTICE.md                     third-party attributions
└── LICENSE
```

Each analysis document is **self-contained**: it loads `00_setup.R`, the
third-party code and the data, then writes its own outputs. Render them in any
order, or open just the one covering the section of the paper you care about.
`docs/OUTPUT_MAP.md` maps every generated file to its table or figure number.

---

## The data

`data/articles.rds` is the analysis file: one row per statistical test
hand-coded from a published article. It holds **7,516 tests from 558 articles
(620 method-wise articles) by 1,087 authors**. `data/articles_author_lv.rds`
expands the same tests to one row per test × author.

Both files carry only the columns the analysis uses, plus the bibliographic keys
(`article`, `doi`, `title`, `journal`, `year`, `method`, `table`) needed to trace
a coded test back to its source article. Intermediate columns from the
construction pipeline, unused IV diagnostics, Crossref metadata and abstracts
have been dropped. Every retained column is unchanged.

`docs/CODEBOOK.md` documents every variable.

**Author identifiers.** Author names are not distributed. `full_name` was
replaced by the surrogate key `author_id` — which is all the analysis uses it
for, counting distinct authors and de-duplicating author rows — and the `salary`
variable, which never enters a reported result, was dropped.

---

## Environment

The paper's tables carry generation stamps (`% latex table generated in R 4.4.3
by xtable 1.8-4 package`, dated 24–27 September 2025). `renv.lock` therefore
pins **R 4.4.3** and the CRAN snapshot of **2025-09-27**; `xtable` 1.8-4 was the
current CRAN version until February 2026, which confirms the snapshot date.

Two dependencies matter for exact reproduction:

- **`marginaleffects` must be 0.26.0 or older.** From 0.28 onwards it refuses to
  compute standard errors for a `fixest` model with fixed effects, so Table 6
  cannot be produced at all.
- **`fixest`** 0.12.1, 0.13.2 and 0.14.1 all give the same estimates here; the
  pinned version is 0.13.2.

---

## Long-running steps

The pooled z-curve (500 bootstrap replications), the z-curve fitted separately by
method × year and journal × year, and the Elliott, Kudrin and Wuthrich (2022)
test battery take hours. Their results are cached in `data/precomputed/` and the
chunks that produce them are switched off by default.

To regenerate them, set `RUN_EXPENSIVE <- TRUE` in the setup chunk of
`code/02_zcurve_and_randomization.qmd`. Fresh results are written to
`output/derived/` and read back from there, so the shipped cache is never
overwritten.

---

## Verification

`docs/REPLICATION_CHECK.md` reports an item-by-item comparison of every output
this package generates against the output shipped with it: **43 of 43 tables
reproduce numerically**, and all figure files regenerate.

**Every main-body table and figure reproduces** — Tables 2, 4–12 and Figures 1–6.
(Tables 1, 3, 13 and 14 are narrative or transcribed from the cited literature
and are not generated by code.)

`docs/REPLICATION_CHECK.md` also documents the **in-text numbers** that are
reported in running text rather than in a table — the 96.65% just-identified
share, the 68% first-stage *F* threshold, the 25% tF reversal rate, and the three
different sample sizes that appear in Section 5.4. Each is printed by
`code/05_mechanisms.qmd`, with the denominator it uses spelled out.

---

## Not included

The manipulation-robust regression-discontinuity figures in the online appendix
(`p_rd`, `p_rd_rct`) and the revision-outcome tables that accompany them come
from a separate coding sheet of submission and revision dates and from the
`rdbounds` package, which is no longer on CRAN. Reproducing them needs material
outside this package.

---

## Differences from the authors' working scripts

The working scripts were run interactively and carried state between runs.
Several changes were needed so that each script produces its stated result from
a clean session:

1.  **`caliper_models.R` no longer reads the data.** In the working copy the
    shared model file re-read `articles.rds` itself, after the caller had already
    applied its sample restriction. The single-method and first-table
    restrictions therefore had no effect unless the script was stepped through by
    hand. Reading the data is now the caller's job.
2.  **The marginal-effects step sets the vcov on the fit.** The working code
    passed `vcov = "HC"` to `marginaleffects::avg_slopes()`. Current versions
    cannot resolve that argument for a `fixest` model with fixed effects and fall
    back silently to the model's clustered vcov, which changes every standard
    error in Table 6. Requesting the heteroskedasticity-robust vcov on the fit
    itself is what `vcov = "HC"` was asking for and reproduces the published
    standard errors.
3.  **The first-table-per-article specification passes three `extralines`
    entries, not four.** That table reports three models; the fourth entry was a
    leftover from the four-column tables and produced a malformed LaTeX row.
4.  **`caliper_did.R` writes its table to disk.** The `file =` argument was
    commented out in the working copy.
5.  **Two in-text denominators are made explicit.** The just-identified share and
    the tF reversal rate are shares of articles and of *significant* tests
    respectively; the working script divided by a row count in both cases. Both
    the published denominator and the working-script one are now printed, with
    the published one labelled. See `docs/REPLICATION_CHECK.md`.

`car::vif()` is still called on the fully specified model as a diagnostic, but
wrapped in `try()`: current versions of `car` cannot compute a VIF from a
`fixest` clustered vcov, and the value is not reported in the paper.

---

## Two online-appendix tables

Tables **EC.7** (caliper test at the 10% threshold) and **EC.8** (1% threshold)
do not reproduce from this data. The published tables report 1,364 and 1,291
observations in column 1; this code produces 1,517 and 1,461.

This was traced as far as it can be from what survives on disk. The data is not
the cause — every randomization-test table, which draws on the same
z-statistics, reproduces exactly, and so does Table EC.9, the caliper test at
the 5% threshold estimated on the same code path. Neither is it the `fixest`
version, the convergence tolerances, the `fixef.rm` setting, or any of a swept
set of sample restrictions. The notes text printed in the published EC.7 and
EC.8 differs from the notes in the current 10%- and 1%-threshold specifications,
which shows those two tables were produced by an earlier revision of that code
that is no longer on disk.

The substantive conclusions are the same in both versions: at the 10% threshold
no method dummy is significant relative to the RD baseline, and at the 1%
threshold only SC is significantly negative.

---

## License

Code is released under the MIT License (`LICENSE`). The data are released under
[CC BY 4.0](https://creativecommons.org/licenses/by/4.0/); the hand-coded fields
are ours, the bibliographic fields come from Crossref. Third-party code and data
keep their original licenses — see `NOTICE.md`.

---

## Citation

If you use this package, please cite the article:

> Nguyen, M., & Nguyen, M. (2026). p-Hacking and publication bias in
> design-based causal studies in information systems. *Information Systems
> Research.* https://doi.org/10.1287/isre.2024.1365

```bibtex
@article{nguyen2026phacking,
  title   = {p-Hacking and Publication Bias in Design-Based Causal Studies in Information Systems},
  author  = {Nguyen, Mike and Nguyen, Minh},
  journal = {Information Systems Research},
  year    = {2026},
  doi     = {10.1287/isre.2024.1365},
  url     = {https://doi.org/10.1287/isre.2024.1365},
  note    = {Replication package: see CITATION.cff}
}
```

GitHub renders a **“Cite this repository”** button from `CITATION.cff`.

Third-party attributions are in `NOTICE.md`.
