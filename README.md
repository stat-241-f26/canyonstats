
<!-- README.md is generated from README.Rmd. Please edit that file -->

# canyonstats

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

``` r
library(canyonstats)
  
EasyAnova(Number_of_Fish, Location, pop_count)
#> Confused about something? You can run the function
#> 
#> HowToAnova()
#> 
#> This function will print an explaination of how to use the code.
#> If you want to know more about how an ANOVA works mathematically, and guidance
#> on how to interpret your results, run:
#> 
#> ExplainAnova()
#> 
#> If you want to know more about how to use the code and need guidance, run:
#> 
#> HowToAnova()
#>             Df Sum Sq Mean Sq F value Pr(>F)
#> Location     1   9571    9571   1.356  0.252
#> Residuals   34 239918    7056
```

This package shows you how to make a couple different kinds of plots,
for easy data visualization:

    #> This function creates a scatterplot. It expects numeric variables for the x and y inputs.
    #> 
    #> You can color the points by another categorical variable as well, if it would add clarity to your graph.
    #> 
    #> You can run the following code for an example graph:
    #> 
    #> EasyScatterplot(Goose_data, longitude, latitude, species_guess)
    #> 
    #> Try running the code for an example!

<img src="man/figures/README-pressure-1.png" width="100%" />

In that case, don’t forget to commit and push the resulting figure
files, so they display on GitHub and CRAN.

## About the data

Data were collected and made available by Sam Fey’s Bio 101 students and
INaturalist

The canyonstats package contains three datasets.

One is called `pop_count`, and is the number of fish (stickleback or
other) observed at each study site in the reed lake and pond. This data
was provided by Sam Fey.

``` r
head(pop_count)
#> # A tibble: 6 × 4
#>   Site  Location Species     Number_of_Fish
#>   <chr> <chr>    <chr>                <dbl>
#> 1 L-1   Lake     Stickleback             70
#> 2 L-2   Lake     Stickleback            119
#> 3 L-3   Lake     Stickleback            123
#> 4 L-4   Lake     Stickleback             19
#> 5 L-5   Lake     Stickleback            106
#> 6 L-6   Lake     Stickleback             39
```

The second dataset is `mark_recap`, and contains the number of fish
marked, captured, and recaptured at each study site. This data was
provided by Sam Fey

``` r
head(mark_recap)
#> # A tibble: 6 × 4
#>   Site  Marked Captured Recaptured
#>   <chr>  <dbl>    <dbl>      <dbl>
#> 1 P-1       80       14          1
#> 2 P-2        2        9          1
#> 3 P-3       65        8          2
#> 4 P-4       80       24          4
#> 5 P-5       78        7          2
#> 6 P-6       68       23          3
```

The third dataset is goose species and the latitude and longitude at
which they were observed. This data was pulled by Panya from
Inaturalist.

``` r
head(Goose_data)
#> # A tibble: 6 × 6
#>   scientific_name   latitude longitude common_name              id species_guess
#>   <chr>                <dbl>     <dbl> <chr>                 <dbl> <chr>        
#> 1 Branta hutchinsii     45.5     -123. Cackling Goose       4.16e8 Cackling Goo…
#> 2 Branta hutchinsii     45.5     -123. Cackling Goose       4.14e8 Cackling Goo…
#> 3 Branta hutchinsii     45.5     -123. Cackling Goose       4.14e8 Cackling Goo…
#> 4 Anser albifrons       45.5     -123. Greater White-front… 4.12e8 Greater Whit…
#> 5 Branta hutchinsii     45.5     -123. Cackling Goose       4.10e8 <NA>         
#> 6 Branta hutchinsii     45.5     -123. Cackling Goose       4.05e8 Cackling Goo…
```
