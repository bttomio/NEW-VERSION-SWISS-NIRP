# SAVRS 
# ID.CHO

# DATA - CHFPAPER

# TIME DUMMIES ####

CHFPAPER$USME <- as.numeric(CHFPAPER$Date >= "2019-08-06")
CHFPAPER$LVIX <- log(CHFPAPER$VIX) 
CHFPAPER$LUSDCHF <- log(CHFPAPER$USDCHF) 
CHFPAPER$LSM <- log(CHFPAPER$SM) 
CHFPAPER$LSMUSD <- log(CHFPAPER$SMUSD) 

# USD ####
# IRDUSDSPOT LVIX LCTR LUSDCHF LSMUSD LSM if NI==1, exog(USME LCTR_3NI IRDUSDSPOT_3NI LSM_3NI LSMUSD_3NI) lags(1/2) small aeq(A1) beq(B1) lutstats

library(Hmisc)
CHFPAPER$LCTR_3NI <- Lag(CHFPAPER$LCTR, +3)
CHFPAPER$IRDUSDSPOT_3NI <- Lag(CHFPAPER$IRDUSDSPOT, +3)
CHFPAPER$LSM_3NI <- Lag(CHFPAPER$LSM, +3)
CHFPAPER$LSMUSD_3NI <- Lag(CHFPAPER$LSMUSD, +3)

library(dplyr)
USD_var_exog <- select(CHFPAPER, LCTR_3NI, IRDUSDSPOT_3NI, LSM_3NI, LSMUSD_3NI)
USD_var_endog <- select(CHFPAPER, IRDUSDSPOT, LVIX, LCTR, LUSDCHF, LSMUSD, LSM)

CHFPAPER_USD <- vars::VAR(USD_var_endog, p = 2, exogen = USD_var_exog)

# ROBUSTNESS OF THE VAR MODEL

library(svars)
roots(CHFPAPER_USD) # OK
CHFPAPER_USD_NT <- normality.test(CHFPAPER_USD)
print(CHFPAPER_USD_NT)
CHFPAPER_USD_ST <- serial.test(CHFPAPER_USD)
CHFPAPER_USD_ST # NO AUTOCORRELATION
plot(stability(CHFPAPER_USD, type = "OLS-CUSUM"), nc = 2) # OK

# SVAR

CHFPAPER_USD_CHOL <- id.chol(CHFPAPER_USD)
summary(CHFPAPER_USD_CHOL)

# IRF (WEIRD RESULTS!!!!!!! CHECK AGAIN)

CHFPAPER_USD_CHOL_IRF <- irf(CHFPAPER_USD_CHOL, n.ahead = 40)
plot(CHFPAPER_USD_CHOL_IRF, scales = 'free_y')
CHF_M2 <- plot(IRFBOOT_M2_CHF)#, lowerq = 0.16, upperq = 0.84, percentile = 'hall')


cores <- parallel::detectCores() - 1
IRFBOOT_M1_CHF <- wild.boot(SF_M1_CHF, n.ahead = 20, nboot = 1000, nc = cores)
CHF_M1 <- plot(IRFBOOT_M1_CHF)#, percentile = 'hall')
summary(IRFBOOT_M1_CHF)
