# LM TEST STATA

# Optimal lag-order

library(dplyr)
library(readxl)
library(tibble)

# USD

LM_USD <- read_excel("STATA/NEW ER (LOG)/resultsNIUSD.xlsx", sheet = "ROBUST", col_names = F)

colnames(LM_USD) <- c("Lags", "", "", "USD")

LM_USD$USD <- format(round(LM_USD$USD, 4), nsmall = 4)

LM_USD <- select(LM_USD, Lags, USD)

L_USD <- c("", "*", "", "", "", "", "", "", "", "", "", "")
LM_USD <- add_column(LM_USD, L_USD, .after = 2)
LM_USD$USD <- with(LM_USD, paste0(USD, L_USD))
LM_USD <- select(LM_USD, -"L_USD")

# EUR

LM_EUR <- read_excel("STATA/NEW ER (LOG)/resultsNIEUR.xlsx", sheet = "ROBUST", col_names = F)

colnames(LM_EUR) <- c("Lags", "", "", "EUR")

LM_EUR$EUR <- format(round(LM_EUR$EUR, 4), nsmall = 4)

LM_EUR <- select(LM_EUR, EUR)

L_EUR <- c("", "*", "", "", "", "", "", "", "", "", "", "")
LM_EUR <- add_column(LM_EUR, L_EUR, .after = 2)
LM_EUR$EUR <- with(LM_EUR, paste0(EUR, L_EUR))
LM_EUR <- select(LM_EUR, -"L_EUR")

# JPY

LM_JPY <- read_excel("STATA/NEW ER (LOG)/resultsNIJPY.xlsx", sheet = "ROBUST", col_names = F)

colnames(LM_JPY) <- c("Lags", "", "", "JPY")

LM_JPY$JPY <- format(round(LM_JPY$JPY, 4), nsmall = 4)

LM_JPY <- select(LM_JPY, JPY)

L_JPY <- c("", "*", "", "", "", "", "", "", "", "", "", "")
LM_JPY <- add_column(LM_JPY, L_JPY, .after = 2)
LM_JPY$JPY <- with(LM_JPY, paste0(JPY, L_JPY))
LM_JPY <- select(LM_JPY, -"L_JPY")

# GBP

LM_GBP <- read_excel("STATA/NEW ER (LOG)/resultsNIGBP.xlsx", sheet = "ROBUST", col_names = F)

colnames(LM_GBP) <- c("Lags", "", "", "GBP")

LM_GBP$GBP <- format(round(LM_GBP$GBP, 4), nsmall = 4)

LM_GBP <- select(LM_GBP, GBP)

L_GBP <- c("*", "", "", "", "", "", "", "", "", "", "", "")
LM_GBP <- add_column(LM_GBP, L_GBP, .after = 2)
LM_GBP$GBP <- with(LM_GBP, paste0(GBP, L_GBP))
LM_GBP <- select(LM_GBP, -"L_GBP")

# MERGE TOGETHER

LM_ALL <- cbind(LM_USD, LM_EUR, LM_JPY, LM_GBP)
dput(LM_ALL)

