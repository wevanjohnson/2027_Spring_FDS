"""An app for this package. It needs shiny and cdslabs."""

import cdslabs
from shiny import App, render, ui

from healthrates import plot_rates, region_rate

murders = cdslabs.load("murders")
regions = sorted(murders["region"].unique())

app_ui = ui.page_fluid(
    ui.panel_title("Rates by region"),
    ui.input_select("region", "Region", regions),
    ui.output_text("rate"),
    ui.output_plot("plot"),
)


def server(input, output, session):
    @render.text
    def rate():
        r = region_rate(murders, input.region())
        return f"{r:.1f} per 100,000 people"

    @render.plot
    def plot():
        return plot_rates(murders).figure


app = App(app_ui, server)
