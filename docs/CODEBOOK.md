# Codebook

Two analysis files ship with this package. Both are R serialised data frames (`readRDS`).

- **`data/articles.rds`** -- one row per statistical test hand-coded from a published article. Author characteristics are aggregated to the article level.
- **`data/articles_author_lv.rds`** -- the same tests expanded to one row per test x author, carrying that author's individual characteristics.

Sample: causal-inference tests (DID, IV, RCT, RD, SC) reported in articles published 2000-2023 in ISR, MISQ, JMIS, MS, JAIS, ISJ and JIT.

`docs/CODEBOOK_data_collection.pdf` is the instrument the research assistants used when reading each article; it defines the hand-coded fields (`t`, `mu`, `sd`, `p-value`, `side`, `obs`, `table`, `event_study_graph` and the IV diagnostics) in more detail.

## Scope of the files

Both files carry only the columns the replication code reads, plus the bibliographic keys (`article`, `doi`, `title`, `journal`, `journal_full`, `year`, `method`, `table`) a replicator needs to trace a coded test back to its source article. Intermediate counts from the construction pipeline, unused IV diagnostics, Crossref metadata and abstracts have been dropped. Every retained column is unchanged from the analysis file the paper was produced from.

## Privacy

Author names and the salary variable are **not** distributed. `full_name` was replaced by the surrogate key `author_id`, which is all the analysis uses it for (counting distinct authors and de-duplicating author rows); `salary` was collected but never enters any reported result. Every number in the paper reproduces from the files as shipped.

## Variables

### `articles.rds` (7,516 rows x 50 columns)

| Variable | Type | Description |
|-------------------|-------------------|-------------------|
| `method` | character | Identification method of the test: DID, IV, RCT, RD, SC. |
| `article` | character | Article key (first author + year + title word); unique per published paper. |
| `table` | character | Table number in the published article that the test was taken from. |
| `t` | numeric | t- or z-statistic as reported by the authors of the source article. |
| `mu` | numeric | Point estimate as reported. |
| `sd` | numeric | Standard error as reported. |
| `p-value` | numeric | p-value as reported. |
| `star05` | factor | 1 if the coefficient carries a significance star at the 5% level. |
| `side` | numeric | 1 for a one-sided test, 2 for a two-sided test. |
| `obs` | numeric | Number of observations in the reported regression. |
| `event_study_graph` | numeric | 1 if the DID article reports an event-study/pre-trend graph. |
| `fstat_iv (1st stage)` | character | First-stage F-statistic as reported. |
| `fstat_iv_table` | logical | Table the first-stage F-statistic was taken from. |
| `Kleibergen-Paap rk Wald F` | numeric | Reported Kleibergen-Paap rk Wald F-statistic. |
| `just-identified (1)` | logical | 1 if the IV specification is just identified. |
| `Anderson and Rubin (1949)` | logical | 1 if the article reports Anderson-Rubin inference. |
| `doi` | character | Digital Object Identifier of the published article. |
| `year` | numeric | Publication year (2000-2023). |
| `journal` | character | Journal abbreviation: ISR, MISQ, JMIS, MS, JAIS, ISJ, JIT. |
| `journal_full` | character | Full journal name. |
| `published` | character | Publication date (Crossref). |
| `title` | character | Article title (Crossref). |
| `num_authors` | numeric | Number of authors on the article. |
| `num_funders` | numeric | Number of funders acknowledged (0 if none). |
| `solo_authored` | numeric | 1 if the article has a single author. |
| `z_stat` | numeric | Absolute z-statistic. Taken from the reported t; if missing, inverted from the (one-sided-adjusted) p-value; if still missing, computed as mu/sd. Rounded to 4 digits. |
| `adjusted_p_value` | numeric | One-sided p-value: the reported p-value halved when side == 2. |
| `best_topic_abstract` | character | Highest-probability LDA topic fitted on abstracts. |
| `best_topic_full` | character | Highest-probability LDA topic fitted on full texts. |
| `reporting` | character | Which quantity the test was recovered from: tval, coef, pval, or ci. |
| `weight_art` | numeric | 1 / test_in_article. Primary analysis weight: each article-method contributes equally. |
| `weight_art_tab` | numeric | 1 / test_in_tab. |
| `weight_tab` | numeric | 1 / (test_in_tab \* tab_in_article). |
| `full` | integer | Share of authors who were full professors at publication. |
| `assistant` | integer | Share of authors who were assistant professors at publication. |
| `associate` | integer | Share of authors who were associate professors at publication. |
| `phd_student` | integer | Share of authors who were doctoral students at publication. |
| `mean_year_in_phd` | numeric | Mean number of years the authors spent in their PhD programme. |
| `female_share` | numeric | Share of the author team coded female. |
| `was_editor` | numeric | 1 if any author held an editorial position at MISQ, ISR, MS or JMIS. |
| `exp` | numeric | Mean author experience: publication year minus (PhD year - years in PhD programme). |
| `top_current_school` | numeric | Share of authors then employed at a top-100 university. |
| `top_grad_school` | numeric | Share of authors with a PhD from a top-100 programme. |
| `top_first_placement` | numeric | Share of authors whose first placement was at a top-100 university. |
| `top_current_school_20` | numeric | As top_current_school, top-20 cut-off. |
| `top_grad_school_20` | numeric | As top_grad_school, top-20 cut-off. |
| `public` | numeric | Share of authors at public institutions. |
| `China` | numeric | Share of authors based in China. |
| `Other` | numeric | Share of authors based elsewhere. |
| `USA` | numeric | Share of authors based in the United States. |

