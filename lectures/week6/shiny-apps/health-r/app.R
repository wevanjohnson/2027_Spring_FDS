library(shiny)
library(bslib)
library(ggplot2)
library(cdslabs)

measures <- c("Life expectancy (years)" = "life_expectancy",
              "Infant deaths per 1,000 births" = "infant_mortality",
              "Children per woman" = "fertility")
countries <- levels(gapminder$country)

ui <- page_sidebar(
  title = "Health around the world",
  sidebar = sidebar(
    selectInput("countries", "Countries", countries,
                selected = c("India", "South Africa", "United States"),
                multiple = TRUE),
    selectInput("measure", "Measure", measures),
    sliderInput("years", "Years", min = 1960, max = 2016,
                value = c(1960, 2016), sep = ""),
    downloadButton("save", "Download the data")
  ),
  card(card_header(textOutput("title")), plotOutput("trend")),
  card(card_header("Most recent value"), tableOutput("latest"))
)

server <- function(input, output, session) {
  picked <- reactive({
    validate(need(input$countries, "Choose at least one country."))
    pick_data(gapminder, input$countries, input$years)
  })

  output$title <- renderText(names(measures)[measures == input$measure])
  output$trend <- renderPlot(plot_trend(picked(), input$measure))
  output$latest <- renderTable(latest_table(picked(), input$measure),
                               digits = 1)

  output$save <- downloadHandler(
    filename = "health.csv",
    content = function(file) write.csv(picked(), file, row.names = FALSE)
  )
}

shinyApp(ui, server)
