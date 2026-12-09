# Clean the reef flat dataset 

# download raw data 
# see data dictionary for the column names and descriptions
# use here::here() to run from anywhere inside the project 
# note: to reproduce change file name to your own to suit your data

library(here) #file paths 
library(tidyverse) #readr, ggplot2, dyplr, tidyr
library(janitor) #clean names
library(lubridate) # dates - mdy(), year()
library(kableExtra)

# 1. Load raw data

reef_raw <- read_csv(here("data","reef_flat_observation.csv")) |>
  clean_names() #standardize all the column names to lower case

reef_map <- read_csv(here("data","reef_map.csv")) |>
  distinct(island,site, latitude, longitude) # drop date

# 2. Clean raw data 

reef <- reef_raw |>
  #make number columns numeric
  mutate(date = mdy(date), #change date 4/19/2018 to 2018-04-19
         year = year(date))|>
  mutate(across(c(year, count, size_cm, lw_a, lw_b, conversion_factor,
                  transect_width_m), 
                as.numeric),
         site = str_squish(site),
         #site names -> "old" = "new"
         site = recode(site,
                           "Nu'uuli coconut point" = "Nu'uuli",
                           "Nu'uuli Coconut Point" = "Nu'uuli",
                           "Tuaga1" = "Toaga",
                           "Tuaga2" = "Toaga",
                           "Olosega1" = "Olosega village",
                           "Olosega2" = "Olosega village",
                           "Faga'alu-flat" = "Faga'alu",
                           "Faga'alu-sandbank" =  "Faga'alu",
                           "Amanave-1-Store" = "Amanave",
                           "Amanave-2-Island" = "Amanave",
         .default = site))

# Stop if some dates could not be read
n_bad_dates <- sum(is.na(reef$date))
if (n_bad_dates > 0) stop(n_bad_dates, " dates could not be read: check the date format")

# One common name per species
# Some species were entered with more than one common name:
# Example: Chlorurus spilurus as "Bullethead parrotfish" and "Pacific bullethead parrotfish".
# Each species gets one common name. 
# Checked against the length–weight coefficients and family in each record.
reef <- reef |>
  mutate(
    species     = str_squish(species),
    common_name = str_squish(common_name),
    
    # Species codes that did not match the common name AND coefficients
    species = case_when(
      species == "Thalassoma hardwicke" & common_name == "Christmas wrasse"       ~ "Thalassoma trilobatum",
      species == "Monotaxis heterodon"  & common_name == "Humpnose big-eye bream" ~ "Monotaxis grandoculis",
      .default = species
    ),
    
    # One correct common name per species
    # (species code, coefficients and family agreed; only the name was wrong)
    common_name = case_when(species == "Chlorurus spilurus" ~ "Bullethead parrotfish",    # was also "Pacific bullethead parrotfish" and blank
                            species == "Scarus spinus" ~ "Greensnout parrotfish",    # was "Little spinefoot"
                            species == "Scarus rubroviolaceus"  ~ "Redlip parrotfish",        # was also "Surf parrotfish"
                            species =="Chaetodon citrinellus"  ~ "Speckled butterflyfish",   # was also "Bicolour parrotfish"
                            species =="Chaetodon trifascialis" ~ "Chevron butterflyfish",    # was also "Hawaiian butterflyfish"
                            species == "Terapon jarbua" ~ "Jarbua terapon", # was Blotched fantail ray
                            species =="Thalassoma hardwicke"   ~ "Sixbar wrasse",
                            species =="Scaridae"               ~ "Parrotfish",               # was also "Yellowstripe goatfish", "Scarus genus species"
                             .default = common_name
    )
  )

# Warn if any species still has more than one common name (e.g. in new data)
name_check <- reef |>
  distinct(species, common_name) |>
  count(species) |>
  filter(n > 1)
if (nrow(name_check) > 0) {
  warning("Species with more than one common name: ",
          paste(name_check$species, collapse = ", "))
}

#join dataframes using left_join
 
reef_flat <- reef |>
  left_join(reef_map, by = c("island", "site"))

#for abundance question
reef_abundance <- reef_flat |>
  #remove NA
  drop_na(year, island, site, transect_no, transect_width_m, count) 
  
#for biomass questions
reef_biomass <- reef_abundance |>
  #remove NA
  drop_na(size_cm, lw_a, lw_b, conversion_factor)
  

# record how many rows were removed 
n_rows_raw <- nrow(reef_raw)
n_rows_abundance <- nrow(reef_abundance)
n_rows_biomass   <- nrow(reef_biomass)
n_removed_abundance <- n_rows_raw - n_rows_abundance
n_removed_biomass   <- n_rows_abundance - n_rows_biomass

