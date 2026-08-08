# Replication check

Item-by-item comparison of the output this package generates against the output
shipped with it.

## Environment used for this check

| | Value |
|---|---|
| R | 4.5.2 (lockfile pins 4.4.3 — see caveat below) |
| Package library | `renv`, restored from `renv.lock` |
| Packages | 218 / 218 installed, **zero version drift** from the lockfile |
| `fixest` | 0.13.2 (as pinned) |
| `marginaleffects` | 0.26.0 (as pinned; 0.28+ cannot produce Table 5 at all) |
| `qvalue` | 2.38.0, built from source |
| Quarto | 1.8.26 |

**R version caveat.** The lockfile pins R 4.4.3 and this check ran on R 4.5.2.
Every R *package* is at its pinned version; only the interpreter differs. The
two formatting differences recorded below are attributable to that gap.

**Fortran toolchain.** `lfe` (a dependency of `ivDiag`) does not build from
source on macOS ARM without the official gfortran from
<https://mac.r-project.org/tools>. On a machine without it, install `lfe` and
`ivDiag` as binaries instead:

```r
install.packages(c("lfe", "ivDiag"), type = "binary")
```

Do this *before* `renv::restore()`, or re-pin afterwards with
`renv::restore(packages = c("Rcpp", "rlang", "vctrs", "vroom", "lifecycle", "ps", "reactable"))`
— the CRAN binaries pull newer versions of those seven packages than the
lockfile records.

## Tables

**43 of 43 tables reproduce numerically.** No estimate, standard error,
significance marker, observation count, pseudo-R² or information criterion
differs anywhere.

| Result | Count |
|---|---|
| Byte-identical once the `xtable` generation stamp is ignored | 37 |
| Differ in number formatting only | 5 |
| Differ in column padding only | 1 |

The `xtable` stamp (`% latex table generated in R ... by xtable ...`, with a
date) changes on every run by construction and is excluded from all comparisons.

### The six formatting differences

All six are `fixest::etable` outputs.

**Five** — `regression_logit`, `regression_logit_20`,
`regression_logit_unweighted`, `regression_probit`,
`regression_logit_first_res` — differ only in trailing zeros on the
`RD Sig Rate` row:

```
shipped:  RD Sig Rate  & 0.49  & 0.49  & 0.49  & 0.5
current:  RD Sig Rate  & 0.49  & 0.49  & 0.49  & 0.50
```

**One** — `regression_logit_did` — differs only in column width. The row label
`methodDID with Graph` renders as `methodDIDwithGraph`, which narrows the label
column and re-pads every row in the table. All 22 coefficient and
standard-error cells are unchanged, as are Observations (1,724 / 1,720 / 1,288),
Pseudo R² (0.97 / 0.97 / 0.96) and BIC (334.6 / 371.5 / 349.5).

## Figures

47 figure files (`.pdf` and `.jpg`) were compared byte-for-byte: 26 identical,
21 differing. Byte differences in the 21 are expected — PDFs embed a creation
timestamp, and rasterisation depends on the font stack. This check did not
perform a pixel-level comparison.

## In-text numbers reported outside a table or figure

Section 5.4.2 of the paper reports three IV statistics in running text. All
three are printed by `code/05_mechanisms.qmd`; two of them need a denominator
that the original working script did not use, and are documented here.

| Reported in the paper | Value | Where it is printed |
|---|---|---|
| Share of IS IV papers that are just-identified | 96.65% | `05_mechanisms.qmd`, chunk `percentage of just-identified model` |
| Share of IV papers with first-stage `F < 142.6` | 68% | same file, chunk above it (`0.682243`) |
| Share of significant IV tests that lose significance under tF | 25% | `05_mechanisms.qmd`, chunk `tF share of significant tests that flip` |

**96.65% just-identified.** This is a share of *articles*, so the denominator is
the number of distinct IV articles (209), giving 202/209 = 0.9665072. One
article, `belo2016spillovers`, carries both `TRUE` and `FALSE` on
`just-identified (1)` across its rows, so `unique()` on the
`(article, just-identified)` pair returns 210 rows for 209 articles. Dividing by
`nrow()` instead of the distinct-article count gives 202/210 = 96.19%, which is
what the working script printed. Both values are printed, with the published one
labelled.

**25% flipping under tF.** The denominator is the number of *significant*
just-identified IV tests, `sum(df_f_just$z_stat > 1.645)` = 617. The numerator is
the 157 tests whose adjusted statistic falls below the threshold they cleared:
31 + 50 + 76 = 157, and 157/617 = 25.45%. The components reproduce the breakdown
given in the Round 2 manuscript (5%, 8% and 12%) as 5.02%, 8.10% and 12.32%.

