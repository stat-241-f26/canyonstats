## code to prepare `DATASET` dataset goes here



#read in pop count data...already in long format!
pop_count <- readr::read_csv("data-raw/F26 Population Counts - ForJMP - F26 Population Counts ForJMP.csv") |> 
  dplyr::rename(Number_of_Fish = `Number of Fish`)

#read in mark recap data
mark_recap <- readr::read_csv("data-raw/F26_Mark Recap Class totals by day - Friday - F26_Mark Recap Class totals by day - Friday.csv")

mark_recap <- mark_recap |>
  dplyr::mutate(Marked = as.numeric(Marked), 
                Captured = as.numeric(Captured),
                Recaptured = as.numeric(Recaptured))


usethis::use_data(mark_recap, overwrite = TRUE)
usethis::use_data(pop_count, overwrite = TRUE)


Goose_data <- readr::read_csv("data-raw/Goose2.csv")

usethis::use_data(Goose_data, overwrite = TRUE)




