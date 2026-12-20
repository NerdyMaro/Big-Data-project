# Football Data Analysis: UEFA Champions League 2025 Players

Statistical analysis and player clustering of UEFA Champions League 2025 player statistics, written in R for the **Big Data Analytics** course (Academic Year 2025–2026).

## Team

| Name                     | ID      |
| ------------------------ | ------- |
| Ahmed Mohamed Emara      | 24P0359 |
| Hajar Mohammed Ammar     | 24P0217 |
| Mohamed Fawzy Elsherbiny | 23P0447 |

**Supervised by:** T.A Akram Tarek Mohammed

## What's inside

- Data import, merging and cleaning of the player, team and stats CSV files
- Exploratory visualisations (age, positions, goals, assists, passing accuracy, top scorers/teams)
- Hypothesis testing: t-test / Wilcoxon and ANOVA
- Linear regression (train/test split)
- K-means clustering of players (K = 5)

## Project structure

```
data/        raw CSVs + cleaned, train and test datasets
src/         R scripts for each step of the analysis
run_all.R    runs every script in order and saves logs and plots
figs/        figures used in the report (generated)
output/      logs and plots from run_all.R (generated)
report.tex   project report (LaTeX) -> report.pdf
presentation.pptx
```

## How to run

Open `Big Data project.Rproj` in RStudio (or set the working directory to the project root) and run:

```r
source("run_all.R")
```

This runs the scripts in `src/` in order:

1. `importing.R`
2. `cleaningNpreprocessing.R`
3. `spiltting Data.R`
4. `visualising.R`
5. `T-testing.R`
6. `Anova.R`
7. `regression.R`
8. `k-meanClustring.R`

Logs are written to `output/logs/`, plots to `output/plots/`, and the report figures are copied to `figs/`.

## Report

The full write-up (dataset description, cleaning, visualisations, hypothesis tests, models and findings) is in [report.pdf](report.pdf).