`df_f_just_adj_change` has 525 rows rather than 617 because rows with a missing
coefficient or standard error cannot be tF-adjusted, and rows whose adjusted
p-value underflows to zero give `z_stat_adj = Inf` and are dropped. Neither kind
of row can change significance status, so they belong in the denominator but
never in the numerator; dividing by `nrow(df_f_just_adj_change)` gives 29.90%.
Both values are printed.

**The three sample sizes in Section 5.4.** The multi-method analysis has three
different estimation samples, now printed as a table at the top of the
within-paper section:

| Sample | Papers | Specifications |
|---|---|---|
| Descriptive (Tables 7 and 8) | 56 | 1,045 |
| Mixed effects (Table 9) | 55 | 1,031 |
| Paper fixed effects (Table 10) | 48 | 991 |

The paper's sentence "the 56 papers that employ multiple empirical methods,
encompassing 991 individual specifications" pairs the descriptive paper count
with the fixed-effects specification count. The 991 specifications belong to the
48 papers that survive the within-paper-variation restriction; the 56 papers
contribute 1,045 specifications.

## Known non-reproducing tables

Tables **EC.7** and **EC.8** do not match the published manuscript. This is a
pre-existing, documented discrepancy — see the "Two online-appendix tables"
section of `README.md`. The published tables report 1,364 and 1,291 observations
in column 1; this code produces 1,517 and 1,461. Note that both tables *do*
reproduce the output shipped with this package exactly; the gap is between the
package and the manuscript, not within the package.

The substantive conclusions are unchanged in both versions: at the 10% threshold
no method dummy is significant relative to the RD baseline, and at the 1%
threshold only SC is significantly negative.

## Refactor verification

The analysis was reorganised from a single 4,042-line `01_main_analysis.qmd`
(plus a 741-line `.R` script and five near-duplicate caliper scripts) into six
topical Quarto documents, one per section of the paper. Code was moved verbatim:
chunk bodies were never edited, only YAML headers, narrative markdown, and chunk
fences were added.

The refactor was verified by regenerating everything and diffing against a
baseline produced by the pre-refactor code in the same environment:

| | Result |
|---|---|
| Tables identical to baseline | **43 / 43** |
| Tables differing | 0 |
| Tables not regenerated | 0 |
| Figures regenerated | 47 / 47 |

Statement-level preservation was checked separately: 2,582 statements from the
monolith and 523 from `02_descriptives_and_figures.R` all appear in the new
files. The only lines dropped are the five duplicated setup preambles from the
caliper scripts, replaced by one shared setup chunk.

Full pipeline wall-clock: **7.9 minutes** with the cached intermediates.

### Cross-section state exposed by the split

Two objects were defined in one section of the monolith and silently relied on by
another, hundreds or thousands of lines later. Both were invisible while
everything shared one global environment, and both would break anyone trying to
run a section on its own:

| Object | Defined in | Used by |
|---|---|---|
| `thresholds` (and `percents`, `deltas`, `methods`) | randomization tests, line 549 | caliper regressions, ~line 1350 |
| `articles_p` (and `z_to_p`) | p-curve, line 199 | local FDR, ~line 3550 |

Both are now derived once in each document's setup section, which is what makes
the six files independently renderable.

## Bug fixed to make this check possible

`run_all.R` could not complete before this check. Step 3 of 3 failed on every
caliper robustness script with:

```
Error: exists("articles") is not TRUE
```

`run_all.R:58` runs each script in `new.env(parent = globalenv())`, so the
caller's `articles <- load_articles()` is bound in that local environment. The
scripts then called

```r
source(file.path(CODE_DIR, "robust", "caliper_models.R"))
```

which, with `source()`'s default `local = FALSE`, evaluates `caliper_models.R`
in the *global* environment — where `articles` does not exist. The failure is
invisible when the scripts are stepped through interactively, because there the
caller's objects are already global.

Fixed by passing `local = TRUE` in the four scripts that source the shared model
file: `caliper_164.R`, `caliper_258.R`, `caliper_exclude_multi_method.R`,
`caliper_first_res.R`. (`caliper_did.R` defines its own models and was
unaffected.) This is the same class of interactive-state bug the README's
"Differences from the authors' working scripts" section describes; this instance
was missed.

> Those five `caliper_*.R` files no longer exist as separate scripts. They are
> now sections of `code/04_caliper_robustness.qmd`, which sources
> `code/robust/caliper_models.R` from inside a chunk and so does not hit the
> environment problem at all. The paragraph above is kept as a record of what was
> wrong with the pre-refactor scripts.

A `.replication_root` sentinel file was also absent, which made `run_all.R` stop
at line 12 before doing anything. It has been created.
