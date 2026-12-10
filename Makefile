.PHONY: all install report clean

all: report

install:
	Rscript -e "renv::restore(prompt = FALSE)"

report:
	mkdir -p report
	docker run --rm \
		-v "$(PWD)/report:/project/report" \
		sarunning/diabetes-report:latest

clean:
	rm -f report/finalproj2.html
