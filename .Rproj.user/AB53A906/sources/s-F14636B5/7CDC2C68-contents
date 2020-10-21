# UNIT ROOT TESTS (PP, ERS, ZA) / STATIONARITY TESTS (KPSS)

library(urca)
library(dplyr)
library(ggplot2)

UR_CHF_temp <- CHFHF

UR_CHF_temp$CT <- (UR_CHF_temp$Short - UR_CHF_temp$Long)/UR_CHF_temp$OI
UR_CHF_temp$CTD <- UR_CHF_temp$Short - UR_CHF_temp$Long
UR_CHF_temp$CTR <- UR_CHF_temp$Short/UR_CHF_temp$Long
UR_CHF_temp$LCTR <- log(UR_CHF_temp$Short/UR_CHF_temp$Long)
UR_CHF_temp$IRDUSD <- UR_CHF_temp$CHFIR - UR_CHF_temp$USDIR
UR_CHF_temp$IRDEUR <- UR_CHF_temp$CHFIR - UR_CHF_temp$EURIR
UR_CHF_temp$IRDGBP <- UR_CHF_temp$CHFIR - UR_CHF_temp$GBPIR
UR_CHF_temp$IRDJPY <- UR_CHF_temp$CHFIR - UR_CHF_temp$JPYIR
UR_CHF_temp$IRDUSDSPOT <- UR_CHF_temp$SPOTIRCHF - UR_CHF_temp$SPOTIRUSD
UR_CHF_temp$IRDEURSPOT <- UR_CHF_temp$SPOTIRCHF - UR_CHF_temp$SPOTIREUR
UR_CHF_temp$IRDGBPSPOT <- UR_CHF_temp$SPOTIRCHF - UR_CHF_temp$SPOTIRGBP
UR_CHF_temp$IRDJPYSPOT <- UR_CHF_temp$SPOTIRCHF - UR_CHF_temp$SPOTIRJPY
UR_CHF_temp$IRDUSDLT <- UR_CHF_temp$LT12MIRCHF - UR_CHF_temp$LT12MIRUSD
UR_CHF_temp$IRDEURLT <- UR_CHF_temp$LT12MIRCHF - UR_CHF_temp$LT12MIREUR
UR_CHF_temp$IRDGBPLT <- UR_CHF_temp$LT12MIRCHF - UR_CHF_temp$LT12MIRGBP
UR_CHF_temp$IRDJPYLT <- UR_CHF_temp$LT12MIRCHF - UR_CHF_temp$LT12MIRJPY

## CHFHF ####

UR_CHF_temp <- dplyr::select(UR_CHF_temp, -c(OI, Long, Short, USDIR, JPYIR, GBPIR, EURIR, SPOTIRCHF, ONEWIRCHF, ONEMIRCHF, TWOMIRCHF, THREEMIRCHF,
                                      SIXMIRCHF, SPOTIRUSD, LT12MIRUSD, ONEWIRUSD, ONEMIRUSD, TWOMIRUSD, THREEMIRUSD, SIXMIRUSD,
                                      SPOTIREUR, LT12MIREUR, ONEWIREUR, ONEMIREUR, TWOMIREUR, THREEMIREUR, SIXMIREUR,
                                      SPOTIRGBP, LT12MIRGBP, ONEWIRGBP, ONEMIRGBP, TWOMIRGBP, THREEMIRGBP, SIXMIRGBP,
                                      SPOTIRJPY, LT12MIRJPY, ONEWIRJPY, ONEMIRJPY, TWOMIRJPY, THREEMIRJPY, SIXMIRJPY))

# FIRST-DIFFERENCE

