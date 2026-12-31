# Python materials

FDS is taught in **both R and Python**, using the **Positron** IDE (https://positron.posit.co), which runs both languages side by side.
Each lecture in `lectures/weekN/` has a Python version here that follows it section by section.

| Week | Notebook | R lecture |
|---|---|---|
| 1 | [course_introduction.ipynb](week1/course_introduction.ipynb) | `lectures/week1/course_introduction.qmd` |
| 1 | [my_first_script.py](../lectures/week1/my-first-project/my_first_script.py) | `lectures/week1/positron.qmd` |
| 1 | [coding_basics.ipynb](week1/coding_basics.ipynb) | `lectures/week1/coding_basics.qmd` |
| 2 | [programming_basics.ipynb](week2/programming_basics.ipynb) | `lectures/week2/programming_basics.qmd` |
| 4 | [advanced_programming.ipynb](week4/advanced_programming.ipynb) | `lectures/week4/advanced_programming.qmd` |
| 5 | [my_first_report.qmd](week5/my_first_report.qmd) | `lectures/week5/quarto.qmd` |
| 5 | [data_structures.ipynb](week5/data_structures.ipynb) | `lectures/week5/data_structures.qmd` |
| 5 | [data_wrangling.ipynb](week5/data_wrangling.ipynb) | `lectures/week5/data_wrangling.qmd` |
| 8 | [open_science.ipynb](week8/open_science.ipynb) | `lectures/week8/open_science.qmd` |

## Setup (in Positron)
1. Install Positron, R, and Python 3.
2. Open the course folder in Positron, then in the Terminal create a virtual environment and install the requirements:
```bash
python3 -m venv .venv
source .venv/bin/activate        # Windows: .venv\Scripts\activate
pip install -r python/requirements.txt
```
3. Select `.venv` as the Python interpreter (interpreter picker, top right of Positron). Notebooks then run directly in Positron.

macOS doesn't include a bare `pip` command, and Homebrew Python blocks system-wide installs; the venv handles both. If `python3` isn't found, install it with `xcode-select --install` or `brew install python`.

## Data
`data/` holds CSV exports of the datasets used in lecture, so R and Python use identical data. In R, the same datasets are in our package, [cdslabs](https://github.com/wevanjohnson/cdslabs), where each help page gives the source. You can also install `cdslabs` for Python and load data by name; see its [Python page](https://github.com/wevanjohnson/cdslabs/tree/main/python).

Homework 3 and 4 also use datasets that come with R: `airquality`, `co2` (one row per year), `chickweight`, `bod`, `eustockmarkets`, `dnase`, `formaldehyde`, `orange`, and `ucbadmissions` (one column per department). Each has a help page in R with its source, for example `?airquality`. `nhanes.csv` has six columns from the [NHANES](https://CRAN.R-project.org/package=NHANES) R package; the survey data are from the US National Center for Health Statistics.

`tb_microbiome_counts.csv` and `tb_microbiome_samples.csv` are the airway microbiome data from `cdslabs` (Botero et al. 2014, *Microbiome* 2:29). `clinic_visits.csv` is a small made-up file with common data entry problems, also in `cdslabs`. `gapminder.csv` and `fertility-two-countries-example.csv` are from [Gapminder](https://www.gapminder.org), as prepared for `dslabs`.

Note: Python and R use different random number generators, so some numbers will differ slightly from the R slides.
