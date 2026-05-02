############################################################
# Statistical Computation Project
# Time Series Analysis of Marriage and Divorce in Iran
# Years: 1358–1399 (Iranian calendar)
# Language: R
#
# Reconstructed from the original project report.
############################################################

# -----------------------------
# 1. Packages
# -----------------------------
# MASS is used for Box-Cox analysis.
# Uncomment the next line if MASS is not installed.
# install.packages("MASS")

library(MASS)

# -----------------------------
# 2. Data
# -----------------------------

Marriage <- c(
  302667, 337119, 294499, 353944, 410799, 384876, 408282, 340342,
  346652, 361945, 458708, 454963, 448851, 422457, 463487, 453671,
  462855, 479263, 511401, 531490, 611073, 646498, 640710, 650960,
  681034, 602347, 787818, 778023, 841107, 881592, 890208, 891627,
  874792, 829968, 774513, 724324, 685352, 704716, 608867, 550565,
  533174, 556731
)

Divorce <- c(
  21170, 23987, 24423, 31221, 35867, 35178, 38983, 35211,
  33433, 33114, 33943, 37827, 39336, 33983, 29312, 32706,
  34738, 37817, 41816, 42391, 51044, 53797, 60559, 67256,
  72359, 63125, 84241, 94040, 99852, 110510, 125747, 137200,
  142841, 150324, 155369, 163569, 163765, 181049, 179709,
  175614, 176814, 183193
)

DataMarriage <- data.frame(Marriage)
DataDivorce <- data.frame(Divorce)

Marriage.ts <- ts(Marriage, start = 1358, frequency = 1)
Divorce.ts <- ts(Divorce, start = 1358, frequency = 1)

# -----------------------------
# 3. Helper Functions
# -----------------------------

moving_average_plot <- function(series, title_text) {
  ma_3  <- filter(series, rep(1 / 3, 3))
  ma_5  <- filter(series, rep(1 / 5, 5))
  ma_11 <- filter(series, rep(1 / 11, 11))
  ma_15 <- filter(series, rep(1 / 15, 15))

  plot(series, main = title_text, ylab = "Log values", xlab = "Year")
  lines(ma_3, col = "blue")
  lines(ma_5, col = "red")
  lines(ma_11, col = "green")
  lines(ma_15, col = "orange")
  legend(
    "topleft",
    legend = c("Original log series", "MA(3)", "MA(5)", "MA(11)", "MA(15)"),
    col = c("black", "blue", "red", "green", "orange"),
    lty = 1,
    cex = 0.8
  )
}

analyze_series <- function(data, series_name, ar_order, forecast_horizon = 5) {
  cat("\n============================================================\n")
  cat("Analysis for:", series_name, "\n")
  cat("============================================================\n")

  ts_data <- ts(data, start = 1358, frequency = 1)
  log_data <- log(ts_data)

  cat("\nSummary of original series:\n")
  print(summary(ts_data))

  # Exploratory plots
  par(mfrow = c(2, 1))
  plot(ts_data, main = paste(series_name, "Original Time Series"), ylab = series_name, xlab = "Year")
  plot(log_data, main = paste(series_name, "Log-Transformed Series"), ylab = paste("log", series_name), xlab = "Year")

  # Box-Cox plot
  par(mfrow = c(1, 1))
  boxcox(ts_data ~ 1, main = paste("Box-Cox Plot for", series_name))

  # Moving average plot
  moving_average_plot(log_data, paste("Moving Averages for", series_name))

  # First difference plot
  plot(diff(log_data), main = paste("First Difference of Log", series_name), ylab = "Difference", xlab = "Year")

  # ACF and PACF
  par(mfrow = c(2, 1))
  acf(log_data, main = paste("ACF of Log", series_name))
  pacf(log_data, main = paste("PACF of Log", series_name))

  cat("\nACF values up to lag 16:\n")
  print(acf(log_data, lag.max = 16, plot = FALSE))

  # ARIMA model fitting
  fit <- arima(log_data, order = c(ar_order, 0, 0), method = "ML")

  cat("\nARIMA model summary:\n")
  print(fit)

  cat("\nModel coefficients:\n")
  print(coef(fit))

  cat("\nVariance-covariance matrix:\n")
  print(vcov(fit))

  cat("\nConfidence intervals for model parameters:\n")
  print(confint(fit))

  # Diagnostics
  tsdiag(fit)

  cat("\nShapiro-Wilk normality test for residuals:\n")
  print(shapiro.test(resid(fit)))

  # Forecasting on log scale
  forecast_result <- predict(fit, n.ahead = forecast_horizon)

  cat("\nForecast on log scale:\n")
  print(forecast_result)

  # Convert forecast back to original scale
  predicted_values <- exp(forecast_result$pred)
  standard_errors <- forecast_result$se

  forecast_table <- data.frame(
    Year = seq(1400, length.out = forecast_horizon),
    Forecast_Log_Scale = as.numeric(forecast_result$pred),
    Standard_Error_Log_Scale = as.numeric(standard_errors),
    Forecast_Original_Scale = as.numeric(predicted_values)
  )

  cat("\nForecast table:\n")
  print(forecast_table)

  invisible(list(
    time_series = ts_data,
    log_series = log_data,
    model = fit,
    forecast = forecast_result,
    forecast_table = forecast_table
  ))
}