CHFHF_FD1 <- UR_CHF_temp
CHFHF_FD2 <- UR_CHF_temp
CHFHF_FD1$dSM1 <- c(NA, diff(CHFHF_FD1$SM))
CHFHF_FD1$dSMUSD1 <- c(NA, diff(CHFHF_FD1$SMUSD))
CHFHF_FD1$dLCTR1 <- c(NA, diff(CHFHF_FD1$LCTR))
CHFHF_FD1$dIRDUSDSPOT1 <- c(NA, diff(CHFHF_FD1$IRDUSDSPOT))
CHFHF_FD2$dSM2 <- c(NA, diff(CHFHF_FD2$SM, lags = 2))
CHFHF_FD2$dSMUSD2 <- c(NA, diff(CHFHF_FD2$SMUSD, lags = 2))
CHFHF_FD2$dLCTR2 <- c(NA, diff(CHFHF_FD2$LCTR, lags = 2))
CHFHF_FD2$dIRDUSDSPOT2 <- c(NA, diff(CHFHF_FD2$IRDUSDSPOT, lags = 2))

# AVOID COVID CRISIS 2020-03-03 (FOLLOWING USDIR)

UR_CHF_temp <- subset(UR_CHF_temp, Date >= "2014-12-18" & Date <= "2020-03-03") #%>%
#  dplyr::select(-Date)

# PLOTS

ggplot(UR_CHF_temp, aes(x = Date, y = CHFIR)) + geom_line() # TREND
ggplot(UR_CHF_temp, aes(x = Date, y = EER)) + geom_line() # TREND
ggplot(UR_CHF_temp, aes(x = Date, y = ER)) + geom_line() # TREND
ggplot(UR_CHF_temp, aes(x = Date, y = LCTR)) + geom_line() # TREND
ggplot(CHFHF, aes(x = Date, y = log(Short/Long))) + geom_line() # TREND

UR_CHF_temp <- dplyr::select(UR_CHF_temp, -Date)

# PP ####
# Works better in small samples (Pflaff)

UR_CHF <- lapply(
  UR_CHF_temp,
  function(x){
    ur.pp(x, type = "Z-tau", model = "trend", lags = "short")
  }
)

URT <- lapply(UR_CHF, function(x) x@teststat)
Variables <- names(UR_CHF_temp) %>%
  data.frame()
URT <- data.frame("Z-tau statistic" = matrix(unlist(URT), nrow=length(URT), byrow=T),stringsAsFactors=FALSE) %>%
  append(Variables, after=0) %>%
  data.frame()
URT$`I($d$)` <- ifelse(URT$Z.tau.statistic < -3.995269, "I(0), 1%",
                       ifelse(URT$Z.tau.statistic < -3.427747, "I(0), 5%",
                              ifelse(URT$Z.tau.statistic < -3.136926, "I(0), 10%", "I(1)")))
colnames(URT) <- c("Variables", "Z-tau statistic", "I($d$), sig. level")
URT$`Z-tau statistic` <- format(round(URT$`Z-tau statistic`, digits=2), nsmall = 2) 

# ERS ####

CHF_ERS <- lapply(
  UR_CHF_temp,
  function(x){
    ur.ers(x, type = "P-test", model = "trend", lag.max = 6)
  }
)

UR_CHF_ERS <- lapply(CHF_ERS, function(x) x@teststat)
UR_CHF_ERS <- data.frame("P-test statistic" = matrix(unlist(UR_CHF_ERS), nrow=length(UR_CHF_ERS), byrow=T),stringsAsFactors=FALSE) %>%
  append(Variables, after=0) %>%
  data.frame()
UR_CHF_ERS$`I($d$)` <- ifelse(UR_CHF_ERS$P.test.statistic < 3.96, "I(0), 1%",
                              ifelse(UR_CHF_ERS$P.test.statistic < 5.62, "I(0), 5%",
                                     ifelse(UR_CHF_ERS$P.test.statistic < 6.89, "I(0), 10%", "I(1)")))
UR_CHF_ERS_lag <- lapply(CHF_ERS, function(x) x@lag)
UR_CHF_ERS_lag <- UR_CHF_ERS_lag %>%
  data.frame("Lags" = matrix(unlist(UR_CHF_ERS_lag), nrow=length(UR_CHF_ERS_lag), byrow=T),stringsAsFactors=FALSE) %>%
  append(Variables, after=0) %>%
  data.frame() %>%
  dplyr::select("Lags")

UR_CHF_ERS <- UR_CHF_ERS %>%
  append(UR_CHF_ERS_lag, after=2) %>%
  data.frame()

