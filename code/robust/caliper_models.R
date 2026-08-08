## ---------------------------------------------------------------------------
## caliper_models.R -- the four caliper-test logit specifications
##
## This file is sourced by every caliper_*.R script. It expects two objects to
## already exist in the calling environment:
##
##   articles  : the test-level data frame to estimate on (possibly a subset)
##   threshold : the z-value the caliper window is centred on
##
## It leaves behind res_1, res_2_wo_fe, res_2, res_3, the two window half-widths
## (delta_probit_1, delta_probit_2), the baseline-method significance rates
## (RD_sig_rate_5, RD_sig_rate_3) and the etable label dictionary `dict`.
##
## NOTE ON THE ORIGINAL CODE: in the authors' working scripts this file also
## re-read articles.rds from disk. That meant the sample restrictions in
## caliper_exclude_multi_method.R and caliper_first_res.R -- which are applied
## after the source() call -- had no effect on the fitted models unless the
## script was stepped through by hand. Reading the data is now the caller's
## job, so each script estimates on the sample its title claims.
## ---------------------------------------------------------------------------

stopifnot(exists("articles"), exists("threshold"))

setFixest_fml(..ctrl = ~ method,
              ..ctrl_fe = ~ journal + year)

dict <- c(
  "sig" = "Significant",
  "methodDID" = "DID", "methodIV" = "IV", "methodSC" = "SC", "methodRCT" = "RCT",
  "article" = "Article",
  "year" = "Year",
  "was_editor" = "Editor",
  "journal" = "Journal",
  "exp" = "Experience",
  "female_share" = "Female",
  "log(obs)" = "Log(Obs)",
  "top_current_school" = "Top Current School",
  "top_grad_school" = "Top PhD School",
  "solo_authored" = "Solo"
)

## ---- Wide window: threshold +/- 0.5 -----------------------------------------
delta_probit_1 <- 0.5

test <- articles |>
  filter(z_stat < threshold + delta_probit_1 &
           z_stat > threshold - delta_probit_1) |>
  mutate(sig = if_else(z_stat >= threshold, 1, 0)) |>
  mutate(method = relevel(as.factor(method), "RD"))

RD_sig_rate_5 <- test |> filter(method == "RD") |> pull(sig) |> mean() |> round(2)

res_1 <- feglm(
  sig ~ ..ctrl + log(obs)
  | was_editor + ..ctrl_fe,
  weights = ~ weight_art,
  family  = binomial(link = "logit"),
  vcov    = ~ article,
  data    = test
)

res_2_wo_fe <- feglm(
  sig ~
    exp +
    # female_share +
    top_current_school +
    top_grad_school +
    solo_authored +
    log(obs) +
    ..ctrl
  | was_editor + ..ctrl_fe,
  weights = ~ weight_art,
  family  = binomial(link = "logit"),
  vcov    = ~ article,
  data    = test
)

res_2 <- feglm(
  sig ~
    exp +
    female_share +
    top_current_school +
    top_grad_school +
    solo_authored +
    log(obs) +
    ..ctrl
  | was_editor + ..ctrl_fe,
  weights = ~ weight_art,
  family  = binomial(link = "logit"),
  vcov    = ~ article,
  data    = test
)

## ---- Narrow window: threshold +/- 0.35 --------------------------------------
delta_probit_2 <- 0.35

test <- articles |>
  filter(z_stat < threshold + delta_probit_2 &
           z_stat > threshold - delta_probit_2) |>
  mutate(sig = if_else(z_stat >= threshold, 1, 0)) |>
  mutate(method = relevel(as.factor(method), "RD"))

RD_sig_rate_3 <- test |> filter(method == "RD") |> pull(sig) |> mean() |> round(2)

res_3 <- feglm(
  sig ~
    exp +
    female_share +
    top_current_school +
    top_grad_school +
    solo_authored +
    log(obs) +
    ..ctrl
  | was_editor + ..ctrl_fe,
  weights = ~ weight_art,
  family  = binomial(link = "logit"),
  vcov    = ~ article,
  data    = test
)

## Multicollinearity diagnostic for the fully specified model. Not reported in
## the paper, and car::vif() cannot handle a fixest vcov object in every version
## combination, so a failure here is not fatal.
try(print(car::vif(res_2)), silent = TRUE)
