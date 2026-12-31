# Shiny apps from February 10

| Folder | What it is | Run it |
|---|---|---|
| `hello-r/` | The first app, in R | `shiny::runApp("hello-r")` |
| `hello-python/` | The first app, in Python | `cd hello-python`, then `shiny run --reload app.py` |
| `health-r/` | Health around the world, in R | `shiny::runApp("health-r")` |
| `health-python/` | Health around the world, in Python | `cd health-python`, then `shiny run --reload app.py` |

You need our data package, `cdslabs`: <https://github.com/wevanjohnson/cdslabs>. The R app also needs `bslib` and `ggplot2`. For Python, run `pip install -r requirements.txt` in `health-python/`.

The app that lives inside a package is in `../healthrates-r/inst/app/` and `../healthrates-python/src/healthrates/app.py`.
