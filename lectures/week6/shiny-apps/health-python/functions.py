"""The work: no Shiny here, so each function can be tested on its own."""

import matplotlib.pyplot as plt


def pick_data(data, countries, years):
    return data[data["country"].isin(countries)
                & data["year"].between(years[0], years[1])]


def plot_trend(data, measure):
    fig, ax = plt.subplots()
    data = data.dropna(subset=[measure])
    for country, d in data.groupby("country"):
        ax.plot(d["year"], d[measure], label=country)
    ax.set_xlabel("Year", fontsize=8)
    ax.tick_params(labelsize=7)
    if len(data) > 0:
        ax.legend(frameon=False, fontsize=7, loc="center left",
                  bbox_to_anchor=(1, 0.5))
    return fig


def latest_table(data, measure):
    data = data.dropna(subset=[measure])
    data = data.sort_values("year").groupby("country").tail(1)
    data = data.sort_values("country")[["country", "year", measure]]
    return data.set_axis(["Country", "Latest year", "Value"], axis=1)
