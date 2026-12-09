# Functions needed for analysis 

# individual fish weight from length

indi_weight_g <- function(length_cm, lw_a, lw_b, conversion_factor) {
  #listing all in 3 separate stop() checks to identify which column has an NA value
  if (anyNA(length_cm)) 
    stop ("length_cm has NA value")
  if (anyNA(lw_a)) 
    stop ("lw_a has an NA value")
  if (anyNA(lw_b)) 
    stop ("lw_b has an NA value")
  if(anyNA(conversion_factor))
    stop("conversion_factor has an NA value")
  

    weight_g <- lw_a * (conversion_factor * length_cm)^lw_b #calculation
    return(weight_g) #return statement 
}


# Total weight density

# n = number of fish in each length class
# weight_g = individual weight for each length class
# area_m2 = survey area (m^2)

weight_density <- function(n, weight_g, area_m2) {
  if(anyNA(n))
    stop("n has NA value")
  if(anyNA(weight_g))
    stop("weight_g has NA value")
  if(anyNA(area_m2))
    stop("area_m2 has NA value")
  
  weight_density_g_m2 <- sum(n * weight_g, na.rm = TRUE) / area_m2
  return(weight_density_g_m2) #return statement
}

#Total population (number of fish)

# N = sum of the n
# n = number of fish in each length 

total_pop <- function(n) {
  if(anyNA(n)) 
    stop("n has NA value")
  
  total_n <- sum(n)
  return(total_n)
}

#standard error of the mean 
#SE - sd(x)/sqrt(number of values)

se <- function(x) {
  se_x <- sd(x) / sqrt(length(x))
  return(se_x)
}

# "mean +/- SE" text for tables 
# if SE is missing (only one transect), only the mean is shown

mean_se_label <- function(mean, se, digits = 1) {
  mean_txt <- formatC(mean, format = "f", digits = digits) #"x" always 1
  se_txt <- formatC(se, format = "f", digits = digits) #checkmarks uses the argument
  label <- ifelse(is.na(se), mean_txt, paste0(mean_txt, " ± ", se_txt))
  return(label)
}

# Colors will be standardized from PNW palette (PNW package)
library(PNWColors)

# These are the different PNW palettes: you can change to another palette, e.g.
# "Bay", "Starfish", "Sailboat", "Lake", "Cascades", "Shuksan", "Sunset", "Winter"
# this can be changed to your specific palette you want from PNW 
pnw_name <- "Bay"

#set the colors once to make it easier
#n colors spread evenly along the palette

pnw_colors <- function(n) { 
  #as.vector gives us the hex code 
  colours <- as.vector(pnw_palette(pnw_name,
                                   n, type = "continuous"))
  return(colours)
}

pnw_dark <- "#6FB6C6" #light teal color 

pnw_accent <- pnw_colors(5)[4] #highlight orange

# Island colors
island_colors <- c(
  Tutuila = "#6FB6C6",   # light teal: dark error bars stand out
  Ofu     = "#EDA417",   # golden orange (darker than the yellow, easier to see)
  Olosega = "#DD4124"    # red
)

# One theme for every figure
theme_reef <- function(base_size = 12) {
  reef_theme <- theme_bw(base_size = base_size) +
    theme(
      panel.grid.minor  = element_blank(),
      strip.background  = element_rect(fill = "grey92", colour = NA),
      strip.text        = element_text(face = "bold"),
      strip.text.y      = element_text(angle = 0),
      axis.title        = element_text(face = "bold"),
      legend.position   = "bottom",
      legend.title      = element_text(face = "bold"),
      axis.text = element_text(colour = "black"),
      axis.ticks = element_line(colour = "black"),
      panel.border = element_rect(colour = "black", fill = NA)
    )
  
  return(reef_theme)
}


# One style for every table (kableExtra package)
# bold headers, lines at top and bottom 

table_style <- function(kable_table){
  style <- kable_table |>
    kable_styling (bootstrap_options = c("condensed", "hover"),
                   full_width = TRUE, font_size = 14) |>
    row_spec(0, bold = TRUE,
             extra_css = "border-bottom: 2px solid currentColor;")   # follows light/dark theme
  
  return(style)
}


#bold island headings above each island row 