colnames(UR_CHF_ERS) <- c("Variables", "P-test statistic", "Lags", "I($d$), sig. level")
UR_CHF_ERS$`P-test statistic` <- format(round(UR_CHF_ERS$`P-test statistic`, digits=2), nsmall = 2) 

# KPSS ####

CHF_KPSS <- lapply(
  UR_CHF_temp,
  function(x){
    ur.kpss(x, type = "mu", lags = "short")
  }
)

UR_CHF_KPSS <- lapply(CHF_KPSS, function(x) x@teststat)
UR_CHF_KPSS <- data.frame("Statistic" = matrix(unlist(UR_CHF_KPSS), nrow=length(UR_CHF_KPSS), byrow=T),stringsAsFactors=FALSE) %>%
  append(Variables, after=0) %>%
  data.frame()
UR_CHF_KPSS$`I($d$)` <- ifelse(UR_CHF_KPSS$Statistic < 0.347, "I(0)", "I(1)")

colnames(UR_CHF_KPSS) <- c("Variables", "Statistic", "I($d$)")
UR_CHF_KPSS$Statistic <- format(round(UR_CHF_KPSS$Statistic, digits=2), nsmall = 2) 

# ZA #######

UR_CHF_ZA_LAG0 <- lapply(
  UR_CHF_temp,
  function(x){
    ur.za(x, model = "both")
  }
)

UR_CHF_ZA_LAG1 <- lapply(
  UR_CHF_temp,
  function(x){
    ur.za(x, model = "both", lag = 1)
  }
)

UR_CHF_ZA_LAG2 <- lapply(
  UR_CHF_temp,
  function(x){
    ur.za(x, model = "both", lag = 2)
  }
)

UR_CHF_ZA_LAG3 <- lapply(
  UR_CHF_temp,
  function(x){
    ur.za(x, model = "both", lag = 3)
  }
)

UR_CHF_ZA_LAG0_AIC <- lapply(
  UR_CHF_ZA_LAG0,
  function(x){
    AIC(eval(attributes(x)$testreg))
  }
)

UR_CHF_ZA_LAG1_AIC <- lapply(
  UR_CHF_ZA_LAG1,
  function(x){
    AIC(eval(attributes(x)$testreg))
  }
)

UR_CHF_ZA_LAG2_AIC <- lapply(
  UR_CHF_ZA_LAG2,
  function(x){
    AIC(eval(attributes(x)$testreg))
  }
)

UR_CHF_ZA_LAG3_AIC <- lapply(
  UR_CHF_ZA_LAG3,
  function(x){
    AIC(eval(attributes(x)$testreg))
  }
)

UR_CHF_ZA_LAG0_AIC <- data.frame("Lag_0" = matrix(unlist(UR_CHF_ZA_LAG0_AIC), nrow=length(UR_CHF_ZA_LAG0_AIC), byrow=T),
                                 stringsAsFactors=FALSE) %>%
  append(Variables, after=0) %>%
  data.frame()

UR_CHF_ZA_LAG1_AIC <- data.frame("Lag_1" = matrix(unlist(UR_CHF_ZA_LAG1_AIC), nrow=length(UR_CHF_ZA_LAG1_AIC), byrow=T),
                                 stringsAsFactors=FALSE) %>%
  append(Variables, after=0) %>%
  data.frame()

UR_CHF_ZA_LAG2_AIC <- data.frame("Lag_2" = matrix(unlist(UR_CHF_ZA_LAG2_AIC), nrow=length(UR_CHF_ZA_LAG2_AIC), byrow=T),
                                 stringsAsFactors=FALSE) %>%
  append(Variables, after=0) %>%
  data.frame()

UR_CHF_ZA_LAG3_AIC <- data.frame("Lag_3" = matrix(unlist(UR_CHF_ZA_LAG3_AIC), nrow=length(UR_CHF_ZA_LAG3_AIC), byrow=T),
                                 stringsAsFactors=FALSE) %>%
  append(Variables, after=0) %>%
  data.frame()

