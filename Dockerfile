

FROM rocker/tidyverse:4.6.1


WORKDIR /project


COPY renv.lock .Rprofile ./
COPY renv/ renv/


RUN Rscript -e "renv::restore(prompt = FALSE)"


COPY . .


RUN mkdir -p /project/report


CMD ["Rscript", "-e", "rmarkdown::render(input = 'reports/finalproj2.Rmd', output_file = 'finalproj2.html', output_dir = '/project/report', knit_root_dir = '/project', quiet = TRUE)"]
