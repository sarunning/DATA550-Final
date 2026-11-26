.PHONY: all report clean

all: report

install:
	Rscript -e "renv::restore(prompt = FALSE)"

report:
	Rscript -e "rmarkdown::render('reports/finalproj2.Rmd', knit_root_dir='.')"

clean:
	rm -f reports/finalproj2.html
