library(tidyverse)

Flagstaff_Weather <- read_csv("data-raw/Pulliam_Airport_Weather_Station .csv")

Flagstaff_Weather <- Flagstaff_Weather %>%
  mutate(
    DATE = lubridate::mdy(as.character(DATE))
  ) %>%
  slice(6932:n()) %>%
  select(DATE, PRCP, SNOW, TMAX, TMIN) %>%
  mutate(
    across(c(PRCP, SNOW, TMAX, TMIN),
           ~ na_if(as.numeric(as.character(.x)), -9999))
  )

usethis::use_data(Flagstaff_Weather, overwrite = TRUE)
