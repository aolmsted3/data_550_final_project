# DATA 550 Final Project Description
## Allison Olmsted

This repository contains code to conduct analyses for the Enterics for Global Health (EFGH) multi-country surveillance study.

The repository has been broken into the following subfolders:

- `raw_data/` contains the simulated EFGH dataset.

- `code/` contains all necessary scripts to create the tables, figures, and models.
	- `01_make_table1.R` is run first to create relevant tables describing the dataset. 
	- `02_make_figure.R` is run second to create the figure for adjusted probability of diarrhea.
	- `03_render_report.R` is run third to render the report.
	
- `output/` contains all relevant output produced from the R scripts to be knit into the final report.



## Rendering report

Once you have cloned the repository onto your local drive, synchronize the package repository using make install. Render the report using make efgh_report.html.
