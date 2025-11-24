FROM rocker/rstudio:latest

# Install system dependencies for sf, arrow, tidyverse, devtools, mlr3
RUN apt-get update && apt-get install -y --no-install-recommends \
    gdal-bin \
    libgdal-dev \
    libgeos-dev \
    libproj-dev \
    libudunits2-dev \
    libssl-dev \
    libcurl4-openssl-dev \
    libxml2-dev \
    libfontconfig1-dev \
    libfreetype6-dev \
    libpng-dev \
    libtiff5-dev \
    libjpeg-dev \
    libsqlite3-dev \
    build-essential \
    cmake \
    && rm -rf /var/lib/apt/lists/*

# Install R packages
RUN R -e "install.packages(c( \
    'glue','lubridate','stringr','dplyr','purrr','haven','arrow','sf','leaflet','tidyr','data.table', \
    'ggplot2','rmarkdown','knitr','Rcpp','devtools','rlang','readr','readxl','mlr3' \
))"

# Default user parameters already set by RStudio base image
