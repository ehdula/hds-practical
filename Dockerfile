FROM condaforge/miniforge3:latest
WORKDIR /workspace
COPY environment.yml .
RUN mamba env create -f environment.yml && mamba clean -afy
COPY scripts/analyze.py scripts/analyze.py
COPY data/patients.csv data/patients.csv
CMD ["conda", "run", "--no-capture-output", "-n", "lab1-env", "python", "scripts/analyze.py"]