group_by_island <- function(kable_table, island) {
  grouped <- kable_table |>
    pack_rows (index = table(fct_inorder(island)),
               label_row_css = "background-color: rgba(128, 128, 128, 0.15); 
               font-weight: bold;")
  
  
  return(grouped)
}


#small calculations that is used inside the report's figures and tables.

# Error bars: mean - SE and mean + SE 
# the lower the end stops at 0
# if there is a SE that is NA (only one transect) then the error bar is left out 

se_lower <- function(mean, se) {
  if(anyNA(mean)) stop("mean has an NA value")
  lower <- pmax(0, mean - se)
  return(lower)
}

se_upper <- function(mean, se) {
  if (anyNA(mean)) stop("mean has an NA value")
  upper <- mean + se
  return(upper)
}

# standardizing all numbers of decimals 
#format numbers 

format_num <- function(x, digits = 1) {
  if (anyNA(x)) stop("x has an NA value")
  x_text <- formatC(x, format = "f",
                    digits = digits)
  return(x_text)
}

#one color for each survey year 

year_color <- function(year) {
  if (anyNA(year)) stop("year has NA value")
  color <- pnw_colors(n_distinct(year))
  return(color)
}

#layers shared by site by year
#keep everything 
site_year_layers <- function(year, x_label, colour = "colour") {
  if (anyNA(year)) stop("year has NA value")
  site_layer <- list(facet_grid(island ~ ., scales = "free_y",
                           space = "free_y"),
                scale_discrete_manual(aesthetics = colour,
                                      values = year_color(year)),
                labs(x = x_label, y = NULL, colour = "Year", name = "Year"),
                theme_reef())
  return(site_layer)
}

#dot plot: one point per site and year grouped by island 
#x_label- x axis title
dotplot_by_year <- function(data, value, se, x_label){
  dodge <- position_dodge(width = 0.7) #side by side for each year
  
  plot <- ggplot(data, aes(x = {{ value }}, 
                           y = fct_rev(site), #reverses the order so sites read A→Z from the top.
                           colour = factor(year)))
  
  #error lines if an SE column is given (!missing(se) = not missing)
  if(!missing(se)){
    plot <- plot +
      geom_linerange(aes(xmin = se_lower({{ value}}, {{ se }}),
                         xmax = se_upper({{ value }}, {{ se }})),
                         position = dodge)
  }
  
  plot <- plot +
    geom_point(position = dodge, size = 2.5) +
    scale_x_continuous(limits = c(0, NA),
                       expand = expansion(mult = c(0, 0.05))) +
    site_year_layers(data$year, x_label) +
    labs(x = x_label, y = NULL, colour = "Year") +
    theme_reef()
  
  return(plot)
}

#map circle size: 5 for smallest value up to 17 for large value

marker_radius <- function(x) {
  if (anyNA(x)) stop("x has NA value")
  radius <- 5 + 12 * sqrt(x/max(x)) #sets how big each circle is on map; better for us to see the circle
  return(radius)
}

#map pop-up text for each site (using the stringr::str_glue)
# values in {} are filled in from the argument
# <b> = bold 
#<br> = line break

abundance_popup <- function(site,island,mean,se,n_transects_total){
  if (anyNA(site)) stop("site has NA value")
  if (anyNA(mean)) stop("mean has NA value")
  popup <- str_glue(
    "<b>{site}</b> ({island})<br>", #{} to name the sites
    "{mean_se_label(mean,se)} fish per transect<br>",
    "{n_transects_total} transects"
  )
  return(popup)
}

#table with one column per survey year 
#data - must have these four columns(island, site, year and value)
# value - text shown in each cell
#footnote text- shows the note under the table 
#sites not surveyed in a year show "-"
#works with any table as long as it has the 4 columns mentioned in data

year_table <- function(data, footnote_text) { 
  if(!"value" %in% names(data)) 
    stop("data needs a 'value' column: add it with mutate() first")
  
  #one row per site
  wide <- data |>
    select(island, site, year, value) |>
    pivot_wider(names_from = year, values_from = value,
                names_sort = TRUE, values_fill = "-") |>
    arrange(island,site) 
  #the year column names 
  years <- setdiff(names(wide), c("island", "site"))
  
  table <- wide |>
    select(-island) |> # minus sign means "everything except"; island becomes headings below
    kbl(col.names = c("Site", years),
        align = c("l", rep("c", length(years)))) |>
    table_style() |>
    add_header_above(c(" " = 1, 
                       "Survey Year" = length(years)),
                     bold = TRUE) |>
    group_by_island(wide$island) |>
    footnote(general = footnote_text, general_title = "")
  return(table)
}

# Save outputs
# Each saves a file and returns the object, so it still shows in the report.

# Figures
save_figure <- function(plot, name, width = 8, height = 6) {
  dir.create(here("outputs", "figures"), recursive = TRUE, showWarnings = FALSE)
  ggsave(here("outputs", "figures", paste0(name, ".png")),
         plot, width = width, height = height, dpi = 300)
  return(plot)
}

# Tables
save_table <- function(table, name) {
  dir.create(here("outputs", "tables"), recursive = TRUE, showWarnings = FALSE)
  save_kable(table, here("outputs", "tables", paste0(name, ".html")),
             self_contained = TRUE) #one file, no lib folder
  
  leftovers <- list.files(here("outputs", "tables"), pattern = "^lib",
                          full.names = TRUE)
  unlink(leftovers, recursive = TRUE)
  return(table)
}

# Interactive map
save_map <- function(map, name) {
  dir.create(here("outputs", "figures"), 
             recursive = TRUE, showWarnings = FALSE)
  htmlwidgets::saveWidget(map,
                          here("outputs", "figures", 
                               paste0(name, ".html")),
                          selfcontained = TRUE)   # one file, works offline
  return(map)   # so the map still shows in the report
}