# General forecasting function reconstructed from the report.
# It fits separate ARIMA models for marriage and divorce and returns forecasts.
marriage_divorce_forecast <- function(
  marriage_data, p1, d1, q1, n1,
  divorce_data, p2, d2, q2, n2,
  start_year = 1358
) {
  marriage_ts <- ts(marriage_data, start = start_year, frequency = 1)
  divorce_ts <- ts(divorce_data, start = start_year, frequency = 1)

  marriage_log <- log(marriage_ts)
  divorce_log <- log(divorce_ts)

  marriage_fit <- arima(marriage_log, order = c(p1, d1, q1), method = "ML")
  divorce_fit <- arima(divorce_log, order = c(p2, d2, q2), method = "ML")

  future_marriage <- predict(marriage_fit, n.ahead = n1)
  future_divorce <- predict(divorce_fit, n.ahead = n2)

  marriage_forecast_table <- data.frame(
    Year = seq(1400, length.out = n1),
    Forecast_Log_Scale = as.numeric(future_marriage$pred),
    Standard_Error_Log_Scale = as.numeric(future_marriage$se),
    Forecast_Original_Scale = as.numeric(exp(future_marriage$pred))
  )

  divorce_forecast_table <- data.frame(
    Year = seq(1400, length.out = n2),
    Forecast_Log_Scale = as.numeric(future_divorce$pred),
    Standard_Error_Log_Scale = as.numeric(future_divorce$se),
    Forecast_Original_Scale = as.numeric(exp(future_divorce$pred))
  )

  return(list(
    marriage_model = marriage_fit,
    divorce_model = divorce_fit,
    marriage_forecast = future_marriage,
    divorce_forecast = future_divorce,
    marriage_forecast_table = marriage_forecast_table,
    divorce_forecast_table = divorce_forecast_table
  ))
}

# -----------------------------
# 4. Run Analysis
# -----------------------------

# According to the original project report:
# Marriage: AR(9)
# Divorce: AR(10)

marriage_results <- analyze_series(
  data = Marriage,
  series_name = "Marriage",
  ar_order = 9,
  forecast_horizon = 5
)

divorce_results <- analyze_series(
  data = Divorce,
  series_name = "Divorce",
  ar_order = 10,
  forecast_horizon = 5
)

combined_results <- marriage_divorce_forecast(
  marriage_data = Marriage,
  p1 = 9,
  d1 = 0,
  q1 = 0,
  n1 = 5,
  divorce_data = Divorce,
  p2 = 10,
  d2 = 0,
  q2 = 0,
  n2 = 5
)

cat("\n============================================================\n")
cat("Combined forecast results\n")
cat("============================================================\n")

cat("\nMarriage forecast table:\n")
print(combined_results$marriage_forecast_table)

cat("\nDivorce forecast table:\n")
print(combined_results$divorce_forecast_table)
