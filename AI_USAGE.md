# AI Usage
I used ChatGPT (OpenAI) during Lab 1 to help understand reproducible computing concepts, interpret error messages, and review certain commands I found confusing while following the Week 1 and Week 2 practicals. I used the explanations to better understand the steps before running them, and I independently tested the Python, R, and Docker analyses to verify the results. ChatGPT also helped me write and review multiple lines of code and commands throughout the lab, but the two examples below were the most significant interactions I chose to document. 

## Example 1: Docker Troubleshooting

**AI tool:** ChatGPT (OpenAI)

When I tried to build my Docker image, Ubuntu displayed the following error, which I shared with ChatGPT in a screenshot:

```text
The command 'docker' could not be found in this WSL 2 distro.
```

I first used ChatGPT to understand what the error meant before following troubleshooting suggestions. ChatGPT explained that Ubuntu could not access Docker and suggested checking whether Docker Desktop was running before changing settings or reinstalling anything. I accepted this suggestion, opened Docker Desktop, and confirmed that the engine was running. 

I verified the solution by running `docker --version`, which returned 29.7.2. I then successfully ran `docker build -t lab1-env .` and `docker run --rm lab1-env`. I compared the Docker output with the results from `python scripts/analyze.py` in Ubuntu and confirmed that both reported six patients with the same age statistics. 

## Example 2: Understanding R Reproducibility

**AI tool:** ChatGPT (OpenAI)

While working on the R portion of Lab 1, I was confused about how my analysis could be reproducible because I had originally tested it using data stored in a Windows folder, while my project was located in Ubuntu. To better understand how the analysis could work on another computer, I asked ChatGPT the following question: 

```text
How can my R analysis be reproducible if I originally tested it using data stored in a Windows folder, but my final project is located in Ubuntu?
```

ChatGPT explained that the relative path `data/patients.csv` allows R to read the dataset from the project's working directory rather than a specific Windows folder. I accepted this explanation and kept the relative path in my R script. 

I verified the analysis by restoring the packages with `renv::restore()` and successfully running it again in Windows RStudio. I also confirmed that `scripts/analyze.R` and `data/patients.csv` were both present in my Ubuntu project.

