library(shiny)
library(healthrates)

murders <- cdslabs::murders

ui <- fluidPage(
  titlePanel("Rates by region"),
  selectInput("region", "Region", levels(murders$region)),
  textOutput("rate"),
  plotOutput("plot")
)

server <- function(input, output, session) {
  output$rate <- renderText({
    paste(round(region_rate(murders, input$region), 1),
          "per 100,000 people")
  })
  output$plot <- renderPlot(plot_rates(murders))
}

shinyApp(ui, server)
