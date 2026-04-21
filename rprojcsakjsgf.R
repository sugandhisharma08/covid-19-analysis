install.packages("dplyr")
install.packages("ggplot2")

library(dplyr)
library(ggplot2)

# Load dataset
data <- read.csv("owid-covid-data.csv")

# Convert date column
data$date <- as.Date(data$date)

# Filter India data
india_data <- data %>%
  filter(location == "India")

# Remove missing values
india_data <- india_data %>%
  filter(!is.na(total_cases), !is.na(total_deaths))

# Sort data by date
india_data <- india_data %>%
  arrange(date)

# For Cases Trend Graph
ggplot(india_data, aes(x = date, y = total_cases)) +
  geom_line(color = "#2C7BE5", linewidth = 1) +
  labs(title = "Total COVID-19 Cases in India",
       x = "Date",
       y = "Total Cases") +
  theme_minimal()

# For Death Trend Graph
ggplot(india_data, aes(x = date, y = total_deaths)) +
  geom_line(color = "red", linewidth = 1) +
  labs(title = "Total COVID-19 Deaths in India",
       x = "Date",
       y = "Total Deaths") +
  theme_minimal()



# For Death Rate Calculation + Graph

# Create death rate column
india_data <- india_data %>%
  mutate(death_rate = total_deaths / total_cases)
# Plot death rate
ggplot(india_data, aes(x = date, y = death_rate)) +
  geom_line(color = "purple", linewidth = 1) +
  labs(title = "COVID-19 Death Rate in India",
       x = "Date",
       y = "Death Rate") +
  theme_minimal()

# For Country Comparison
selected_data <- data %>%
  filter(location %in% c("India", "United States", "Brazil")) %>%
  filter(!is.na(total_cases))
ggplot(selected_data, aes(x = date, y = total_cases, color = location)) +
  geom_line(linewidth = 1) +
  labs(title = "COVID-19 Cases Comparison",
       x = "Date",
       y = "Total Cases",
       color = "Country") +
  theme_minimal()



