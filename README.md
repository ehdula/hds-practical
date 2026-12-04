# Lab 1: Reproducible Computing Setup

This project demonstrates reproducible data analysis using Python, R, and Docker with a small dataset of six fictional patients. 

## Setup

Prerequisites: Conda and Mamba for Python, R and RStudio for the R analysis, and Docker for the container analysis. 

Download or clone this repository and use the main repository folder as the working directory. This folder contains `environment.yml`, `renv.lock`, `scripts/`, and `data/`. Follow the Python, R, or Docker instructions below to reproduce the analysis.

## Project Structure 

- `data/`: Contains the fictional patient datasets.
- `scripts/`: Contains the Python and R analysis scripts.
- `environment.yml`: Defines the Python Conda environment.
- `renv.lock`: Records the R package dependencies.
- `Dockerfile`: Contains instructions for running the Python analysis in Docker.
- `.gitignore`: Specifies files Git should ignore.
- `AI_USAGE.md`: Documents how AI was used for this assignment.

## Python Reproducibility

From the root of the repository, use the following commands to recreate the Python environment and run the analysis:

```bash
mamba env create -f environment.yml
conda activate lab1-env
python scripts/analyze.py
```

## R Reproducibility

In RStudio, with the repository root set as the working directory, use the following R commands to restore the required packages and run the analysis.

```r
install.packages("renv")
renv::activate()
renv::load(project = getwd())
renv::restore()
source("scripts/analyze.R")
```

## Docker Reproducibility

From the root of the repository, use the following commands to build and run the Docker image:

```bash
docker build -t lab1-env .
docker run --rm lab1-env
```

## Expected Results

The Python and Docker analyses produced identical summary statistics for the six fictional patients. The R analysis produced consistent results. 

- Number of patients: 6
- Mean age: approximately 55.17 years
- Minimum age: 39 years
- Median age: 56 years
- Maximum age: 72 years

## Python vs R Reproducibility

Python used a Conda environment defined in `environment.yml`, while R used `renv` to record package versions in `renv.lock`. For Python, I recreated the environment using Mamba and reran the analysis script. For R, I restored the packages using `renv::restore()` and successfully reran the analysis in Windows RStudio. Both approaches help make the analysis reproducible by recording the required software packages, and both produced consistent results using the same fictional patient dataset. 
