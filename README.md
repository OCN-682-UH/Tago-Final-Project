# American Samoa Reef Flat Fish Data

**Author:** Fuamai Ativalu Tago

**Course:** OCN 682 Final Project (Fall 2026)

**Live Report Link:** [American Samoa Reef-flat Fisheries Project](https://01a2562b-1676-3e3a-3461-1665f9d3d514.share.connect.posit.cloud)

**Repository:** [Tago-Final-Project](https://github.com/OCN-682-UH/Tago-Final-Project.git)


------------------------------------------------------------------------

## Project Abstract:

Fishing is tied heavily to the ***"fa'asamoa"*** or the Samoan way of living. Therefore fishery-independent surveys are conducted by the local department of Marine and Wildlife Resources in American Samoa's (DMWR) special program. The data used in this project was collected by fish specialists from the Key Reef Species Program, and **should not be shared and published elsewhere.** This project will create a Quarto document, allowing for easy reproducibility purposes of the same surveys collected yearly. This will help with future reports and looking at fish biomass density.

> Important:
> The survey data belongs to DMWR and **must not be published or shared elsewhere**. DMWR gave permission to use data only for this course.

## Content:
| Output | Description |
|---|---|
| [Live report](https://01a2562b-1676-3e3a-3461-1665f9d3d514.share.connect.posit.cloud) | Rendered report: methods, results, discussion |
| [`outputs/figures/`](https://github.com/OCN-682-UH/Tago-Final-Project/tree/main/outputs/figures) | Figures (PNG) and interactive map (HTML) |
| [`outputs/tables/`](https://github.com/OCN-682-UH/Tago-Final-Project/tree/main/outputs/tables) | Tables (HTML) |

## Data:

- Metadata of the raw data
  - [data dictionary](https://github.com/OCN-682-UH/Tago-Final-Project/blob/main/data/reef_flat_metadata.csv)
- Raw data
  - [raw data](https://github.com/OCN-682-UH/Tago-Final-Project/blob/main/data/reef_flat_observation.csv)
- Map of raw data 
  - [reef_map](https://github.com/OCN-682-UH/Tago-Final-Project/blob/main/data/reef_map.csv)

## Repository Structure
``` text
├── OCN682.Rproj                              #Rstudio project file
├── README.md                                 #project overview and instructions
├── data  
│   ├── reef_flat_metadata.csv
│   ├── reef_flat_observation.csv
│   └── reef_map.csv
├── outputs
│   ├── figures
│   │   ├── fig_abundance_map.html
│   │   ├── fig_abundance_year.png
│   │   ├── fig_density.png
│   │   ├── fig_family_site.png
│   │   └── fig_individual_spread.png
│   └── tables
│       ├── tbl_abundance.html
│       ├── tbl_individual_biomass.html
│       └── tbl_rank.html
├── renv
│   ├── activate.R
│   └── settings.json
├── renv.lock                                   # package versions (for renv::restore)
└── script                                      #quarto file with reproducible workflow
    ├── R
    │   ├── calculation.R
    │   ├── function.R
    │   └── load_clean_data.R
    ├── independent_project_FA26.R
    ├── independent_project_FA26.html             #rendered report
    ├── independent_project_FA26.qmd              #quarto report (text + equations + code)
    └── rsconnect
        └── documents
            └── independent_project_FA26.qmd
                └── connect.posit.cloud
                    └── fuamaiatago
                        └── independent_project_fa26.dcf
```

## Reproducing Analysis

1.  **Get the project**

``` bash
git clone https://github.com/OCN-682-UH/Tago-Final-Project.git
```
Then add raw data file to the `data/` folder.

2. **Open `OCN682.Rproj`** in Rstudio

3. **Install packages:**
(Same versions used in this report) In the R console: 
``` bash
install.packages ("renv")
(renv::restore())
```
4.  **Render Quarto**
Click **render** on `script/independent_project_FA26.qmd`, or in the Terminal:
``` bash
Render the report: script/independent_project_FA26.qmd
```
Figures and tables are saved to [output](https://github.com/OCN-682-UH/Tago-Final-Project/tree/main/outputs).

To run only the analysis (without rendering) in the R console:

``` bash
source(here::here("script","R","calculation.R")) #also laods the function and cleaning R scripts
```
Scripts: 

- [function.R](https://github.com/OCN-682-UH/Tago-Final-Project/blob/main/script/R/function.R)
- [load_clean_data.R](https://github.com/OCN-682-UH/Tago-Final-Project/blob/main/script/R/load_clean_data.R)
- [calculation.R](https://github.com/OCN-682-UH/Tago-Final-Project/blob/main/script/R/calculation.R)

## Requirements

- R (≥ 4.3) and RStudio
- Quarto (≥ 1.4)
- R packages: listed in `renv.lock`(tidyverse, here, janitor, lubridate, knitr, kableExtra, leaflet, PNWColors)


#### Contact:
_ftago@hawaii.edu_