UR_CHF_ZA_AIC <- data.frame(UR_CHF_ZA_LAG0_AIC, UR_CHF_ZA_LAG1_AIC$Lag_1, UR_CHF_ZA_LAG2_AIC$Lag_2, UR_CHF_ZA_LAG3_AIC$Lag_3)
colnames(UR_CHF_ZA_AIC) <- c("Variables", "Level", "1 Lag", "2 Lags", "3 Lags")

#UR_CHF_ZA_AIC$test <- apply(UR_CHF_ZA_AIC[,c(2:5)], 1, min, na.rm = TRUE)

UR_CHF_ZA_AIC$`Smallest AIC` <- colnames(UR_CHF_ZA_AIC)[apply(UR_CHF_ZA_AIC,1,which.min)]

UR_CHF_ZA_results_CHFIR <- data.frame("Variables" = "CHFIR",
                                      "Statistic" = UR_CHF_ZA_LAG3$CHFIR@teststat,
                                      "Lags" = 3,
                                      "I($d$)" = ifelse(UR_CHF_ZA_LAG3$CHFIR@teststat < -5.57, "I(0), 1%",
                                                        ifelse(UR_CHF_ZA_LAG3$CHFIR@teststat < -5.08, "I(0), 5%",
                                                               ifelse(UR_CHF_ZA_LAG3$CHFIR@teststat < -4.82, "I(0), 10%", "I(1)"))))
UR_CHF_ZA_results_LT12MIRCHF <- data.frame("Variables" = "LT12MIRCHF",
                                           "Statistic" = UR_CHF_ZA_LAG3$LT12MIRCHF@teststat,
                                           "Lags" = 3,
                                           "I($d$)" = ifelse(UR_CHF_ZA_LAG3$LT12MIRCHF@teststat < -5.57, "I(0), 1%",
                                                             ifelse(UR_CHF_ZA_LAG3$LT12MIRCHF@teststat < -5.08, "I(0), 5%",
                                                                    ifelse(UR_CHF_ZA_LAG3$LT12MIRCHF@teststat < -4.82, "I(0), 10%", "I(1)"))))

UR_CHF_ZA_results_ER <- data.frame("Variables" = "ER",
                                   "Statistic" = UR_CHF_ZA_LAG0$ER@teststat,
                                   "Lags" = 0,
                                   "I($d$)" = ifelse(UR_CHF_ZA_LAG0$ER@teststat < -5.57, "I(0), 1%",
                                                     ifelse(UR_CHF_ZA_LAG0$ER@teststat < -5.08, "I(0), 5%",
                                                            ifelse(UR_CHF_ZA_LAG0$ER@teststat < -4.82, "I(0), 10%", "I(1)"))))

UR_CHF_ZA_results_EER <- data.frame("Variables" = "EER",
                                    "Statistic" = UR_CHF_ZA_LAG3$EER@teststat,
                                    "Lags" = 3,
                                    "I($d$)" = ifelse(UR_CHF_ZA_LAG3$EER@teststat < -5.57, "I(0), 1%",
                                                      ifelse(UR_CHF_ZA_LAG3$EER@teststat < -5.08, "I(0), 5%",
                                                             ifelse(UR_CHF_ZA_LAG3$EER@teststat < -4.82, "I(0), 10%", "I(1)"))))

UR_CHF_ZA_results_VIX <- data.frame("Variables" = "VIX",
                                    "Statistic" = UR_CHF_ZA_LAG0$VIX@teststat,
                                    "Lags" = 0,
                                    "I($d$)" = ifelse(UR_CHF_ZA_LAG0$VIX@teststat < -5.57, "I(0), 1%",
                                                      ifelse(UR_CHF_ZA_LAG0$VIX@teststat < -5.08, "I(0), 5%",
                                                             ifelse(UR_CHF_ZA_LAG0$VIX@teststat < -4.82, "I(0), 10%", "I(1)"))))

