library(tidyverse)

CACHE_ROOT <- "/mnt/c/Users/musik/LocalRProjects/filed-under/_data_cache"
source("/mnt/c/Users/musik/LocalRProjects/filed-under/_data_cache/download.R")

target_fips <- c("06073", "06037", "06085", "17031", "36061",
                 "48201", "04013", "42101", "48029", "48113")

target_counties <- tribble(
  ~area_fips, ~city,
  "06073",    "San Diego",
  "06037",    "Los Angeles",
  "06085",    "San Jose",
  "17031",    "Chicago",
  "36061",    "New York",
  "48201",    "Houston",
  "04013",    "Phoenix",
  "42101",    "Philadelphia",
  "48029",    "San Antonio",
  "48113",    "Dallas"
)

qcew_raw <- map_dfr(2016:2024, \(yr) read_bls_qcew(yr, county_fips = target_fips))

qcew_cities <- qcew_raw %>%
  filter(
    own_code == "5",
    str_length(area_fips) == 5,
    !str_starts(area_fips, "US"),
    !str_starts(area_fips, "C")
  ) %>%
  mutate(annual_avg_emplvl = as.numeric(annual_avg_emplvl)) %>%
  inner_join(target_counties, by = "area_fips") %>%
  select(area_fips, city, year, industry_code, industry_title, annual_avg_emplvl)

write_csv(qcew_cities, "data/qcew.csv")
message(sprintf("Written: data/qcew.csv (%d rows, %d counties, %d years)",
                nrow(qcew_cities), n_distinct(qcew_cities$area_fips),
                n_distinct(qcew_cities$year)))
