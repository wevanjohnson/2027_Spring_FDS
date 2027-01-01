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
| 6 | [healthrates-python](../lectures/week6/healthrates-python), a finished package | `lectures/week6/packages.qmd` |
| 6 | [shiny-apps](../lectures/week6/shiny-apps), working apps in both languages | `lectures/week6/shiny.qmd` |
| 7 | [plotting.ipynb](week7/plotting.ipynb) | `lectures/week7/` (all three lectures) |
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
The datasets are in our own package, [cdslabs](https://github.com/wevanjohnson/cdslabs), which works in both R and Python, so both languages use identical data. The requirements file installs it. Load data by name:

```python
import cdslabs
murders = cdslabs.load("murders")
cdslabs.datasets()          # list everything
```

The [cdslabs page](https://github.com/wevanjohnson/cdslabs/tree/main/python) gives the sources.

Note: Python and R use different random number generators, so some numbers will differ slightly from the R slides.