UR_CHF_ZA_results_EURVIX <- data.frame("Variables" = "EURVIX",
                                       "Statistic" = UR_CHF_ZA_LAG3$EURVIX@teststat,
                                       "Lags" = 3,
                                       "I($d$)" = ifelse(UR_CHF_ZA_LAG3$EURVIX@teststat < -5.57, "I(0), 1%",
                                                         ifelse(UR_CHF_ZA_LAG3$EURVIX@teststat < -5.08, "I(0), 5%",
                                                                ifelse(UR_CHF_ZA_LAG3$EURVIX@teststat < -4.82, "I(0), 10%", "I(1)"))))

UR_CHF_ZA_results_SM <- data.frame("Variables" = "SM",
                                   "Statistic" = UR_CHF_ZA_LAG3$SM@teststat,
                                   "Lags" = 3,
                                   "I($d$)" = ifelse(UR_CHF_ZA_LAG3$SM@teststat < -5.57, "I(0), 1%",
                                                     ifelse(UR_CHF_ZA_LAG3$SM@teststat < -5.08, "I(0), 5%",
                                                            ifelse(UR_CHF_ZA_LAG3$SM@teststat < -4.82, "I(0), 10%", "I(1)"))))

UR_CHF_ZA_results_SMUSD <- data.frame("Variables" = "SMUSD",
                                      "Statistic" = UR_CHF_ZA_LAG3$SMUSD@teststat,
                                      "Lags" = 3,
                                      "I($d$)" = ifelse(UR_CHF_ZA_LAG3$SMUSD@teststat < -5.57, "I(0), 1%",
                                                        ifelse(UR_CHF_ZA_LAG3$SMUSD@teststat < -5.08, "I(0), 5%",
                                                               ifelse(UR_CHF_ZA_LAG3$SMUSD@teststat < -4.82, "I(0), 10%", "I(1)"))))

UR_CHF_ZA_results_SMEUR <- data.frame("Variables" = "SMEUR",
                                      "Statistic" = UR_CHF_ZA_LAG3$SMEUR@teststat,
                                      "Lags" = 3,
                                      "I($d$)" = ifelse(UR_CHF_ZA_LAG3$SMEUR@teststat < -5.57, "I(0), 1%",
                                                        ifelse(UR_CHF_ZA_LAG3$SMEUR@teststat < -5.08, "I(0), 5%",
                                                               ifelse(UR_CHF_ZA_LAG3$SMEUR@teststat < -4.82, "I(0), 10%", "I(1)"))))

UR_CHF_ZA_results_SMGBP <- data.frame("Variables" = "SMGBP",
                                      "Statistic" = UR_CHF_ZA_LAG3$SMGBP@teststat,
                                      "Lags" = 3,
                                      "I($d$)" = ifelse(UR_CHF_ZA_LAG3$SMGBP@teststat < -5.57, "I(0), 1%",
                                                        ifelse(UR_CHF_ZA_LAG3$SMGBP@teststat < -5.08, "I(0), 5%",
                                                               ifelse(UR_CHF_ZA_LAG3$SMGBP@teststat < -4.82, "I(0), 10%", "I(1)"))))

UR_CHF_ZA_results_SMJPY <- data.frame("Variables" = "SMJPY",
                                      "Statistic" = UR_CHF_ZA_LAG3$SMJPY@teststat,
                                      "Lags" = 3,
                                      "I($d$)" = ifelse(UR_CHF_ZA_LAG3$SMJPY@teststat < -5.57, "I(0), 1%",
                                                        ifelse(UR_CHF_ZA_LAG3$SMJPY@teststat < -5.08, "I(0), 5%",
                                                               ifelse(UR_CHF_ZA_LAG3$SMJPY@teststat < -4.82, "I(0), 10%", "I(1)"))))

UR_CHF_ZA_results_CT <- data.frame("Variables" = "CT",
                                   "Statistic" = UR_CHF_ZA_LAG1$CT@teststat,
                                   "Lags" = 1,
                                   "I($d$)" = ifelse(UR_CHF_ZA_LAG1$CT@teststat < -5.57, "I(0), 1%",
                                                     ifelse(UR_CHF_ZA_LAG1$CT@teststat < -5.08, "I(0), 5%",
                                                            ifelse(UR_CHF_ZA_LAG1$CT@teststat < -4.82, "I(0), 10%", "I(1)"))))

