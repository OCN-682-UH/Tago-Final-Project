# Lets calculate 

# Requirement for this to work: load the functions and the load_clean_data scripts first 
library(here)
source(here("script", "R","function.R"))
source(here("script", "R", "load_clean_data.R"))
# results are calculated per transect then we find average per site

#Transect length for all these surveys are 30 m 
transect_length_m <- 30
# Transect area  = transect_length x transect_width 

#transect area and individual weight 

reef_biomass <- reef_biomass |>
  mutate(area_m2 = transect_length_m * transect_width_m,
         weight_g = indi_weight_g (size_cm,lw_a, 
                                      lw_b, conversion_factor),
         total_weight_g = count * weight_g)

#abundance per transect 

transect_abundance <- reef_abundance |>
  group_by(date, year, island, site, transect_no) |>
  summarise(total_population = total_pop(count),
            .groups = "drop")

#biomass per transect

transect_biomass <- reef_biomass |>
  group_by(year, island, site, transect_no) |>
  summarise(total_population = total_pop(count),
            total_weight_g = sum(total_weight_g),
            area_m2 = first(area_m2),
            W_TD = weight_density(count,weight_g, area_m2),
            .groups = "drop")

#mean abundance of fish per transect (+/- standard error)

site_year_abundance <- transect_abundance |>
  group_by(year, island, site) |>
  summarise(n_transects = n(),
            mean_abundance = mean(total_population), #average
            se_abundance = se(total_population), #standard error
            .groups = "drop")

#map: mean abundance per site across all years 

site_coords <- reef_flat |>
  distinct(island, site, latitude, longitude)

site_abundance <- transect_abundance |>
  group_by(island, site) |>
  summarise(n_years = n_distinct(year),
            n_transects = n(),
            mean_abundance = mean(total_population),
            se_abundance = se(total_population),
            .groups = "drop") |>
  left_join(site_coords, by = c("island","site"))

#warning message: if site has no coordinate (missing data from map)

no_coords <- site_abundance |>
  filter(is.na(latitude) | is.na(longitude))
if(nrow(no_coords) > 0) {
  warning("No coordinate for:", paste(no_coords$site,
                                      collapse = ","),
          ". Add them to data/reef_map.csv")
  }

#mean individual biomass (grams per fish) and biomass density (g/m^2) 

site_year_biomass <- transect_biomass |>
  group_by(year, island, site) |>
  summarise(n_transects = n(),
            mean_indi_biomass_g = sum(total_weight_g)/sum(total_population),
            mean_W_TD = mean(W_TD),
            se_W_TD = se(W_TD),
            .groups = "drop")

# spread for objective 2: one row per fish (for boxplot of individual biomass)
#uncount() repeats each row "count" times.
fish_weights <- reef_biomass |>
  select(year, island, site, size_cm, 
         weight_g, count) |>
  uncount(count)

site_indi_weight <- fish_weights |>
  group_by(island, site) |>
  summarise(
    n_fish = n(),
    mean_weight_g = mean(weight_g),
    median_weight_g = median(weight_g),
    .groups = "drop") |>
  arrange(median_weight_g, mean_weight_g)


#fish families
#families with the most fish are kept and the rest become "other families"

fish_fam <- reef_biomass |>
  mutate(family = replace_na(family_common, "Unknown"),
         family = fct_lump_n(family, n = 10, w = count, 
                             other_level = "Other families")) |>
  group_by(family) |>
  summarise(n_fish = sum(count),
            biomass_g = sum(total_weight_g),
            .groups = "drop") |>
  mutate(pct_fish = 100 * n_fish/ sum(n_fish),
         pct_biomass = 100 * biomass_g/sum(biomass_g)) |>
  arrange(desc(pct_fish))


#Fish families at each site: share of biomass
site_fish_fam <- reef_biomass |>
  mutate(family = replace_na(family_common, "Unknown"),
         family = fct_lump_n(family, n = 8, w = total_weight_g, 
                             other_level = "Other families")) |>
  group_by(island, site, family) |>
  summarise(biomass_g = sum(total_weight_g), 
            .groups = "drop") |>
  group_by(island, site) |>
  mutate(pct_biomass = 100 * biomass_g / sum(biomass_g)) |>   # % of each site's biomass
  ungroup() |>
  mutate(
    # largest family first, "Other families" last
    family = fct_reorder(family, biomass_g, .fun = sum, .desc = TRUE),
    family = fct_relevel(family, "Other families", after = Inf)
  )

#site across all years 

all_site_year <- transect_biomass |>
  group_by(island, site) |>
  summarise(n_years = n_distinct(year),
            n_transects = n(),
            mean_W_TD = mean(W_TD),
            se_W_TD = se(W_TD),
            .groups = "drop") |>
  arrange(desc(mean_W_TD))

# summary numbers
#slice_max () #dyplr function that keeps the rows with the highest values
#slice_min () #dyplr function that keeps the rows with the lowest values 

#first and last survey year joined by dash
year_range <- 
  paste0(min(reef$year), "-",
         max(reef$year))

#total fish counted
n_fish_counted <- 
  sum(reef_abundance$count)

#number of different sites 
n_sites <- n_distinct(reef_abundance$site)

#number of different species
n_species <- n_distinct(reef_abundance$species)

#number of transects
n_transects_total <- 
  nrow(transect_abundance)

#highest mean adundance
top_ab_site <- site_abundance |>
  slice_max(mean_abundance, n = 1)

#lowest mean abundance
low_ab_site <- site_abundance |>
  slice_min(mean_abundance, n = 1) 

#highest mean biomass density
top_mass_site <- all_site_year |>
  slice_max(mean_W_TD, n = 1)

#lowest mean biomass density
low_mass_site <- all_site_year |>
  slice_min(mean_W_TD, n = 1) 

#family with the largest share of fish counted 
top_count_fam <- fish_fam |>
  filter(family != "Other families") |>
  slice_max(pct_biomass, n = 1)

#family with the largest share of fish biomass
top_mass_fam <- fish_fam |>
  filter(family != "Other families") |>
  slice_max(pct_biomass, n = 1)
  
  
