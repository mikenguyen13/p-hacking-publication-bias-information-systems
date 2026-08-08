# Output map: generated file → exhibit in the paper

Every file the code writes, mapped to the table or figure it becomes in *p-Hacking and Publication Bias in Design-Based Causal Studies in Information Systems*, Information Systems Research (2026), [doi:10.1287/isre.2024.1365](https://doi.org/10.1287/isre.2024.1365).

Paths are relative to `output/`.

> Which version of the manuscript. This map is keyed to the published article.

------------------------------------------------------------------------

## Main body — tables

| File | Exhibit | Produced by |
|------------------------|------------------------|------------------------|
| — | Table 1 · Researcher Discretion and Susceptibility by Method | narrative, not generated |
| `build/tables/summary_stat.tex` | Table 2 · Summary Statistics | `01_descriptives.qmd` |
| — | Table 3 · Replication Rates Across Different Fields | transcribed from cited literature |
| `tables/randomization_test/robustness/sampling_uncertainty/random_5.tex` | Table 4 · Randomization Tests (5% Threshold), Sampling Uncertainty | `02_zcurve_and_randomization.qmd` |
| `tables/other_lit.tex` | Table 5 · Randomization Test Comparison Between Disciplines | `02_zcurve_and_randomization.qmd` |
| `tables/marginal_tab.tex` | Table 6 · Caliper Test | `03_caliper.qmd` |
| `tables/method_significance.tex` | Table 7 · Cross-Paper Analysis | `05_mechanisms.qmd` |
| `tables/within_paper_method_summary.tex` | Table 8 · Within-Paper Analysis | `05_mechanisms.qmd` |
| `tables/mixed_results_05.tex` | Table 9 · Mixed Effects Logistic Regression Results | `05_mechanisms.qmd` |
| `tables/fe_model.tex` | Table 10 · Fixed Effects Linear Probability Regression Results | `05_mechanisms.qmd` |
| `tables/diagnostics.tex` | Table 11 · Diagnostics within Each Bin | `05_mechanisms.qmd` |
| `tables/lfdr.tex` | Table 12 · Estimated False Discovery Rates for New Z-Values by Method | `06_fdr_and_remedies.qmd` |
| — | Table 13 · Mapping Empirical Findings to Recommendations | narrative, not generated |
| — | Table 14 · Reporting and Transparency Policies Across Business Disciplines | narrative, not generated |

## Main body — figures

Each `export_fig()` call writes both a `.pdf` and a `.jpg`.

| File | Exhibit | Produced by |
|------------------------|------------------------|------------------------|
| `build/figures/zstat_topjournals.{pdf,jpg}` | Figure 1 · *z*-statistics of All Papers | `01_descriptives.qmd` |
| `build/figures/zstat_bymethod.{pdf,jpg}` | Figure 2 · Distribution of *z*-statistics for Each Method | `01_descriptives.qmd` |
| `figures/zcurve/zcurve_plot_extrap.jpg` | Figure 3 · *z*-statistic Distribution with Extrapolation | `02_zcurve_and_randomization.qmd` |
| `figures/share/share1.96.jpg` | Figure 4 · Share of Tests over Threshold (5%) | `02_zcurve_and_randomization.qmd` |
| `figures/sig_rate_by_method.{pdf,jpg}` | Figure 5 · Distribution of Significance Rates by Method | `05_mechanisms.qmd` |
| `figures/rct_n.{pdf,jpg}` | Figure 6a · RCT *z*-statistics by Sample-size Bin | `05_mechanisms.qmd` |
| `figures/rct_est.{pdf,jpg}` | Figure 6b · Share of Estimates Exceeding Thresholds | `05_mechanisms.qmd` |

------------------------------------------------------------------------

## Online appendix (EC)

> **How these were established.** The published PDF available to us is the main
> text only (pages 1-38 of 97), so the appendix captions could not be read
> directly. The **table** numbers below were derived by taking the Round 2
> appendix captions, applying the two structural changes the published version
> makes -- Round 2 Table EC.12 (single-method caliper) dropped, and Round 2
> Tables EC.13-EC.16 promoted to main-body Tables 7-10, a shift of five after
> EC.11 -- and then checking the result against all nine randomization-table
> cross-references in the published main text. All nine agree, as do the five
> caliper references (EC.7-EC.11) and the author-characteristics pair
> (EC.3, EC.4). Treat the table numbers as verified.
>
> The **figure** numbers are less certain. The same shift accounts for
> Figures EC.4-EC.10, but the published text cites Figures EC.13 and EC.15,
> which is higher than the shift predicts -- figures were evidently inserted
> into the published appendix. Rows below that depend on that region are marked.

| File | Exhibit |
|------------------------------------|------------------------------------|
| `tables/author_lv.tex` | Table EC.3 · Author Characteristics |
| `tables/author_char.tex` | Table EC.4 |
| `tables/regression_logit_164.tex` | Table EC.7 · Caliper test, 10% threshold — see README |
| `tables/regression_logit_258.tex` | Table EC.8 · Caliper test, 1% threshold — see README |
| `tables/regression_logit.tex` | Table EC.9 · Caliper test, 5% threshold |
| `tables/regression_logit_20.tex` | Table EC.10 · Top-20 robustness |
| `tables/regression_probit.tex` | Table EC.11 · Probit |
| `tables/randomization_test/random_5_weight_art.tex` | Table EC.12 · Randomization, weighted, 5% |
| `tables/randomization_test/robustness/random/random_one_5.tex` | Table EC.13 · One test per table, 5% |
| `tables/randomization_test/random_5_did.tex` | Table EC.14 · DID with vs. without event-study graph |
| `tables/randomization_test/random_1.tex` | Table EC.15 · Randomization, 1% |
| `tables/randomization_test/random_10.tex` | Table EC.16 · Randomization, 10% |
| `tables/randomization_test/random_1_weight_art.tex` | Table EC.17 · Randomization, weighted, 1% |
| `tables/randomization_test/random_10_weight_art.tex` | Table EC.18 · Randomization, weighted, 10% |
| `tables/randomization_test/robustness/random/random_one_1.tex` | Table EC.19 · One test per table, 1% |
| `tables/randomization_test/robustness/random/random_one_10.tex` | Table EC.20 · One test per table, 10% |
| `tables/freq_tab_fstat.tex` | First-stage *F* and *t*² at conventional critical values. Main-body Table 7 in Round 2; moved to the appendix, exact EC number not established |
| `figures/zcurve/zcurve_plot.jpg` | Pooled *z*-curve, fitted region only. Figure EC.4 is the *per-method* panel, which comes from the `RUN_EXPENSIVE` loop, not this file |
| `output/pcurve/*` | Figure EC.5 · p-curve |
| `build/figures/p_zstat_weight.{pdf,jpg}` | Figure EC.6 · Weighted *z*-statistics |
| `build/figures/zstat_bymethod_weight.{pdf,jpg}` | Figure EC.8 · Weighted, by method |
| `figures/share/share1.64.jpg` | Figure EC.9 · Share over threshold, 10% |
| `figures/share/share2.58.jpg` | Figure EC.10 · Share over threshold, 1% |
| `figures/fstat/p_iv_adj_main.{pdf,jpg}`, `p_iv_adj_appendix.{pdf,jpg}` | Figure EC.13 · *z*-statistics before and after tF adjustment |
| `build/figures/zstat_did.{pdf,jpg}` | Figure EC.15 · DID with vs. without event-study graph |

------------------------------------------------------------------------

## Generated but not a numbered exhibit

Produced by the code with no numbered table or figure in the published article. Retained because they are cited in running text, or are robustness runs the analysis performed but did not tabulate.

| File | Status |
|------------------------------------|------------------------------------|
| `build/tables/ks.tex`, `build/tables/ks_restrict.tex` | Cited in running text (§4): "corroborated by the Kolmogorov-Smirnov (KS) test" |
| `build/tables/avg_test_per_method.tex` | Not tabulated |
| `build/tables/percent_per_method.tex` | Not tabulated |
| `tables/tier_analysis.tex` | Publication venue analysis; not tabulated |
| `tables/regression_logit_unweighted.tex` | Caliper robustness, not tabulated |
| `tables/regression_logit_first_res.tex` | Caliper robustness, not tabulated |
| `tables/regression_logit_did.tex` | Caliper robustness, not tabulated |
| `tables/regression_logit_one_method.tex` | Caliper test, single-method articles; not cited in the published main text |
| `tables/randomization_test/fstat/random_f.tex` | Randomization test on first-stage *F*; in the Round 2 main body, moved to the appendix |
| `tables/randomization_test/random_5.tex` | Unweighted variant; the weighted table is the reported one |
| `tables/randomization_test/*_weight_art_did.tex` | Weighted DID variants |
| `tables/randomization_test/robustness/sampling_uncertainty/random_1.tex`, `random_10.tex` | 1% and 10% companions to Table 4 |
| `build/figures/year_dist`, `raw_overtime`, `prop_overtime`, `prop_overtime_top`, `zstat_overtime`, `z_stat_bymethod_one`, `z_stat_bymethod_solo` | Descriptive figures, not all tabulated |
| `figures/mean_sample_size`, `figures/fstat/f_stat`, `f_stat_full`, `fstat_zstat` | Descriptive and IV diagnostic figures |
