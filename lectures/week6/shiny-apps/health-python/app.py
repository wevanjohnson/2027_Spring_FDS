from shiny import App, reactive, render, req, ui
import cdslabs
from functions import latest_table, pick_data, plot_trend

gapminder = cdslabs.load("gapminder")
measures = {"life_expectancy": "Life expectancy (years)",
            "infant_mortality": "Infant deaths per 1,000 births",
            "fertility": "Children per woman"}
countries = sorted(gapminder["country"].unique())

app_ui = ui.page_sidebar(
    ui.sidebar(
        ui.input_selectize(
            "countries", "Countries", countries,
            selected=["India", "South Africa", "United States"],
            multiple=True),
        ui.input_select("measure", "Measure", measures),
        ui.input_slider("years", "Years", min=1960, max=2016,
                        value=(1960, 2016), sep=""),
        ui.download_button("save", "Download the data"),
    ),
    ui.card(ui.card_header(ui.output_text("heading")),
            ui.output_plot("trend")),
    ui.card(ui.card_header("Most recent value"),
            ui.output_table("latest")),
    title="Health around the world",
)


def server(input, output, session):
    @reactive.calc
    def picked():
        req(input.countries())
        return pick_data(gapminder, input.countries(), input.years())

    @render.text
    def heading():
        return measures[input.measure()]

    @render.plot
    def trend():
        return plot_trend(picked(), input.measure())

    @render.table
    def latest():
        return latest_table(picked(), input.measure()).round(1)

    @render.download_button(filename="health.csv")
    def save():
        yield picked().to_csv(index=False)


app = App(app_ui, server)
