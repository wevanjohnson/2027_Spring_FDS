library(shiny)

ui <- fluidPage(
  sliderInput("num", "How many numbers?",
              min = 10, max = 1000, value = 100),
  plotOutput("hist")
)

server <- function(input, output, session) {
  output$hist <- renderPlot({
    hist(rnorm(input$num), main = "", xlab = "Value")
  })
}

shinyApp(ui, server)
