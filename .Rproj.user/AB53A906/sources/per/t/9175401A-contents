# Optimal lag-order

library(dplyr)
library(readxl)
library(tibble)

# USD

OLO_USD <- read_excel("STATA/NEW ER (LOG)/resultsNIUSD.xlsx", sheet = "LAG-LENGTH")

OLO_USD <- select(OLO_USD, lag, SBIC)

OLO_USD$SBIC <- format(round(OLO_USD$SBIC, 4), nsmall = 4)

V_USD <- c("", "*", "", "", "", "", "", "", "", "", "", "", "")
OLO_USD <- add_column(OLO_USD, V_USD, .after = 2)
OLO_USD$SBIC <- with(OLO_USD, paste0(SBIC, V_USD))
OLO_USD <- select(OLO_USD, -"V_USD")

# EUR

OLO_EUR <- read_excel("STATA/NEW ER (LOG)/resultsNIEUR.xlsx", sheet = "LAG-LENGTH")

OLO_EUR <- select(OLO_EUR, SBIC)

OLO_EUR$SBIC <- format(round(OLO_EUR$SBIC, 4), nsmall = 4)

V_EUR <- c("", "*", "", "", "", "", "", "", "", "", "", "", "")
OLO_EUR <- add_column(OLO_EUR, V_EUR, .after = 2)
OLO_EUR$SBIC <- with(OLO_EUR, paste0(SBIC, V_EUR))
OLO_EUR <- select(OLO_EUR, -"V_EUR")

# JPY

OLO_JPY <- read_excel("STATA/NEW ER (LOG)/resultsNIJPY.xlsx", sheet = "LAG-LENGTH")

OLO_JPY <- select(OLO_JPY, SBIC)

OLO_JPY$SBIC <- format(round(OLO_JPY$SBIC, 4), nsmall = 4)

V_JPY <- c("", "*", "", "", "", "", "", "", "", "", "", "", "")
OLO_JPY <- add_column(OLO_JPY, V_JPY, .after = 2)
OLO_JPY$SBIC <- with(OLO_JPY, paste0(SBIC, V_JPY))
OLO_JPY <- select(OLO_JPY, -"V_JPY")

# GBP

OLO_GBP <- read_excel("STATA/NEW ER (LOG)/resultsNIGBP.xlsx", sheet = "LAG-LENGTH")

OLO_GBP <- select(OLO_GBP, SBIC)

OLO_GBP$SBIC <- format(round(OLO_GBP$SBIC, 4), nsmall = 4)

V_GBP <- c("", "*", "", "", "", "", "", "", "", "", "", "", "")
OLO_GBP <- add_column(OLO_GBP, V_GBP, .after = 2)
OLO_GBP$SBIC <- with(OLO_GBP, paste0(SBIC, V_GBP))
OLO_GBP <- select(OLO_GBP, -"V_GBP")

# ALL TOGETHER

OLO_ALL <- cbind(OLO_USD, OLO_EUR, OLO_JPY, OLO_GBP)
colnames(OLO_ALL) <- c("Lags", "USD", "EUR", "JPY", "GBP")
dput(OLO_ALL)