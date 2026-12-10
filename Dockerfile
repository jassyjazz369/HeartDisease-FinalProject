FROM rocker/verse:4.6.1

WORKDIR /project

# Copy project files
COPY code code
COPY data data
COPY Makefile .
COPY Report-1.Rmd .

# Copy essential renv files
COPY .Rprofile .
COPY renv.lock .
RUN mkdir renv
COPY renv/activate.R renv/
COPY renv/settings.json renv/

# Restore package environment
RUN Rscript -e "renv::restore(prompt=FALSE)"

# Create report output directory
RUN mkdir -p report

# Automatically generate the report
CMD ["sh", "-c", "make && cp Report-1.html report/"]