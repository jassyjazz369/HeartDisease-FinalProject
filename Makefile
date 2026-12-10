
.PHONY: clean install docker-run docker-run-windows

Report-1.html: Report-1.Rmd code/data.R code/Tables.R code/Figures.R data/heart.dat
	Rscript -e 'rmarkdown::render("Report-1.Rmd")'

clean:
	rm -f Report-1.html

install:
	Rscript -e 'renv::restore(prompt = FALSE)'

docker-run:
	mkdir -p report
	docker run --rm --platform linux/amd64 -v "$(CURDIR)/report:/project/report" jassyjazz369/heart-disease:latest

docker-run-windows:
	mkdir -p report
	docker run --rm --platform linux/amd64 -v "/$(CURDIR)/report:/project/report" jassyjazz369/heart-disease:latest