UR_CHF_ZA_results_CTD <- data.frame("Variables" = "CTD",
                                    "Statistic" = UR_CHF_ZA_LAG3$CTD@teststat,
                                    "Lags" = 3,
                                    "I($d$)" = ifelse(UR_CHF_ZA_LAG3$CTD@teststat < -5.57, "I(0), 1%",
                                                      ifelse(UR_CHF_ZA_LAG3$CTD@teststat < -5.08, "I(0), 5%",
                                                             ifelse(UR_CHF_ZA_LAG3$CTD@teststat < -4.82, "I(0), 10%", "I(1)"))))

UR_CHF_ZA_results_CTR <- data.frame("Variables" = "CTR",
                                    "Statistic" = UR_CHF_ZA_LAG3$CTR@teststat,
                                    "Lags" = 3,
                                    "I($d$)" = ifelse(UR_CHF_ZA_LAG3$CTR@teststat < -5.57, "I(0), 1%",
                                                      ifelse(UR_CHF_ZA_LAG3$CTR@teststat < -5.08, "I(0), 5%",
                                                             ifelse(UR_CHF_ZA_LAG3$CTR@teststat < -4.82, "I(0), 10%", "I(1)"))))

UR_CHF_ZA_results_LCTR <- data.frame("Variables" = "LCTR",
                                     "Statistic" = UR_CHF_ZA_LAG1$LCTR@teststat,
                                     "Lags" = 1,
                                     "I($d$)" = ifelse(UR_CHF_ZA_LAG1$LCTR@teststat < -5.57, "I(0), 1%",
                                                       ifelse(UR_CHF_ZA_LAG1$LCTR@teststat < -5.08, "I(0), 5%",
                                                              ifelse(UR_CHF_ZA_LAG1$LCTR@teststat < -4.82, "I(0), 10%", "I(1)"))))

UR_CHF_ZA_results_IRDUSD <- data.frame("Variables" = "IRDUSD",
                                       "Statistic" = UR_CHF_ZA_LAG0$IRDUSD@teststat,
                                       "Lags" = 0,
                                       "I($d$)" = ifelse(UR_CHF_ZA_LAG0$IRDUSD@teststat < -5.57, "I(0), 1%",
                                                         ifelse(UR_CHF_ZA_LAG0$IRDUSD@teststat < -5.08, "I(0), 5%",
                                                                ifelse(UR_CHF_ZA_LAG0$IRDUSD@teststat < -4.82, "I(0), 10%", "I(1)"))))

UR_CHF_ZA_results_IRDEUR <- data.frame("Variables" = "IRDEUR",
                                       "Statistic" = UR_CHF_ZA_LAG3$IRDEUR@teststat,
                                       "Lags" = 3,
                                       "I($d$)" = ifelse(UR_CHF_ZA_LAG3$IRDEUR@teststat < -5.57, "I(0), 1%",
                                                         ifelse(UR_CHF_ZA_LAG3$IRDEUR@teststat < -5.08, "I(0), 5%",
                                                                ifelse(UR_CHF_ZA_LAG3$IRDEUR@teststat < -4.82, "I(0), 10%", "I(1)"))))

UR_CHF_ZA_results_IRDGBP <- data.frame("Variables" = "IRDGBP",
                                       "Statistic" = UR_CHF_ZA_LAG3$IRDGBP@teststat,
                                       "Lags" = 3,
                                       "I($d$)" = ifelse(UR_CHF_ZA_LAG3$IRDGBP@teststat < -5.57, "I(0), 1%",
                                                         ifelse(UR_CHF_ZA_LAG3$IRDGBP@teststat < -5.08, "I(0), 5%",
                                                                ifelse(UR_CHF_ZA_LAG3$IRDGBP@teststat < -4.82, "I(0), 10%", "I(1)"))))

UR_CHF_ZA_results_IRDJPY <- data.frame("Variables" = "IRDJPY",
                                       "Statistic" = UR_CHF_ZA_LAG3$IRDJPY@teststat,
                                       "Lags" = 3,
                                       "I($d$)" = ifelse(UR_CHF_ZA_LAG3$IRDJPY@teststat < -5.57, "I(0), 1%",
                                                         ifelse(UR_CHF_ZA_LAG3$IRDJPY@teststat < -5.08, "I(0), 5%",
                                                                ifelse(UR_CHF_ZA_LAG3$IRDJPY@teststat < -4.82, "I(0), 10%", "I(1)"))))

