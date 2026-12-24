# Reproducible environment for the pipeline
# Build:  docker build -t clinical-trial-pipeline .
# Run:    docker run --rm clinical-trial-pipeline

FROM rocker/r-ver:4.4.1

RUN Rscript -e 'install.packages(c("dplyr", "testthat", "pharmaversesdtm"))'

WORKDIR /project
COPY . /project

# Run the tests, then build ADSL
CMD Rscript -e 'testthat::test_dir("tests/testthat", stop_on_failure = TRUE)' && \
    Rscript scripts/01_build_adsl.R
