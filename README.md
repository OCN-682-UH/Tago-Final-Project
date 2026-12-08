# American Samoa Reef Flat Fish Data

**Author:** Fuamai Ativalu Tago

**Course:** OCN 682 Final Project (Fall 2026)

**Live Report Link:** [American Samoa Reef-flat Fisheries Project](https://01a2562b-1676-3e3a-3461-1665f9d3d514.share.connect.posit.cloud)

------------------------------------------------------------------------

## Project Abstract:

Fishing is tied heavily to the ***"fa'asamoa"*** or the Samoan way of living. Therefore fishery-independent surveys are conducted by the local department of Marine and Wildlife Resources in American Samoa's (DMWR) special program. The data used in this project was collected by fish specialists from the Key Reef Species Program, and **should not be shared and published elsewhere.** This project will create a Quarto document, allowing for easy reproducibility purposes of the same surveys collected yearly. This will help with future reports and looking at trends annually.

> Important:
> The survey data belongs to DMWR and **must not be published or shared elsewhere**.

## Content:
| Output | Description |
|---|---|
| [independent_project_FA26.html](https://01a2562b-1676-3e3a-3461-1665f9d3d514.share.connect.posit.cloud) | Rendered report: methods, results, discussion |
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
├── OCN682.Rproj                      #Rstudio project file
├── README.html
├── README.md                         #project overview and instructions
├── data
│   ├── reef_flat_metadata.csv
│   ├── reef_flat_observation.csv
│   └── reef_map.csv
├── outputs
│   ├── figures
│   │   ├── fig_abundance_map.html
│   │   ├── fig_abundance_map_files
│   │   │   ├── Proj4Leaflet-1.0.1
│   │   │   │   └── proj4leaflet.js
│   │   │   ├── htmltools-fill-0.5.9
│   │   │   │   └── fill.css
│   │   │   ├── htmlwidgets-1.6.4
│   │   │   │   └── htmlwidgets.js
│   │   │   ├── jquery-3.6.0
│   │   │   │   ├── jquery-3.6.0.js
│   │   │   │   ├── jquery-3.6.0.min.js
│   │   │   │   └── jquery-3.6.0.min.map
│   │   │   ├── leaflet-1.3.1
│   │   │   │   ├── images
│   │   │   │   │   ├── layers-2x.png
│   │   │   │   │   ├── layers.png
│   │   │   │   │   ├── marker-icon-2x.png
│   │   │   │   │   ├── marker-icon.png
│   │   │   │   │   └── marker-shadow.png
│   │   │   │   ├── leaflet.css
│   │   │   │   └── leaflet.js
│   │   │   ├── leaflet-binding-2.2.3
│   │   │   │   └── leaflet.js
│   │   │   ├── leaflet-providers-3.0.0
│   │   │   │   └── leaflet-providers.js
│   │   │   ├── leaflet-providers-plugin-2.2.3
│   │   │   │   └── leaflet-providers-plugin.js
│   │   │   ├── leafletfix-1.0.0
│   │   │   │   └── leafletfix.css
│   │   │   ├── proj4-2.6.2
│   │   │   │   └── proj4.min.js
│   │   │   └── rstudio_leaflet-1.3.1
│   │   │       ├── images
│   │   │       │   └── 1px.png
│   │   │       └── rstudio_leaflet.css
│   │   ├── fig_abundance_year.png
│   │   ├── fig_density.png
│   │   ├── fig_family_site.png
│   │   └── fig_individual_spread.png
│   └── tables
│       ├── tbl_abundance.html
│       ├── tbl_individual_biomass.html
│       └── tbl_rank.html
└── script                                    #quarto file with reproducible workflow
    ├── R
    │   ├── calculation.R
    │   ├── function.R
    │   └── load_clean_data.R
    ├── independent_project_FA26.R
    ├── independent_project_FA26.html         #rendered report
    └── independent_project_FA26.qmd          #quarto report (text + equations + code)

```

## Reproducing Analysis

1.  **Get the project**

``` bash
git clone [Tago Final Repository](https://github.com/OCN-682-UH/Tago-Final-Project.git)
```
then add the data files to the `data/` folder.

2. **Open `OCN682.Rproj`** in Rstudio

3. **Install packages:**
In the R console: 
``` bash
install.packages(renv::restore())
```
4.  **Render Quarto**
Click **render** on `independent_project_FA26.qmd`, or in the Terminal:
``` bash
Render the report: independent_project_FA26.qmd
```
Figures and tables are saved to [output](https://github.com/OCN-682-UH/Tago-Final-Project/tree/main/outputs).

To run only the analysis (without rendering) in the R console:

- source([function.R](https://github.com/OCN-682-UH/Tago-Final-Project/blob/main/script/R/function.R))
- source([load_clean_data.R](https://github.com/OCN-682-UH/Tago-Final-Project/blob/main/script/R/load_clean_data.R))
- source([calculation.R](https://github.com/OCN-682-UH/Tago-Final-Project/blob/main/script/R/calculation.R))

## Requirements

- R (≥ 4.3) and RStudio
- Quarto (≥ 1.4)
- R packages: listed in `renv.lock`(tidyverse, here, janitor, lubridate, knitr, kableExtra, leaflet, PNWColors)


#### Contact:
_ftago@hawaii.edu_

