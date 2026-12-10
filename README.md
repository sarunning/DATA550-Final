# Final Project: Diabetes and BMI Analysis

## Project Overview

This project uses data from the 2015 Behavioral Risk Factor Surveillance System (BRFSS) to examine the relationship between diabetes status and body mass index (BMI) among U.S. adults.

The analysis compares BMI across three diabetes status groups: no diabetes, prediabetes, and diabetes. Descriptive statistics and visualizations are used to summarize differences between these groups.

The project uses R and R Markdown to generate a reproducible HTML report.

## Data

The analysis uses the 2015 BRFSS diabetes health indicators dataset:

`diabetes_012_health_indicators_BRFSS2015.csv`

The dataset contains information on diabetes status, BMI, high blood pressure, physical activity, sex, and other health indicators.

The dataset is located in `data/raw/`.

## Repository Structure

```         
├── data/
│   └── raw/
├── output/
├── R/
│   ├── create_table.R
│   └── create_figure.R
├── reports/
│   └── finalproj2.Rmd
├── report/
├── renv/
├── .Rprofile
├── renv.lock
├── Dockerfile
├── Makefile
└── README.md
```

## Requirements

To run this project, you will need:

- Docker

- Git

- Make

R and the required R packages are included in the Docker image.

## Running the Analysis

The project uses a Makefile to automate report generation.

To generate the HTML report, navigate to the project directory and run:

```         
make report
```

This command runs the Docker image and mounts the local `report/` directory into the container. The compiled HTML report will be saved as:

`report/finalproj2.html`

## Docker

### DockerHub Image

The Docker image is publicly available on DockerHub:

[Diabetes Report – DockerHub](https://hub.docker.com/r/sarunning/diabetes-report)

### Building the Docker Image

To build the Docker image locally, run the following command from the project directory:

```         
docker build -t sarunning/diabetes-report .
```

### Running the Docker Image

To run the automated report using the published DockerHub image, execute:

```         
make report
```

The Makefile runs the Docker container and mounts the local `report/` directory to `/project/report` inside the container.

The generated HTML report will be available locally after the container finishes running.

## Reproducibility

This project uses `renv` to manage R package dependencies. The `renv.lock` file records the package versions required for the analysis.

The Docker image provides a consistent R environment and restores the project dependencies using `renv::restore()`.

The report can be reproduced using the publicly available Docker image without requiring users to install R packages individually.

### Windows Compatibility

When running the `make report` command on Windows using Git Bash, Docker may require an additional forward slash at the beginning of the host directory path in the volume mount.

If the default volume mount does not work, adjust the Docker run command to use the appropriate Windows Git Bash path format.
