# Air Quality, Water Quality, and Environmental Trend Analysis
#
# Educational R workflow using synthetic monitoring data.
# Designed for Environmental Science articles on monitoring, thresholds,
# exposure, public health, and reproducible environmental reporting.

set.seed(42)

monitoring_data <- data.frame(
  date = seq.Date(from = as.Date("2016-01-01"), to = as.Date("2025-12-01"), by = "month")
)

monitoring_data$year <- as.integer(format(monitoring_data$date, "%Y"))
monitoring_data$month <- as.integer(format(monitoring_data$date, "%m"))

# Synthetic seasonal pattern plus long-term decline and noise.
monitoring_data$pm25_ug_m3 <- 12 +
  3 * sin(2 * pi * monitoring_data$month / 12) -
  0.25 * (monitoring_data$year - 2016) +
  rnorm(nrow(monitoring_data), mean = 0, sd = 1.2)

monitoring_data$reference_threshold_ug_m3 <- 9

annual_summary <- aggregate(
  pm25_ug_m3 ~ year,
  data = monitoring_data,
  FUN = mean
)

trend_model <- lm(pm25_ug_m3 ~ year, data = annual_summary)
print(summary(trend_model))

dir.create("articles/r-environmental-statistics-trend-analysis/outputs", recursive = TRUE, showWarnings = FALSE)

write.csv(
  annual_summary,
  "articles/r-environmental-statistics-trend-analysis/outputs/annual_pm25_summary.csv",
  row.names = FALSE
)

png("articles/r-environmental-statistics-trend-analysis/outputs/pm25_trend.png", width = 900, height = 600)
plot(
  annual_summary$year,
  annual_summary$pm25_ug_m3,
  type = "b",
  xlab = "Year",
  ylab = "Annual mean PM2.5 (micrograms per cubic meter)",
  main = "Synthetic Environmental Monitoring Trend"
)
abline(trend_model, lwd = 2)
dev.off()