### `articles_author_lv.rds` (24,175 rows x 43 columns)

| Variable | Type | Description |
|-------------------|-------------------|-------------------|
| `method` | character | Identification method of the test: DID, IV, RCT, RD, SC. |
| `article` | character | Article key (first author + year + title word); unique per published paper. |
| `table` | character | Table number in the published article that the test was taken from. |
| `t` | numeric | t- or z-statistic as reported by the authors of the source article. |
| `mu` | numeric | Point estimate as reported. |
| `sd` | numeric | Standard error as reported. |
| `p-value` | numeric | p-value as reported. |
| `star05` | factor | 1 if the coefficient carries a significance star at the 5% level. |
| `side` | numeric | 1 for a one-sided test, 2 for a two-sided test. |
| `obs` | numeric | Number of observations in the reported regression. |
| `event_study_graph` | numeric | 1 if the DID article reports an event-study/pre-trend graph. |
| `fstat_iv (1st stage)` | character | First-stage F-statistic as reported. |
| `fstat_iv_table` | logical | Table the first-stage F-statistic was taken from. |
| `Kleibergen-Paap rk Wald F` | numeric | Reported Kleibergen-Paap rk Wald F-statistic. |
| `just-identified (1)` | logical | 1 if the IV specification is just identified. |
| `Anderson and Rubin (1949)` | logical | 1 if the article reports Anderson-Rubin inference. |
| `doi` | character | Digital Object Identifier of the published article. |
| `year` | numeric | Publication year (2000-2023). |
| `journal` | character | Journal abbreviation: ISR, MISQ, JMIS, MS, JAIS, ISJ, JIT. |
| `journal_full` | character | Full journal name. |
| `published` | character | Publication date (Crossref). |
| `title` | character | Article title (Crossref). |
| `num_authors` | numeric | Number of authors on the article. |
| `num_funders` | numeric | Number of funders acknowledged (0 if none). |
| `solo_authored` | numeric | 1 if the article has a single author. |
| `z_stat` | numeric | Absolute z-statistic. Taken from the reported t; if missing, inverted from the (one-sided-adjusted) p-value; if still missing, computed as mu/sd. Rounded to 4 digits. |
| `adjusted_p_value` | numeric | One-sided p-value: the reported p-value halved when side == 2. |
| `best_topic_abstract` | character | Highest-probability LDA topic fitted on abstracts. |
| `best_topic_full` | character | Highest-probability LDA topic fitted on full texts. |
| `reporting` | character | Which quantity the test was recovered from: tval, coef, pval, or ci. |
| `weight_art` | numeric | 1 / test_in_article. Primary analysis weight: each article-method contributes equally. |
| `weight_art_tab` | numeric | 1 / test_in_tab. |
| `weight_tab` | numeric | 1 / (test_in_tab \* tab_in_article). |
| `author_id` | character | Surrogate author identifier (A0001...). Replaces the author's name, which is not distributed with this package. Stable across rows and files. |
| `was_editor` | numeric | 1 if any author held an editorial position at MISQ, ISR, MS or JMIS. |
| `female` | numeric | 1 if the author is coded female. |
| `top_grad_school` | numeric | Share of authors with a PhD from a top-100 programme. |
| `top_grad_school_20` | numeric | As top_grad_school, top-20 cut-off. |
| `top_first_placement` | numeric | Share of authors whose first placement was at a top-100 university. |
| `top_current_school` | numeric | Share of authors then employed at a top-100 university. |
| `top_current_school_20` | numeric | As top_current_school, top-20 cut-off. |
| `exp` | numeric | Mean author experience: publication year minus (PhD year - years in PhD programme). |
| `public` | numeric | Share of authors at public institutions. |
