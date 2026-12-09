## code to prepare `DATASET` dataset goes here



#read in pop count data...already in long format!
pop_count <- readr::read_csv(here::here("F26 Population Counts - ForJMP - F26 Population Counts ForJMP.csv"))

#read in mark recap data
mark_recap <- readr::read_csv("~/Stat241/rPkgGrp1/data-raw/F26_Mark Recap Class totals by day - Friday - F26_Mark Recap Class totals by day - Friday.csv")

#pivot long form
mark_recap <- tidyr::pivot_longer(mark_recap, 
                    cols = c("Marked", "Captured", "Recaptured"), 
                    names_to = "SampleType", 
                    values_to = "Number of Fish") 

usethis::use_data(mark_recap, overwrite = TRUE)
usethis::use_data(pop_count, overwrite = TRUE)


Goose_data <- readr::read_csv("~/Stat241/rPkgGrp1/data-raw/Goose2.csv")

usethis::use_data(Goose_data, overwrite = TRUE)


here::here()




