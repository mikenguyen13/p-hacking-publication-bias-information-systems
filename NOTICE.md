# Third-party code and data

This package redistributes code and data written by others. Each file keeps its
original author header. If you use any of it, cite the original source.

## `code/third_party/pcurve_app.R`

The p-curve app, version 4.052 (2017-03-17), written by Uri Simonsohn. Obtained
from <http://p-curve.com/app4/>. Used unmodified to produce the p-curve figures
and the binomial / Stouffer tests.

> Simonsohn, U., Nelson, L. D., & Simmons, J. P. (2014). P-curve: A key to the
> file-drawer. *Journal of Experimental Psychology: General*, 143(2), 534-547.

## `code/third_party/elliott_tests.R`

Test suite from the replication package for "Detecting p-hacking", by Graham
Elliott, Nikolay Kudrin and Kaspar Wuthrich. Used unmodified; provides the
binomial, discontinuity, LCM, Cox-Shi and Fisher tests. The authors distribute
it "as is" without warranty.

> Elliott, G., Kudrin, N., & Wuthrich, K. (2022). Detecting p-hacking.
> *Econometrica*, 90(2), 887-906.

## `data/brodeur2020_A11.xlsx`

Appendix Table A11 from Brodeur, Cook and Heyes (2020), transcribed for the
cross-discipline comparison in the paper.

> Brodeur, A., Cook, N., & Heyes, A. (2020). Methods matter: p-hacking and
> publication bias in causal analysis in economics. *American Economic Review*,
> 110(11), 3634-3660.

## Helper functions

`ama_theme()`, `nice_tab()`, `export_tab()` and `export_fig()` in
`code/00_setup.R` are inlined from the authors' own `causalverse` package
(<https://github.com/mikenguyen13/causalverse>) so that this package installs
entirely from CRAN and Bioconductor. `export_tab()` and `export_fig()` drop the
date-stamped `archive/` copies the originals wrote, which makes repeated runs
byte-comparable; behaviour is otherwise identical.

## Licensing

Code in this package is released under the MIT License (`LICENSE`). The data are
released under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/); the
hand-coded fields are ours, the bibliographic fields come from Crossref.
Third-party code and data listed above keep their original licenses.
