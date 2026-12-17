<!-- badges: start -->
[![R-CMD-check](https://github.com/MathOpenTools/OEIS.R/actions/workflows/R-CMD-check.yml/badge.svg?branch=main)](https://github.com/MathOpenTools/OEIS.R/actions/workflows/R-CMD-check.yml)
[![test-coverage](https://github.com/MathOpenTools/OEIS.R/actions/workflows/test-coverage.yml/badge.svg?branch=main)](https://github.com/MathOpenTools/OEIS.R/actions/workflows/test-coverage.yml)
[![pkgdown](https://github.com/MathOpenTools/OEIS.R/actions/workflows/pkgdown.yml/badge.svg?branch=main)](https://mathopentools.github.io/OEIS.R/)
[![codecov](https://codecov.io/gh/MathOpenTools/OEIS.R/branch/main/graph/badge.svg)](https://codecov.io/gh/MathOpenTools/OEIS.R)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](https://opensource.org/licenses/MIT)
[![GitHub stars](https://img.shields.io/github/stars/MathOpenTools/OEIS.R?style=social)](https://github.com/MathOpenTools/OEIS.R/stargazers)
<!-- badges: end -->

# OEIS.R

<img src="https://raw.githubusercontent.com/MathOpenTools/OEIS.R/main/sticker/OEIS.R-sticker.png" align="right" height="200" alt="OEIS.R hexagon sticker"/>

**Access sequences from the [On-Line Encyclopedia of Integer Sequences (OEIS)](https://oeis.org/) directly from R**

OEIS is one of the world's most valuable mathematical resources: thousands of
integer sequences with formulas, comments, references, and code. It has
contributed to mathematical discoveries and is cited in over 6000 articles.
**OEIS.R** brings this data to R in a structured way, making it easy to
visualize, analyze, and use in mathematical hypotheses or contributions to OEIS.

Full documentation and function reference: <https://mathopentools.github.io/OEIS.R/>

## Installation

```r
# install.packages("devtools")  # if you don't have it
devtools::install_github("MathOpenTools/OEIS.R")
```

## Quick Start

```r
library(OEIS.R)

# Download the Fibonacci sequence (A000045)
fib <- OEIS_sequence("A000045")

# Basic info
OEIS_description(fib)
OEIS_formula(fib)

# Quick base R plot
plot(fib)
```

## Another example: Sequence A001615

```r
library(ggplot2)

id <- "A001615"
x <- OEIS_sequence(id)

OEIS_ggplot(x) +
  geom_line() +
  geom_point(size = 0.5, color = "green") +
  labs(title = paste("OEIS", id, "-", OEIS_description(x)))
```

![Plot of OEIS sequence A001615, the Dedekind psi function](https://raw.githubusercontent.com/MathOpenTools/OEIS.R/main/img/A001615.png)

## Main Features

Download and parsing of OEIS sequences (terms, description, formula, offset, etc.).
Seamless integration with _ggplot2_ for visualization.
Helper functions:

* _OEIS_description()_
* _OEIS_formula()_
* _OEIS_keywords()_

Respects OEIS terms of use (rate limiting recommended).

## Useful Links

* [Official OEIS website](https://oeis.org/)
* [OEIS Terms of Use](https://oeis.org/OEISTermsOfUse.pdf)
* [Wikipedia: OEIS](https://en.wikipedia.org/wiki/On-Line_Encyclopedia_of_Integer_Sequences)
* [OEIS Foundation](http://oeisf.org/)

## Citation

To cite the **OEIS.R** package itself:

```r
citation("OEIS.R")
```

(GitHub's "Cite this repository" button on this repo's page uses
[`CITATION.cff`](CITATION.cff) and gives the same citation in APA/BibTeX.)

To cite an individual OEIS sequence you've fetched (e.g. in a paper), use
[`OEIS_bibtex()`](https://github.com/MathOpenTools/OEIS.R) instead:

```r
x <- OEIS_sequence("A001615")
print(OEIS_bibtex(x), style = "Bibtex")
```

## Contributing
Contributions are welcome! See [CONTRIBUTING.md](CONTRIBUTING.md) for how to
set up a development environment, run the test suite, and submit pull
requests.

## Author
Enrique Pérez Herrero

* GitHub: [@EnriquePH](https://github.com/EnriquePH)
* LinkedIn: [eph3000](https://www.linkedin.com/in/eph3000)

**Built with [RStudio](https://posit.co/download/rstudio-desktop/)** • Licensed under the [MIT License](LICENSE.md)
