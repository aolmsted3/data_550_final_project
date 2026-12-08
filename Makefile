#! Build Report Locally
efgh_report.html: code/03_render_report.R raw_data/sim_data.rds \
  output/table_one.rds output/predicted_diarrhea_probability.png
	Rscript code/03_render_report.R

#! Make Table 1
output/table_one.rds: code/01_make_table1.R raw_data/sim_data.rds
	Rscript code/01_make_table1.R

#! Make Figure
output/predicted_diarrhea_probability.png: code/02_make_figure.R \
  raw_data/sim_data.rds
	Rscript code/02_make_figure.R

#! Clean rule
.PHONY: clean
clean:
	rm -f output/* && rm -f efgh_report.html && rm -f final_report/efgh_report.html
	
#! Restore packing environment for project to build locally
.PHONY: install
install:
	Rscript -e "renv::restore(prompt = FALSE)"
	

# ------- DOCKER ASSOCIARED RULES (run locally) -------

PROJECTFILES = efgh_report.Rmd code/01_make_table1.R code/02_make_figure.R code/03_render_report.R
RENVFILES = renv.lock renv/activate.R renv/settings.json

# rule to build image
final_project_image: Dockerfile $(PROJECTFILES) $(RENVFILES)
	docker build -t aolmsted3/final_project_image .
	touch $@
	
# rule to build the report automatically in our container 
final_report/efgh_report.html: final_project_image
	docker run -v "/$$(pwd)/final_report":/home/rstudio/project/final_report aolmsted3/final_project_image