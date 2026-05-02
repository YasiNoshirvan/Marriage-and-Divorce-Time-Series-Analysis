# Marriage and Divorce Time Series Analysis in Iran

This repository contains a statistical computation project developed in **R** for analyzing the trend of marriage and divorce in Iran from **1358 to 1399** in the Iranian calendar.

The project applies time series analysis to model historical marriage and divorce data, fit appropriate ARIMA models, check model assumptions, and forecast future trends.

---

## 📌 Project Overview

Marriage and divorce are important social and demographic indicators that can affect population growth, social planning, and long-term policy decisions.

The purpose of this project is to analyze the historical trend of marriage and divorce in Iran and forecast their values for the next five years using statistical time series models.

The analysis was performed separately for:

- **Marriage data**
- **Divorce data**

---

## 🎯 Objectives

- Analyze annual marriage and divorce data in Iran.
- Convert raw observations into time series objects in R.
- Study trend and variance behavior over time.
- Apply logarithmic transformation to stabilize variance.
- Use moving averages to visualize long-term trends.
- Identify suitable autoregressive time series models.
- Fit ARIMA models to the transformed series.
- Perform residual diagnostics and normality checks.
- Forecast marriage and divorce trends for the next five years.

---

## 📊 Dataset

The dataset includes annual counts of marriage and divorce in Iran from **1358 to 1399**.

The data was collected from the **Statistical Center of Iran** and manually entered into R as numerical vectors.

Two separate time series were analyzed:

| Series | Period | Number of Observations |
|---|---:|---:|
| Marriage | 1358–1399 | 42 |
| Divorce | 1358–1399 | 42 |

---

## 🛠️ Methods

The project follows a classical time series modeling workflow:

1. Data entry and preparation
2. Conversion to R `ts` objects
3. Summary statistics and visualization
4. Box-Cox analysis
5. Log transformation
6. Moving average smoothing
7. First differencing for trend inspection
8. ACF and PACF analysis
9. ARIMA model fitting
10. Model diagnostics using residual analysis
11. Shapiro-Wilk normality test for residuals
12. Forecasting future values

---

## 📈 Models

Based on the ACF and PACF analysis, the following autoregressive models were fitted:

| Series | Selected Model |
|---|---|
| Marriage | AR(9) / ARIMA(9, 0, 0) |
| Divorce | AR(10) / ARIMA(10, 0, 0) |

The models were fitted using the `arima()` function in R with the **maximum likelihood method**.

---

## 🔍 Main Findings

The analysis showed that:

- The marriage time series shows an overall decreasing trend in the forecast period.
- The divorce time series shows an overall increasing trend in the forecast period.
- Residual diagnostics supported the adequacy of the fitted models.
- Shapiro-Wilk tests suggested that the residuals were approximately normal for both fitted models.

These findings suggest that decreasing marriage rates and increasing divorce rates may have important demographic and social implications.

---

## 💻 Technologies Used

- R
- Time Series Analysis
- ARIMA Modeling
- Box-Cox Transformation
- Moving Average Smoothing
- ACF / PACF Analysis
- Residual Diagnostics
- Forecasting

---

## ▶️ How to Run

1. Clone the repository:

```bash
git clone https://github.com/YasiNoshirvan/REPOSITORY-NAME.git
```

2. Open the project folder:

```bash
cd REPOSITORY-NAME
```

3. Run the R script:

```r
source("marriage_divorce_time_series.R")
```

The script will:

- Load the data
- Plot the original and transformed time series
- Fit ARIMA models
- Run diagnostic tests
- Print forecast results

---

## 📂 Project Files

| File | Description |
|---|---|
| `marriage_divorce_time_series.R` | Reconstructed R source code for the full analysis |
| `statistical calculation project.pdf` | Original project report |

---

## 📚 Course Information

**Course:** Statistical Computation  
**Project Topic:** Time Series Analysis of Marriage and Divorce in Iran  
**Programming Language:** R  
**Main Concepts:** ARIMA, time series forecasting, residual diagnostics, statistical modeling

---

## 👥 Authors

- Yasaman Noshirvanbaboli
- Mobina Norouzi Niko

---

## ⚠️ Note

This project was developed as an academic statistical computation project.  
The forecasts are based on historical data and fitted statistical models, so they should be interpreted as educational and analytical results rather than official demographic predictions.

---

## 📬 Contact

**Yasaman Noshirvanbaboli**  
GitHub: [YasiNoshirvan](https://github.com/YasiNoshirvan)
