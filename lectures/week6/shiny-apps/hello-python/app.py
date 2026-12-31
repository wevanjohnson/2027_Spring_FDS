from shiny import App, render, ui
import matplotlib.pyplot as plt
import numpy as np

app_ui = ui.page_fluid(
    ui.input_slider("num", "How many numbers?",
                    min=10, max=1000, value=100),
    ui.output_plot("hist"),
)

def server(input, output, session):
    @render.plot
    def hist():
        fig, ax = plt.subplots()
        ax.hist(np.random.normal(size=input.num()))
        return fig

app = App(app_ui, server)
