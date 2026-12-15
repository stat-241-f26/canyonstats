
<!-- README.md is generated from README.Rmd. Please edit that file -->

# (Package Name)

<!-- badges: start -->

<!-- badges: end -->

The goal of (package name) is to provide an approachable introduction R
Studio and statistical methods in biology. It is modeled after Reed’s
Biology 101 course, with the hope of helping students experience a
streamlined transition from using the software JMP to proficiency in R.
It uses simplified functions to perform initial data exploration, as
well as learn how to apply ANOVA and standard deviation functions. Since
the package is inspired by the Reed biology experience, it includes data
collected by Bio 101 students on Stickleback populations and an
Inaturalist-sourced dataset on geese. Plots made using this package can
be personalized with a Reed Canyon inspired color palette, with hex
codes extracted from images of the canyon.

## Installation

You can install the development version of pkgDemo from
[GitHub](https://github.com/) with:

``` r
# install.packages("pak")
pak::pak("stat-241-f26/rPkgGrp1")
```

## Example

This is a basic example using the Anova function, which prompts two
additional functions:

What is special about using `README.Rmd` instead of just `README.md`?
You can include R chunks like so:

``` r
summary(cars)
#>      speed           dist       
#>  Min.   : 4.0   Min.   :  2.00  
#>  1st Qu.:12.0   1st Qu.: 26.00  
#>  Median :15.0   Median : 36.00  
#>  Mean   :15.4   Mean   : 42.98  
#>  3rd Qu.:19.0   3rd Qu.: 56.00  
#>  Max.   :25.0   Max.   :120.00
```

You’ll still need to render `README.Rmd` regularly, to keep `README.md`
up-to-date. `devtools::build_readme()` is handy for this.

You can also embed plots, for example:

<img src="man/figures/README-pressure-1.png" width="100%" />

In that case, don’t forget to commit and push the resulting figure
files, so they display on GitHub and CRAN.

## About the data

Data were collected and made available by [Dr. Kristen
Gorman](https://www.uaf.edu/cfos/people/faculty/detail/kristen-gorman.php)
and the [Palmer Station, Antarctica
LTER](https://pallter.marine.rutgers.edu/), a member of the [Long Term
Ecological Research Network](https://lternet.edu/).

The palmerpenguins package contains two datasets.

``` r
#library(package name)
data(package = 'palmerpenguins')
```

One is called `pop_count`, and is the number of fish (stickleback or
other) observed at each study site in the reed lake and pond.

``` r
#head(pop_count)
```

The second dataset is `mark_recap`, and contains the number of fish
marked, captured, and recaptured at each study site.

``` r
#head(mark_recap)
```
