

FROM rocker/tidyverse:4.6.1


WORKDIR /project


COPY renv.lock .Rprofile ./
COPY renv/activate.R renv/activate.R


RUN Rscript -e "renv::restore(prompt = FALSE)"


COPY data/ data/
COPY R/ R/
COPY reports/ reports/


RUN mkdir -p /project/report


CMD ["Rscript", "-e", "rmarkdown::render(input = 'reports/finalproj2.Rmd', output_file = 'finalproj2.html', output_dir = '/project/report', knit_root_dir = '/project', quiet = TRUE)"]
