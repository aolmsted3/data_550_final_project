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

- `final_report/` contains the final report when generated in the Docker container. This folder is mounted in the Docker container.

- `efgh_report.Rmd` is the Markdown document that knits together the figures and tables into the final report

- `Makefile` can be used to build the final report. The following commands can be used to interact with the Makefile

  - Report Rules - The following rules can be used to make the report locally without the use of Docker:
    - `make install` will use the `renv::restore` command to synchronize the package environment using the `renv.lock` file
    - `make` will build the final html report from scratch. It calls individual rules for making the tables, figures, and model. Run this command after ensuring the package environment is synchronized. The final report will be created and placed into the main project directory if making the report locally using this command.
  - Additional Rules
    - `make clean` will clean up the project folder, removing the html report and output used in the report

## Using Docker to Generate Report

### Build report in Docker container

Run `make final_report/report.html` to build the report using [`aolmsted3/final_project_image`](https://hub.docker.com/repository/docker/aolmsted3/final_project_image). The final html report can be retrieved from the `final_report/` folder.