UR_CHF_ZA_results_IRDUSDSPOT <- data.frame("Variables" = "IRDUSDSPOT",
                                           "Statistic" = UR_CHF_ZA_LAG0$IRDUSDSPOT@teststat,
                                           "Lags" = 0,
                                           "I($d$)" = ifelse(UR_CHF_ZA_LAG0$IRDUSDSPOT@teststat < -5.57, "I(0), 1%",
                                                             ifelse(UR_CHF_ZA_LAG0$IRDUSDSPOT@teststat < -5.08, "I(0), 5%",
                                                                    ifelse(UR_CHF_ZA_LAG0$IRDUSDSPOT@teststat < -4.82, "I(0), 10%", "I(1)"))))

UR_CHF_ZA_results_IRDEURSPOT <- data.frame("Variables" = "IRDEURSPOT",
                                           "Statistic" = UR_CHF_ZA_LAG3$IRDEURSPOT@teststat,
                                           "Lags" = 3,
                                           "I($d$)" = ifelse(UR_CHF_ZA_LAG3$IRDEURSPOT@teststat < -5.57, "I(0), 1%",
                                                             ifelse(UR_CHF_ZA_LAG3$IRDEURSPOT@teststat < -5.08, "I(0), 5%",
                                                                    ifelse(UR_CHF_ZA_LAG3$IRDEURSPOT@teststat < -4.82, "I(0), 10%", "I(1)"))))

UR_CHF_ZA_results_IRDGBPSPOT <- data.frame("Variables" = "IRDGBPSPOT",
                                           "Statistic" = UR_CHF_ZA_LAG3$IRDGBPSPOT@teststat,
                                           "Lags" = 3,
                                           "I($d$)" = ifelse(UR_CHF_ZA_LAG3$IRDGBPSPOT@teststat < -5.57, "I(0), 1%",
                                                             ifelse(UR_CHF_ZA_LAG3$IRDGBPSPOT@teststat < -5.08, "I(0), 5%",
                                                                    ifelse(UR_CHF_ZA_LAG3$IRDGBPSPOT@teststat < -4.82, "I(0), 10%", "I(1)"))))

UR_CHF_ZA_results_IRDJPYSPOT <- data.frame("Variables" = "IRDJPYSPOT",
                                           "Statistic" = UR_CHF_ZA_LAG3$IRDJPYSPOT@teststat,
                                           "Lags" = 3,
                                           "I($d$)" = ifelse(UR_CHF_ZA_LAG3$IRDJPYSPOT@teststat < -5.57, "I(0), 1%",
                                                             ifelse(UR_CHF_ZA_LAG3$IRDJPYSPOT@teststat < -5.08, "I(0), 5%",
                                                                    ifelse(UR_CHF_ZA_LAG3$IRDJPYSPOT@teststat < -4.82, "I(0), 10%", "I(1)"))))

UR_CHF_ZA_results_IRDUSDLT <- data.frame("Variables" = "IRDUSDLT",
                                         "Statistic" = UR_CHF_ZA_LAG1$IRDUSDLT@teststat,
                                         "Lags" = 1,
                                         "I($d$)" = ifelse(UR_CHF_ZA_LAG1$IRDUSDLT@teststat < -5.57, "I(0), 1%",
                                                           ifelse(UR_CHF_ZA_LAG1$IRDUSDLT@teststat < -5.08, "I(0), 5%",
                                                                  ifelse(UR_CHF_ZA_LAG1$IRDUSDLT@teststat < -4.82, "I(0), 10%", "I(1)"))))

