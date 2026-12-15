#' Dataset of 100 goose sightings across Reed College Campus
#'
#' Includes 100 observations for Goose species across Reed College Campus, including
#' location (latitude and longitude), and species (scientific and common names).
#' This is a subset of sightings of Geese pulled INaturalist using the package Rinat
#'
#' @format A tibble with 100 rows and 6 variables:
#' \describe{
#'   \item{scientific_name}{a categorical variable denoting the scientific name of the species the animal was identified as}
#'   \item{species_guess}{the guess the user that documented the organism initially made}
#'   \item{id}{a number denoting a unique identification for the observation}
#'   \item{latitude}{a number denoting the latitude of the location where the organism was sighted}
#'   \item{longitude}{a number denoting the longitude of the location where the organism was sighted}
#'   \item{common_name}{the common name of the organism when its final identification was established (see Inaturalist for more specifications on this)}
#'   
#' }
#' @source {INaturalist, data accessed using the package RInat}
"Goose_data"