UR_CHF_ZA_results_IRDEURLT <- data.frame("Variables" = "IRDEURLT",
                                         "Statistic" = UR_CHF_ZA_LAG3$IRDEURLT@teststat,
                                         "Lags" = 3,
                                         "I($d$)" = ifelse(UR_CHF_ZA_LAG3$IRDEURLT@teststat < -5.57, "I(0), 1%",
                                                           ifelse(UR_CHF_ZA_LAG3$IRDEURLT@teststat < -5.08, "I(0), 5%",
                                                                  ifelse(UR_CHF_ZA_LAG3$IRDEURLT@teststat < -4.82, "I(0), 10%", "I(1)"))))

UR_CHF_ZA_results_IRDGBPLT <- data.frame("Variables" = "IRDGBPLT",
                                         "Statistic" = UR_CHF_ZA_LAG2$IRDGBPLT@teststat,
                                         "Lags" = 2,
                                         "I($d$)" = ifelse(UR_CHF_ZA_LAG2$IRDGBPLT@teststat < -5.57, "I(0), 1%",
                                                           ifelse(UR_CHF_ZA_LAG2$IRDGBPLT@teststat < -5.08, "I(0), 5%",
                                                                  ifelse(UR_CHF_ZA_LAG2$IRDGBPLT@teststat < -4.82, "I(0), 10%", "I(1)"))))

UR_CHF_ZA_results_IRDJPYLT <- data.frame("Variables" = "IRDJPYLT",
                                         "Statistic" = UR_CHF_ZA_LAG3$IRDJPYLT@teststat,
                                         "Lags" = 3,
                                         "I($d$)" = ifelse(UR_CHF_ZA_LAG3$IRDJPYLT@teststat < -5.57, "I(0), 1%",
                                                           ifelse(UR_CHF_ZA_LAG3$IRDJPYLT@teststat < -5.08, "I(0), 5%",
                                                                  ifelse(UR_CHF_ZA_LAG3$IRDJPYLT@teststat < -4.82, "I(0), 10%", "I(1)"))))

UR_CHF_ZA_results <- rbind(UR_CHF_ZA_results_CHFIR, UR_CHF_ZA_results_LT12MIRCHF,
                           UR_CHF_ZA_results_ER, UR_CHF_ZA_results_EER,
                           UR_CHF_ZA_results_VIX, UR_CHF_ZA_results_EURVIX,
                           UR_CHF_ZA_results_SM, UR_CHF_ZA_results_SMUSD,
                           UR_CHF_ZA_results_SMEUR, UR_CHF_ZA_results_SMGBP, UR_CHF_ZA_results_SMJPY,
                           UR_CHF_ZA_results_CT, UR_CHF_ZA_results_CTD, UR_CHF_ZA_results_CTR, UR_CHF_ZA_results_LCTR,
                           UR_CHF_ZA_results_IRDUSD, UR_CHF_ZA_results_IRDEUR, 
                           UR_CHF_ZA_results_IRDGBP, UR_CHF_ZA_results_IRDJPY,
                           UR_CHF_ZA_results_IRDUSDSPOT, UR_CHF_ZA_results_IRDEURSPOT, 
                           UR_CHF_ZA_results_IRDGBPSPOT, UR_CHF_ZA_results_IRDJPYSPOT,
                           UR_CHF_ZA_results_IRDUSDLT, UR_CHF_ZA_results_IRDEURLT, 
                           UR_CHF_ZA_results_IRDGBPLT, UR_CHF_ZA_results_IRDJPYLT)

colnames(UR_CHF_ZA_results) <- c("Variables", "Test statistic", "Lags", "I($d$), sig. level")

# FINAL TABLE ####

URT_CHF_final <- left_join(URT, UR_CHF_ERS, by = "Variables")
URT_CHF_final <- left_join(URT_CHF_final, UR_CHF_KPSS, by = "Variables")
URT_CHF_final <- left_join(URT_CHF_final, UR_CHF_ZA_results, by = "Variables")
URT_CHF_final$`Test statistic` <- format(round(URT_CHF_final$`Test statistic`, digits=2), nsmall = 2) 
colnames(URT_CHF_final) <- c("Variables", "Z-tau statistic", "I($d$), sig. level",
                             "P-test statistic", "Lags", "I($d$), sig. level",
                             "Statistic", "I($d$)",
                             "Test statistic", "Lags", "I($d$), sig. level")