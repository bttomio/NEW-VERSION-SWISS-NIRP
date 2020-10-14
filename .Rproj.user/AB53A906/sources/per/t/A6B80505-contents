library(svars)
library(ggplot2)

#USING:
#UR_CHF_temp <- subset(CHFHF, Date >= "2014-12-18" & Date <= "2020-03-03") #%>%

# (M1) - TYA + ID.CHOL ####

CHFHF_M1_LVL <- dplyr::select(UR_CHF_temp, c(IRDUSDSPOT, VIX, LCTR, ER, SMUSD, SM))

CHFHF_M1 <- cbind(CHFHF_M1_LVL, CHFHF_M1_FD)

set.seed(23211)
RF_M1_CHF <- vars::VAR(CHFHF_M1_LVL, lag.max = 12, ic = "SC") # 1 LAG

# ROBUSTNESS OF THE VAR MODEL

roots(RF_M1_CHF) # OK
NT_M1_CHF <- normality.test(RF_M1_CHF)
print(NT_M1_CHF)
SR_M1_CHF <- serial.test(RF_M1_CHF)
SR_M1_CHF # NO AUTOCORRELATION
plot(stability(RF_M1_CHF, type = "OLS-CUSUM"), nc = 2) # OK

# SVAR

CHFHF_M1_FD <- CHFHF_FD2 %>%
  subset(Date >= "2014-12-18" & Date <= "2020-03-03") %>%
  dplyr::select(c(dIRDUSDSPOT2, dSMUSD2, dSM2))
RF_M1_CHF <- vars::VAR(CHFHF_M1_LVL, p = 1, exogen = CHFHF_M1_FD) # 1 LAG

SF_M1_CHF <- id.cvm(RF_M1_CHF)
summary(SF_M1_CHF)

# IRF

IRF_M1_CHF <- irf(SF_M1_CHF, n.ahead = 20)
plot(IRF_M1_CHF, scales = 'free_y')
CHF_M2 <- plot(IRFBOOT_M2_CHF)#, lowerq = 0.16, upperq = 0.84, percentile = 'hall')


cores <- parallel::detectCores() - 1
IRFBOOT_M1_CHF <- wild.boot(SF_M1_CHF, n.ahead = 20, nboot = 1000, nc = cores)
CHF_M1 <- plot(IRFBOOT_M1_CHF)#, percentile = 'hall')
summary(IRFBOOT_M1_CHF)
ggsave(filename = "CHF_M1.png", CHF_M1,
       width = 10, height = 9, dpi = 600, units = "in", device='png')

# FEVD

FEVD_M1_CHF <- fevd(SF_M1_CHF, n.ahead = 12)
plot(FEVD_M1_CHF)

# HISTORICAL DECOMPOSITION

HD_GDP_M1_CHF <- hd(SF_M1_CHF, series = 1)
plot(HD_GDP_M1_CHF)

HD_CHFLT10Y_M1_CHF <- hd(SF_M1_CHF, series = 2)
plot(HD_CHFLT10Y_M1_CHF)

HD_LCTR_M1_CHF <- hd(SF_M1_CHF, series = 3)
plot(HD_LCTR_M1_CHF)

# COUNTERFACTUALS

CF_GDP_M1_CHF <- cf(SF_M1_CHF, series = 1)
plot(CF_GDP_M1_CHF)

CF_CHFLT10Y_M1_CHF <- cf(SF_M1_CHF, series = 2)
plot(CF_CHFLT10Y_M1_CHF)

CF_LCTR_M1_CHF <- cf(SF_M1_CHF, series = 3)
plot(CF_LCTR_M1_CHF)

# (M2***) GDP, EER, CHFLT10Y, LCTR ####

CHFDATA$NIP <- as.numeric(CHFDATA$Date >= "201412")
CHFDATA_M2_exog <- dplyr::select(CHFDATA, NIP)
CHFDATA_M2 <- dplyr::select(CHFDATA, c(GDP, EER, CHFLT10Y, LCTR))

RF_M2_CHF <- vars::VAR(CHFDATA_M2, lag.max = 6, ic = "AIC", exogen = CHFDATA_M2_exog)

# ROBUSTNESS OF THE VAR MODEL

roots(RF_M2_CHF) # OK
NT_M2_CHF <- normality.test(RF_M2_CHF)
print(NT_M2_CHF)
SR_M2_CHF <- serial.test(RF_M2_CHF)
SR_M2_CHF # NO AUTOCORRELATION
plot(stability(RF_M2_CHF, type = "OLS-CUSUM"), nc = 2) # OK

# SVAR

SF_M2_CHF <- id.ngml(RF_M2_CHF)
summary(SF_M2_CHF)

# IRF

IRF_M2_CHF <- irf(SF_M2_CHF, n.ahead = 24)
plot(IRF_M2_CHF, scales = 'free_y')

cores <- parallel::detectCores() - 1
IRFBOOT_M2_CHF <- wild.boot(SF_M2_CHF, distr = "rademacher", n.ahead = 24, nboot = 1000, nc = cores)
CHF_M2 <- plot(IRFBOOT_M2_CHF)#, lowerq = 0.16, upperq = 0.84, percentile = 'hall')
CHF_M2_CUM <- plot(IRFBOOT_M2_CHF, cumulative = 1:4)
summary(IRFBOOT_M2_CHF)
ggsave(filename = "CHF_M2.png", CHF_M2,
       width = 10, height = 9, dpi = 600, units = "in", device='png')

# FEVD

FEVD_M2_CHF <- fevd(SF_M2_CHF, n.ahead = 12)
plot(FEVD_M2_CHF)

# HISTORICAL DECOMPOSITION

HD_GDP_M2_CHF <- hd(SF_M2_CHF, series = 1)
plot(HD_GDP_M2_CHF)

HD_EER_M2_CHF <- hd(SF_M2_CHF, series = 2)
plot(HD_EER_M2_CHF)

HD_CHFLT10Y_M2_CHF <- hd(SF_M2_CHF, series = 3)
plot(HD_CHFLT10Y_M2_CHF)

HD_LCTR_M2_CHF <- hd(SF_M2_CHF, series = 4)
plot(HD_LCTR_M2_CHF)

# COUNTERFACTUALS

CF_GDP_M2_CHF <- cf(SF_M2_CHF, series = 1)
plot(CF_GDP_M2_CHF)

CF_EER_M2_CHF <- cf(SF_M2_CHF, series = 2)
plot(CF_EER_M2_CHF)

CF_CHFLT10Y_M2_CHF <- cf(SF_M2_CHF, series = 3)
plot(CF_CHFLT10Y_M2_CHF)

CF_LCTR_M2_CHF <- cf(SF_M2_CHF, series = 4)
plot(CF_LCTR_M2_CHF)

# (M3) LGDP, LEER, CHFLT10Y, LCTR ####
# DOES NOT WORK - NGML DOES NOT LOAD
CHFDATA$NIP <- as.numeric(CHFDATA$Date >= "201412")
CHFDATA_M3_exog <- dplyr::select(CHFDATA, NIP)
CHFDATA_M3 <- dplyr::select(CHFDATA, c(LGDP, LEER, CHFLT10Y, LCTR))

RF_M3_CHF <- vars::VAR(CHFDATA_M3, lag.max = 6, ic = "AIC", exogen = CHFDATA_M3_exog)

# ROBUSTNESS OF THE VAR MODEL

roots(RF_M3_CHF) # OK
NT_M3_CHF <- normality.test(RF_M3_CHF)
print(NT_M3_CHF)
SR_M3_CHF <- serial.test(RF_M3_CHF)
SR_M3_CHF # NO AUTOCORRELATION
plot(stability(RF_M3_CHF, type = "OLS-CUSUM"), nc = 2) # OK

# SVAR

SF_M3_CHF <- id.ngml(RF_M3_CHF)
summary(SF_M3_CHF)

# IRF

IRF_M3_CHF <- irf(SF_M3_CHF, n.ahead = 24)
plot(IRF_M3_CHF, scales = 'free_y')

cores <- parallel::detectCores() - 1
IRFBOOT_M3_CHF <- wild.boot(SF_M3_CHF, distr = "rademacher", n.ahead = 24, nboot = 1000, nc = cores)
CHF_M3 <- plot(IRFBOOT_M3_CHF)#, cumulative = T)#, lowerq = 0.16, upperq = 0.84, percentile = 'hall')
summary(IRFBOOT_M3_CHF)
ggsave(filename = "CHF_M3.png", CHF_M3,
       width = 10, height = 9, dpi = 600, units = "in", device='png')

# FEVD

FEVD_M3_CHF <- fevd(SF_M3_CHF, n.ahead = 12)
plot(FEVD_M3_CHF)

# HISTORICAL DECOMPOSITION

HD_LGDP_M3_CHF <- hd(SF_M3_CHF, series = 1)
plot(HD_LGDP_M3_CHF)

HD_LEER_M3_CHF <- hd(SF_M3_CHF, series = 2)
plot(HD_LEER_M3_CHF)

HD_CHFLT10Y_M3_CHF <- hd(SF_M3_CHF, series = 3)
plot(HD_CHFLT10Y_M3_CHF)

HD_LCTR_M3_CHF <- hd(SF_M3_CHF, series = 4)
plot(HD_LCTR_M3_CHF)

# COUNTERFACTUALS

CF_LGDP_M3_CHF <- cf(SF_M3_CHF, series = 1)
plot(CF_LGDP_M3_CHF)

CF_LEER_M3_CHF <- cf(SF_M3_CHF, series = 2)
plot(CF_LEER_M3_CHF)

CF_CHFLT10Y_M3_CHF <- cf(SF_M3_CHF, series = 3)
plot(CF_CHFLT10Y_M3_CHF)

CF_LCTR_M3_CHF <- cf(SF_M3_CHF, series = 4)
plot(CF_LCTR_M3_CHF)

# (M4***) GDP, ER, CHFLT10Y, LCTR ####

CHFDATA$NIP <- as.numeric(CHFDATA$Date >= "201412")
CHFDATA_M4_exog <- dplyr::select(CHFDATA, NIP)
CHFDATA_M4 <- dplyr::select(CHFDATA, c(GDP, ER, CHFLT10Y, LCTR))

RF_M4_CHF <- vars::VAR(CHFDATA_M4, lag.max = 6, ic = "AIC", exogen = CHFDATA_M4_exog)

# ROBUSTNESS OF THE VAR MODEL

roots(RF_M4_CHF) # OK
NT_M4_CHF <- normality.test(RF_M4_CHF)
print(NT_M4_CHF)
SR_M4_CHF <- serial.test(RF_M4_CHF)
SR_M4_CHF # NO AUTOCORRELATION
plot(stability(RF_M4_CHF, type = "OLS-CUSUM"), nc = 2) # OK

# SVAR

SF_M4_CHF <- id.ngml(RF_M4_CHF)
summary(SF_M4_CHF)

# IRF

IRF_M4_CHF <- irf(SF_M4_CHF, n.ahead = 24)
plot(IRF_M4_CHF, scales = 'free_y')

cores <- parallel::detectCores() - 1
IRFBOOT_M4_CHF <- wild.boot(SF_M4_CHF, distr = "rademacher", n.ahead = 24, nboot = 1000, nc = cores)
CHF_M4 <- plot(IRFBOOT_M4_CHF)#, lowerq = 0.16, upperq = 0.84, percentile = 'hall')
CHF_M4_CUM <- plot(IRFBOOT_M4_CHF, cumulative = 1:4)
summary(IRFBOOT_M4_CHF)
ggsave(filename = "CHF_M4.png", CHF_M4,
       width = 10, height = 9, dpi = 600, units = "in", device='png')

# FEVD

FEVD_M4_CHF <- fevd(SF_M4_CHF, n.ahead = 12)
plot(FEVD_M4_CHF)

# HISTORICAL DECOMPOSITION

HD_GDP_M4_CHF <- hd(SF_M4_CHF, series = 1)
plot(HD_GDP_M4_CHF)

HD_ER_M4_CHF <- hd(SF_M4_CHF, series = 2)
plot(HD_ER_M4_CHF)

HD_CHFLT10Y_M4_CHF <- hd(SF_M4_CHF, series = 3)
plot(HD_CHFLT10Y_M4_CHF)

HD_LCTR_M4_CHF <- hd(SF_M4_CHF, series = 4)
plot(HD_LCTR_M4_CHF)

# COUNTERFACTUALS

CF_GDP_M4_CHF <- cf(SF_M4_CHF, series = 1)
plot(CF_GDP_M4_CHF)

CF_ER_M4_CHF <- cf(SF_M4_CHF, series = 2)
plot(CF_ER_M4_CHF)

CF_CHFLT10Y_M4_CHF <- cf(SF_M4_CHF, series = 3)
plot(CF_CHFLT10Y_M4_CHF)

CF_LCTR_M4_CHF <- cf(SF_M4_CHF, series = 4)
plot(CF_LCTR_M4_CHF)

# (M5) GDP, ER, CHFLT10Y, CTD ####
#DOES NOT WORK - NGML PRESENTS WEIRD VALUES FOR DEG. OF FREEDOM
CHFDATA$NIP <- as.numeric(CHFDATA$Date >= "201412")
CHFDATA_M5_exog <- dplyr::select(CHFDATA, NIP)
CHFDATA_M5 <- dplyr::select(CHFDATA, c(GDP, ER, CHFLT10Y, CTD))

RF_M5_CHF <- vars::VAR(CHFDATA_M5, lag.max = 6, ic = "AIC")#, exogen = CHFDATA_M5_exog)

# ROBUSTNESS OF THE VAR MODEL

roots(RF_M5_CHF) # OK
NT_M5_CHF <- normality.test(RF_M5_CHF)
print(NT_M5_CHF)
SR_M5_CHF <- serial.test(RF_M5_CHF)
SR_M5_CHF # NO AUTOCORRELATION
plot(stability(RF_M5_CHF, type = "OLS-CUSUM"), nc = 2) # OK

# SVAR

SF_M5_CHF <- id.ngml(RF_M5_CHF)
summary(SF_M5_CHF)

# IRF

IRF_M5_CHF <- irf(SF_M5_CHF, n.ahead = 24)
plot(IRF_M5_CHF, scales = 'free_y')

cores <- parallel::detectCores() - 1
IRFBOOT_M5_CHF <- wild.boot(SF_M5_CHF, distr = "rademacher", n.ahead = 24, nboot = 1000, nc = cores)
CHF_M5 <- plot(IRFBOOT_M5_CHF)#, lowerq = 0.16, upperq = 0.84, percentile = 'hall')
CHF_M5_CUM <- plot(IRFBOOT_M5_CHF, cumulative = 1:4)
summary(IRFBOOT_M5_CHF)
ggsave(filename = "CHF_M5.png", CHF_M5,
       width = 10, height = 9, dpi = 600, units = "in", device='png')

# FEVD

FEVD_M5_CHF <- fevd(SF_M5_CHF, n.ahead = 12)
plot(FEVD_M5_CHF)

# HISTORICAL DECOMPOSITION

HD_GDP_M5_CHF <- hd(SF_M5_CHF, series = 1)
plot(HD_GDP_M5_CHF)

HD_ER_M5_CHF <- hd(SF_M5_CHF, series = 2)
plot(HD_ER_M5_CHF)

HD_CHFLT10Y_M5_CHF <- hd(SF_M5_CHF, series = 3)
plot(HD_CHFLT10Y_M5_CHF)

HD_CTD_M5_CHF <- hd(SF_M5_CHF, series = 4)
plot(HD_CTD_M5_CHF)

# COUNTERFACTUALS

CF_GDP_M5_CHF <- cf(SF_M5_CHF, series = 1)
plot(CF_GDP_M5_CHF)

CF_ER_M5_CHF <- cf(SF_M5_CHF, series = 2)
plot(CF_ER_M5_CHF)

CF_CHFLT10Y_M5_CHF <- cf(SF_M5_CHF, series = 3)
plot(CF_CHFLT10Y_M5_CHF)

CF_CTD_M5_CHF <- cf(SF_M5_CHF, series = 4)
plot(CF_CTD_M5_CHF)

# (M6) LGDP, LER, CHFLT10Y, LCTR ####
# DOES NOT WORK, NGML ERROR
CHFDATA$NIP <- as.numeric(CHFDATA$Date >= "201412")
CHFDATA_M6_exog <- dplyr::select(CHFDATA, NIP)
CHFDATA_M6 <- dplyr::select(CHFDATA, c(LGDP, LER, CHFLT10Y, LCTR))

RF_M6_CHF <- vars::VAR(CHFDATA_M6, lag.max = 6, ic = "AIC", exogen = CHFDATA_M6_exog)

# ROBUSTNESS OF THE VAR MODEL

roots(RF_M6_CHF) # OK
NT_M6_CHF <- normality.test(RF_M6_CHF)
print(NT_M6_CHF)
SR_M6_CHF <- serial.test(RF_M6_CHF)
SR_M6_CHF # NO AUTOCORRELATION
plot(stability(RF_M6_CHF, type = "OLS-CUSUM"), nc = 2) # OK

# SVAR

SF_M6_CHF <- id.ngml(RF_M6_CHF)
summary(SF_M6_CHF)

# IRF

IRF_M6_CHF <- irf(SF_M6_CHF, n.ahead = 24)
plot(IRF_M6_CHF, scales = 'free_y')

cores <- parallel::detectCores() - 1
IRFBOOT_M6_CHF <- wild.boot(SF_M6_CHF, distr = "rademacher", n.ahead = 24, nboot = 1000, nc = cores)
CHF_M6 <- plot(IRFBOOT_M6_CHF)#, lowerq = 0.16, upperq = 0.84, percentile = 'hall')
CHF_M6_CUM <- plot(IRFBOOT_M6_CHF, cumulative = 1:4)
summary(IRFBOOT_M6_CHF)
ggsave(filename = "CHF_M6.png", CHF_M6,
       width = 10, height = 9, dpi = 600, units = "in", device='png')

# FEVD

FEVD_M6_CHF <- fevd(SF_M6_CHF, n.ahead = 12)
plot(FEVD_M6_CHF)

# HISTORICAL DECOMPOSITION

HD_LGDP_M6_CHF <- hd(SF_M6_CHF, series = 1)
plot(HD_LGDP_M6_CHF)

HD_LER_M6_CHF <- hd(SF_M6_CHF, series = 2)
plot(HD_LER_M6_CHF)

HD_CHFLT10Y_M6_CHF <- hd(SF_M6_CHF, series = 3)
plot(HD_CHFLT10Y_M6_CHF)

HD_LCTR_M6_CHF <- hd(SF_M6_CHF, series = 4)
plot(HD_LCTR_M6_CHF)

# COUNTERFACTUALS

CF_LGDP_M6_CHF <- cf(SF_M6_CHF, series = 1)
plot(CF_LGDP_M6_CHF)

CF_LER_M6_CHF <- cf(SF_M6_CHF, series = 2)
plot(CF_LER_M6_CHF)

CF_CHFLT10Y_M6_CHF <- cf(SF_M6_CHF, series = 3)
plot(CF_CHFLT10Y_M6_CHF)

CF_LCTR_M6_CHF <- cf(SF_M6_CHF, series = 4)
plot(CF_LCTR_M6_CHF)










































#USING:
#temp_CHFHFM <- subset(CHFHFM, Date >= "201108" & Date <= "202002")

# (M1) GDP, CHFLT10Y, LCTR ####
#NOT WORKING
CHFDATA$NIP <- as.numeric(CHFDATA$Date >= "201412")
CHFDATA_M1_exog <- dplyr::select(CHFDATA, NIP)
CHFDATA_M1 <- dplyr::select(CHFDATA, c(GDP, CHFLT10Y, LCTR))

RF_M1_CHF <- vars::VAR(CHFDATA_M1, lag.max = 10, ic = "AIC")#, exogen = CHFDATA_M1_exog)

# ROBUSTNESS OF THE VAR MODEL

roots(RF_M1_CHF) # OK
NT_M1_CHF <- normality.test(RF_M1_CHF)
print(NT_M1_CHF)
SR_M1_CHF <- serial.test(RF_M1_CHF)
SR_M1_CHF # NO AUTOCORRELATION
plot(stability(RF_M1_CHF, type = "OLS-CUSUM"), nc = 2) # OK

# SVAR

SF_M1_CHF <- id.ngml(RF_M1_CHF)
summary(SF_M1_CHF)

# IRF

IRF_M1_CHF <- irf(SF_M1_CHF, n.ahead = 24)
plot(IRF_M1_CHF, scales = 'free_y')

cores <- parallel::detectCores() - 1
IRFBOOT_M1_CHF <- wild.boot(SF_M1_CHF, distr = "rademacher", n.ahead = 24, nboot = 1000, nc = cores)
CHF_M1 <- plot(IRFBOOT_M1_CHF)#, cumulative = T)#, lowerq = 0.16, upperq = 0.84, percentile = 'hall')
summary(IRFBOOT_M1_CHF)
ggsave(filename = "CHF_M1.png", CHF_M1,
       width = 10, height = 9, dpi = 600, units = "in", device='png')

# FEVD

FEVD_M1_CHF <- fevd(SF_M1_CHF, n.ahead = 12)
plot(FEVD_M1_CHF)

# HISTORICAL DECOMPOSITION

HD_GDP_M1_CHF <- hd(SF_M1_CHF, series = 1)
plot(HD_GDP_M1_CHF)

HD_CHFLT10Y_M1_CHF <- hd(SF_M1_CHF, series = 2)
plot(HD_CHFLT10Y_M1_CHF)

HD_LCTR_M1_CHF <- hd(SF_M1_CHF, series = 3)
plot(HD_LCTR_M1_CHF)

# COUNTERFACTUALS

CF_GDP_M1_CHF <- cf(SF_M1_CHF, series = 1)
plot(CF_GDP_M1_CHF)

CF_CHFLT10Y_M1_CHF <- cf(SF_M1_CHF, series = 2)
plot(CF_CHFLT10Y_M1_CHF)

CF_LCTR_M1_CHF <- cf(SF_M1_CHF, series = 3)
plot(CF_LCTR_M1_CHF)

# (M2N***) GDP, EER, CHFLT10Y, LCTR ####
# NOT WORKING
CHFDATA$NIP <- as.numeric(CHFDATA$Date >= "201412")
CHFDATA_M2N_exog <- dplyr::select(CHFDATA, NIP)
CHFDATA_M2N <- dplyr::select(CHFDATA, c(LGDP, LRXM, LEER, CHFLT10Y, CTD))

RF_M2N_CHF <- vars::VAR(CHFDATA_M2N, lag.max = 1, ic = "AIC", exogen = CHFDATA_M2N_exog)

# ROBUSTNESS OF THE VAR MODEL

roots(RF_M2N_CHF) # OK
NT_M2N_CHF <- normality.test(RF_M2N_CHF)
print(NT_M2N_CHF)
SR_M2N_CHF <- serial.test(RF_M2N_CHF)
SR_M2N_CHF # NO AUTOCORRELATION
plot(stability(RF_M2N_CHF, type = "OLS-CUSUM"), nc = 2) # OK

# SVAR

SF_M2N_CHF <- id.ngml(RF_M2N_CHF)
summary(SF_M2N_CHF)

# IRF

IRF_M2N_CHF <- irf(SF_M2N_CHF, n.ahead = 24)
plot(IRF_M2N_CHF, scales = 'free_y')

cores <- parallel::detectCores() - 1
IRFBOOT_M2N_CHF <- wild.boot(SF_M2N_CHF, distr = "rademacher", n.ahead = 24, nboot = 1000, nc = cores)
CHF_M2N <- plot(IRFBOOT_M2N_CHF)#, lowerq = 0.16, upperq = 0.84, percentile = 'hall')
CHF_M2N_CUM <- plot(IRFBOOT_M2N_CHF, cumulative = 1:4)
summary(IRFBOOT_M2N_CHF)
ggsave(filename = "CHF_M2N.png", CHF_M2N,
       width = 10, height = 9, dpi = 600, units = "in", device='png')

# FEVD

FEVD_M2N_CHF <- fevd(SF_M2N_CHF, n.ahead = 12)
plot(FEVD_M2N_CHF)

# HISTORICAL DECOMPOSITION

HD_GDP_M2N_CHF <- hd(SF_M2N_CHF, series = 1)
plot(HD_GDP_M2N_CHF)

HD_EER_M2N_CHF <- hd(SF_M2N_CHF, series = 2)
plot(HD_EER_M2N_CHF)

HD_CHFLT10Y_M2N_CHF <- hd(SF_M2N_CHF, series = 3)
plot(HD_CHFLT10Y_M2N_CHF)

HD_LCTR_M2N_CHF <- hd(SF_M2N_CHF, series = 4)
plot(HD_LCTR_M2N_CHF)

# COUNTERFACTUALS

CF_GDP_M2N_CHF <- cf(SF_M2N_CHF, series = 1)
plot(CF_GDP_M2N_CHF)

CF_EER_M2N_CHF <- cf(SF_M2N_CHF, series = 2)
plot(CF_EER_M2N_CHF)

CF_CHFLT10Y_M2N_CHF <- cf(SF_M2N_CHF, series = 3)
plot(CF_CHFLT10Y_M2N_CHF)

CF_LCTR_M2N_CHF <- cf(SF_M2N_CHF, series = 4)
plot(CF_LCTR_M2N_CHF)

# (M3) LGDP, LEER, CHFLT10Y, LCTR ####
# DOES NOT WORK - NGML DOES NOT LOAD
CHFDATA$NIP <- as.numeric(CHFDATA$Date >= "201412")
CHFDATA_M3_exog <- dplyr::select(CHFDATA, NIP)
CHFDATA_M3 <- dplyr::select(CHFDATA, c(LGDP, LEER, CHFLT10Y, LCTR))

RF_M3_CHF <- vars::VAR(CHFDATA_M3, lag.max = 6, ic = "AIC", exogen = CHFDATA_M3_exog)

# ROBUSTNESS OF THE VAR MODEL

roots(RF_M3_CHF) # OK
NT_M3_CHF <- normality.test(RF_M3_CHF)
print(NT_M3_CHF)
SR_M3_CHF <- serial.test(RF_M3_CHF)
SR_M3_CHF # NO AUTOCORRELATION
plot(stability(RF_M3_CHF, type = "OLS-CUSUM"), nc = 2) # OK

# SVAR

SF_M3_CHF <- id.ngml(RF_M3_CHF)
summary(SF_M3_CHF)

# IRF

IRF_M3_CHF <- irf(SF_M3_CHF, n.ahead = 24)
plot(IRF_M3_CHF, scales = 'free_y')

cores <- parallel::detectCores() - 1
IRFBOOT_M3_CHF <- wild.boot(SF_M3_CHF, distr = "rademacher", n.ahead = 24, nboot = 1000, nc = cores)
CHF_M3 <- plot(IRFBOOT_M3_CHF)#, cumulative = T)#, lowerq = 0.16, upperq = 0.84, percentile = 'hall')
summary(IRFBOOT_M3_CHF)
ggsave(filename = "CHF_M3.png", CHF_M3,
       width = 10, height = 9, dpi = 600, units = "in", device='png')

# FEVD

FEVD_M3_CHF <- fevd(SF_M3_CHF, n.ahead = 12)
plot(FEVD_M3_CHF)

# HISTORICAL DECOMPOSITION

HD_LGDP_M3_CHF <- hd(SF_M3_CHF, series = 1)
plot(HD_LGDP_M3_CHF)

HD_LEER_M3_CHF <- hd(SF_M3_CHF, series = 2)
plot(HD_LEER_M3_CHF)

HD_CHFLT10Y_M3_CHF <- hd(SF_M3_CHF, series = 3)
plot(HD_CHFLT10Y_M3_CHF)

HD_LCTR_M3_CHF <- hd(SF_M3_CHF, series = 4)
plot(HD_LCTR_M3_CHF)

# COUNTERFACTUALS

CF_LGDP_M3_CHF <- cf(SF_M3_CHF, series = 1)
plot(CF_LGDP_M3_CHF)

CF_LEER_M3_CHF <- cf(SF_M3_CHF, series = 2)
plot(CF_LEER_M3_CHF)

CF_CHFLT10Y_M3_CHF <- cf(SF_M3_CHF, series = 3)
plot(CF_CHFLT10Y_M3_CHF)

CF_LCTR_M3_CHF <- cf(SF_M3_CHF, series = 4)
plot(CF_LCTR_M3_CHF)

# (M4***) GDP, ER, CHFLT10Y, LCTR ####

CHFDATA$NIP <- as.numeric(CHFDATA$Date >= "201412")
CHFDATA_M4_exog <- dplyr::select(CHFDATA, NIP)
CHFDATA_M4 <- dplyr::select(CHFDATA, c(GDP, ER, CHFLT10Y, LCTR))

RF_M4_CHF <- vars::VAR(CHFDATA_M4, lag.max = 6, ic = "AIC", exogen = CHFDATA_M4_exog)

# ROBUSTNESS OF THE VAR MODEL

roots(RF_M4_CHF) # OK
NT_M4_CHF <- normality.test(RF_M4_CHF)
print(NT_M4_CHF)
SR_M4_CHF <- serial.test(RF_M4_CHF)
SR_M4_CHF # NO AUTOCORRELATION
plot(stability(RF_M4_CHF, type = "OLS-CUSUM"), nc = 2) # OK

# SVAR

SF_M4_CHF <- id.ngml(RF_M4_CHF)
summary(SF_M4_CHF)

# IRF

IRF_M4_CHF <- irf(SF_M4_CHF, n.ahead = 24)
plot(IRF_M4_CHF, scales = 'free_y')

cores <- parallel::detectCores() - 1
IRFBOOT_M4_CHF <- wild.boot(SF_M4_CHF, distr = "rademacher", n.ahead = 24, nboot = 1000, nc = cores)
CHF_M4 <- plot(IRFBOOT_M4_CHF)#, lowerq = 0.16, upperq = 0.84, percentile = 'hall')
CHF_M4_CUM <- plot(IRFBOOT_M4_CHF, cumulative = 1:4)
summary(IRFBOOT_M4_CHF)
ggsave(filename = "CHF_M4.png", CHF_M4,
       width = 10, height = 9, dpi = 600, units = "in", device='png')

# FEVD

FEVD_M4_CHF <- fevd(SF_M4_CHF, n.ahead = 12)
plot(FEVD_M4_CHF)

# HISTORICAL DECOMPOSITION

HD_GDP_M4_CHF <- hd(SF_M4_CHF, series = 1)
plot(HD_GDP_M4_CHF)

HD_ER_M4_CHF <- hd(SF_M4_CHF, series = 2)
plot(HD_ER_M4_CHF)

HD_CHFLT10Y_M4_CHF <- hd(SF_M4_CHF, series = 3)
plot(HD_CHFLT10Y_M4_CHF)

HD_LCTR_M4_CHF <- hd(SF_M4_CHF, series = 4)
plot(HD_LCTR_M4_CHF)

# COUNTERFACTUALS

CF_GDP_M4_CHF <- cf(SF_M4_CHF, series = 1)
plot(CF_GDP_M4_CHF)

CF_ER_M4_CHF <- cf(SF_M4_CHF, series = 2)
plot(CF_ER_M4_CHF)

CF_CHFLT10Y_M4_CHF <- cf(SF_M4_CHF, series = 3)
plot(CF_CHFLT10Y_M4_CHF)

CF_LCTR_M4_CHF <- cf(SF_M4_CHF, series = 4)
plot(CF_LCTR_M4_CHF)

# (M5) GDP, ER, CHFLT10Y, CTD ####
#DOES NOT WORK - NGML PRESENTS WEIRD VALUES FOR DEG. OF FREEDOM
CHFDATA$NIP <- as.numeric(CHFDATA$Date >= "201412")
CHFDATA_M5_exog <- dplyr::select(CHFDATA, NIP)
CHFDATA_M5 <- dplyr::select(CHFDATA, c(GDP, ER, CHFLT10Y, CTD))

RF_M5_CHF <- vars::VAR(CHFDATA_M5, lag.max = 6, ic = "AIC")#, exogen = CHFDATA_M5_exog)

# ROBUSTNESS OF THE VAR MODEL

roots(RF_M5_CHF) # OK
NT_M5_CHF <- normality.test(RF_M5_CHF)
print(NT_M5_CHF)
SR_M5_CHF <- serial.test(RF_M5_CHF)
SR_M5_CHF # NO AUTOCORRELATION
plot(stability(RF_M5_CHF, type = "OLS-CUSUM"), nc = 2) # OK

# SVAR

SF_M5_CHF <- id.ngml(RF_M5_CHF)
summary(SF_M5_CHF)

# IRF

IRF_M5_CHF <- irf(SF_M5_CHF, n.ahead = 24)
plot(IRF_M5_CHF, scales = 'free_y')

cores <- parallel::detectCores() - 1
IRFBOOT_M5_CHF <- wild.boot(SF_M5_CHF, distr = "rademacher", n.ahead = 24, nboot = 1000, nc = cores)
CHF_M5 <- plot(IRFBOOT_M5_CHF)#, lowerq = 0.16, upperq = 0.84, percentile = 'hall')
CHF_M5_CUM <- plot(IRFBOOT_M5_CHF, cumulative = 1:4)
summary(IRFBOOT_M5_CHF)
ggsave(filename = "CHF_M5.png", CHF_M5,
       width = 10, height = 9, dpi = 600, units = "in", device='png')

# FEVD

FEVD_M5_CHF <- fevd(SF_M5_CHF, n.ahead = 12)
plot(FEVD_M5_CHF)

# HISTORICAL DECOMPOSITION

HD_GDP_M5_CHF <- hd(SF_M5_CHF, series = 1)
plot(HD_GDP_M5_CHF)

HD_ER_M5_CHF <- hd(SF_M5_CHF, series = 2)
plot(HD_ER_M5_CHF)

HD_CHFLT10Y_M5_CHF <- hd(SF_M5_CHF, series = 3)
plot(HD_CHFLT10Y_M5_CHF)

HD_CTD_M5_CHF <- hd(SF_M5_CHF, series = 4)
plot(HD_CTD_M5_CHF)

# COUNTERFACTUALS

CF_GDP_M5_CHF <- cf(SF_M5_CHF, series = 1)
plot(CF_GDP_M5_CHF)

CF_ER_M5_CHF <- cf(SF_M5_CHF, series = 2)
plot(CF_ER_M5_CHF)

CF_CHFLT10Y_M5_CHF <- cf(SF_M5_CHF, series = 3)
plot(CF_CHFLT10Y_M5_CHF)

CF_CTD_M5_CHF <- cf(SF_M5_CHF, series = 4)
plot(CF_CTD_M5_CHF)

# (M6) LGDP, LER, CHFLT10Y, LCTR ####
# DOES NOT WORK, NGML ERROR
CHFDATA$NIP <- as.numeric(CHFDATA$Date >= "201412")
CHFDATA_M6_exog <- dplyr::select(CHFDATA, NIP)
CHFDATA_M6 <- dplyr::select(CHFDATA, c(LGDP, LER, CHFLT10Y, LCTR))

RF_M6_CHF <- vars::VAR(CHFDATA_M6, lag.max = 6, ic = "AIC", exogen = CHFDATA_M6_exog)

# ROBUSTNESS OF THE VAR MODEL

roots(RF_M6_CHF) # OK
NT_M6_CHF <- normality.test(RF_M6_CHF)
print(NT_M6_CHF)
SR_M6_CHF <- serial.test(RF_M6_CHF)
SR_M6_CHF # NO AUTOCORRELATION
plot(stability(RF_M6_CHF, type = "OLS-CUSUM"), nc = 2) # OK

# SVAR

SF_M6_CHF <- id.ngml(RF_M6_CHF)
summary(SF_M6_CHF)

# IRF

IRF_M6_CHF <- irf(SF_M6_CHF, n.ahead = 24)
plot(IRF_M6_CHF, scales = 'free_y')

cores <- parallel::detectCores() - 1
IRFBOOT_M6_CHF <- wild.boot(SF_M6_CHF, distr = "rademacher", n.ahead = 24, nboot = 1000, nc = cores)
CHF_M6 <- plot(IRFBOOT_M6_CHF)#, lowerq = 0.16, upperq = 0.84, percentile = 'hall')
CHF_M6_CUM <- plot(IRFBOOT_M6_CHF, cumulative = 1:4)
summary(IRFBOOT_M6_CHF)
ggsave(filename = "CHF_M6.png", CHF_M6,
       width = 10, height = 9, dpi = 600, units = "in", device='png')

# FEVD

FEVD_M6_CHF <- fevd(SF_M6_CHF, n.ahead = 12)
plot(FEVD_M6_CHF)

# HISTORICAL DECOMPOSITION

HD_LGDP_M6_CHF <- hd(SF_M6_CHF, series = 1)
plot(HD_LGDP_M6_CHF)

HD_LER_M6_CHF <- hd(SF_M6_CHF, series = 2)
plot(HD_LER_M6_CHF)

HD_CHFLT10Y_M6_CHF <- hd(SF_M6_CHF, series = 3)
plot(HD_CHFLT10Y_M6_CHF)

HD_LCTR_M6_CHF <- hd(SF_M6_CHF, series = 4)
plot(HD_LCTR_M6_CHF)

# COUNTERFACTUALS

CF_LGDP_M6_CHF <- cf(SF_M6_CHF, series = 1)
plot(CF_LGDP_M6_CHF)

CF_LER_M6_CHF <- cf(SF_M6_CHF, series = 2)
plot(CF_LER_M6_CHF)

CF_CHFLT10Y_M6_CHF <- cf(SF_M6_CHF, series = 3)
plot(CF_CHFLT10Y_M6_CHF)

CF_LCTR_M6_CHF <- cf(SF_M6_CHF, series = 4)
plot(CF_LCTR_M6_CHF)













































#USING:
#temp_CHF.M <- subset(CHF.M, Date >= "201412" & Date <= "202002")

# (M1) GDP, CHFLT10Y, LCTR ####
#NOT WORKING
CHFDATA$NIP <- as.numeric(CHFDATA$Date >= "201412")
CHFDATA_M1_exog <- dplyr::select(CHFDATA, NIP)
CHFDATA_M1 <- dplyr::select(CHFDATA, c(GDP, CHFLT10Y, LCTR))

RF_M1_CHF <- vars::VAR(CHFDATA_M1, lag.max = 10, ic = "AIC")#, exogen = CHFDATA_M1_exog)

# ROBUSTNESS OF THE VAR MODEL

roots(RF_M1_CHF) # OK
NT_M1_CHF <- normality.test(RF_M1_CHF)
print(NT_M1_CHF)
SR_M1_CHF <- serial.test(RF_M1_CHF)
SR_M1_CHF # NO AUTOCORRELATION
plot(stability(RF_M1_CHF, type = "OLS-CUSUM"), nc = 2) # OK

# SVAR

SF_M1_CHF <- id.ngml(RF_M1_CHF)
summary(SF_M1_CHF)

# IRF

IRF_M1_CHF <- irf(SF_M1_CHF, n.ahead = 24)
plot(IRF_M1_CHF, scales = 'free_y')

cores <- parallel::detectCores() - 1
IRFBOOT_M1_CHF <- wild.boot(SF_M1_CHF, distr = "rademacher", n.ahead = 24, nboot = 1000, nc = cores)
CHF_M1 <- plot(IRFBOOT_M1_CHF)#, cumulative = T)#, lowerq = 0.16, upperq = 0.84, percentile = 'hall')
summary(IRFBOOT_M1_CHF)
ggsave(filename = "CHF_M1.png", CHF_M1,
       width = 10, height = 9, dpi = 600, units = "in", device='png')

# FEVD

FEVD_M1_CHF <- fevd(SF_M1_CHF, n.ahead = 12)
plot(FEVD_M1_CHF)

# HISTORICAL DECOMPOSITION

HD_GDP_M1_CHF <- hd(SF_M1_CHF, series = 1)
plot(HD_GDP_M1_CHF)

HD_CHFLT10Y_M1_CHF <- hd(SF_M1_CHF, series = 2)
plot(HD_CHFLT10Y_M1_CHF)

HD_LCTR_M1_CHF <- hd(SF_M1_CHF, series = 3)
plot(HD_LCTR_M1_CHF)

# COUNTERFACTUALS

CF_GDP_M1_CHF <- cf(SF_M1_CHF, series = 1)
plot(CF_GDP_M1_CHF)

CF_CHFLT10Y_M1_CHF <- cf(SF_M1_CHF, series = 2)
plot(CF_CHFLT10Y_M1_CHF)

CF_LCTR_M1_CHF <- cf(SF_M1_CHF, series = 3)
plot(CF_LCTR_M1_CHF)

# (M2N***) GDP, EER, CHFLT10Y, LCTR ####
# NOT WORKING
CHFDATA$NIP <- as.numeric(CHFDATA$Date >= "201412")
CHFDATA_M2N_exog <- dplyr::select(CHFDATA, NIP)
CHFDATA_M2N <- dplyr::select(CHFDATA, c(GDP, EER, CHFLT10Y, LCTR))

RF_M2N_CHF <- vars::VAR(CHFDATA_M2N, lag.max = 1, ic = "SC")#, exogen = CHFDATA_M2N_exog)

# ROBUSTNESS OF THE VAR MODEL

roots(RF_M2N_CHF) # OK
NT_M2N_CHF <- normality.test(RF_M2N_CHF)
print(NT_M2N_CHF)
SR_M2N_CHF <- serial.test(RF_M2N_CHF)
SR_M2N_CHF # NO AUTOCORRELATION
plot(stability(RF_M2N_CHF, type = "OLS-CUSUM"), nc = 2) # OK

# SVAR

SF_M2N_CHF <- id.ngml(RF_M2N_CHF)
summary(SF_M2N_CHF)

# IRF

IRF_M2N_CHF <- irf(SF_M2N_CHF, n.ahead = 24)
plot(IRF_M2N_CHF, scales = 'free_y')

cores <- parallel::detectCores() - 1
IRFBOOT_M2N_CHF <- wild.boot(SF_M2N_CHF, distr = "rademacher", n.ahead = 24, nboot = 1000, nc = cores)
CHF_M2N <- plot(IRFBOOT_M2N_CHF)#, lowerq = 0.16, upperq = 0.84, percentile = 'hall')
CHF_M2N_CUM <- plot(IRFBOOT_M2N_CHF, cumulative = 1:4)
summary(IRFBOOT_M2N_CHF)
ggsave(filename = "CHF_M2N.png", CHF_M2N,
       width = 10, height = 9, dpi = 600, units = "in", device='png')

# FEVD

FEVD_M2N_CHF <- fevd(SF_M2N_CHF, n.ahead = 12)
plot(FEVD_M2N_CHF)

# HISTORICAL DECOMPOSITION

HD_GDP_M2N_CHF <- hd(SF_M2N_CHF, series = 1)
plot(HD_GDP_M2N_CHF)

HD_EER_M2N_CHF <- hd(SF_M2N_CHF, series = 2)
plot(HD_EER_M2N_CHF)

HD_CHFLT10Y_M2N_CHF <- hd(SF_M2N_CHF, series = 3)
plot(HD_CHFLT10Y_M2N_CHF)

HD_LCTR_M2N_CHF <- hd(SF_M2N_CHF, series = 4)
plot(HD_LCTR_M2N_CHF)

# COUNTERFACTUALS

CF_GDP_M2N_CHF <- cf(SF_M2N_CHF, series = 1)
plot(CF_GDP_M2N_CHF)

CF_EER_M2N_CHF <- cf(SF_M2N_CHF, series = 2)
plot(CF_EER_M2N_CHF)

CF_CHFLT10Y_M2N_CHF <- cf(SF_M2N_CHF, series = 3)
plot(CF_CHFLT10Y_M2N_CHF)

CF_LCTR_M2N_CHF <- cf(SF_M2N_CHF, series = 4)
plot(CF_LCTR_M2N_CHF)

# (M3) LGDP, LEER, CHFLT10Y, LCTR ####
# DOES NOT WORK - NGML DOES NOT LOAD
CHFDATA$NIP <- as.numeric(CHFDATA$Date >= "201412")
CHFDATA_M3_exog <- dplyr::select(CHFDATA, NIP)
CHFDATA_M3 <- dplyr::select(CHFDATA, c(LGDP, LEER, CHFLT10Y, LCTR))

RF_M3_CHF <- vars::VAR(CHFDATA_M3, lag.max = 6, ic = "AIC", exogen = CHFDATA_M3_exog)

# ROBUSTNESS OF THE VAR MODEL

roots(RF_M3_CHF) # OK
NT_M3_CHF <- normality.test(RF_M3_CHF)
print(NT_M3_CHF)
SR_M3_CHF <- serial.test(RF_M3_CHF)
SR_M3_CHF # NO AUTOCORRELATION
plot(stability(RF_M3_CHF, type = "OLS-CUSUM"), nc = 2) # OK

# SVAR

SF_M3_CHF <- id.ngml(RF_M3_CHF)
summary(SF_M3_CHF)

# IRF

IRF_M3_CHF <- irf(SF_M3_CHF, n.ahead = 24)
plot(IRF_M3_CHF, scales = 'free_y')

cores <- parallel::detectCores() - 1
IRFBOOT_M3_CHF <- wild.boot(SF_M3_CHF, distr = "rademacher", n.ahead = 24, nboot = 1000, nc = cores)
CHF_M3 <- plot(IRFBOOT_M3_CHF)#, cumulative = T)#, lowerq = 0.16, upperq = 0.84, percentile = 'hall')
summary(IRFBOOT_M3_CHF)
ggsave(filename = "CHF_M3.png", CHF_M3,
       width = 10, height = 9, dpi = 600, units = "in", device='png')

# FEVD

FEVD_M3_CHF <- fevd(SF_M3_CHF, n.ahead = 12)
plot(FEVD_M3_CHF)

# HISTORICAL DECOMPOSITION

HD_LGDP_M3_CHF <- hd(SF_M3_CHF, series = 1)
plot(HD_LGDP_M3_CHF)

HD_LEER_M3_CHF <- hd(SF_M3_CHF, series = 2)
plot(HD_LEER_M3_CHF)

HD_CHFLT10Y_M3_CHF <- hd(SF_M3_CHF, series = 3)
plot(HD_CHFLT10Y_M3_CHF)

HD_LCTR_M3_CHF <- hd(SF_M3_CHF, series = 4)
plot(HD_LCTR_M3_CHF)

# COUNTERFACTUALS

CF_LGDP_M3_CHF <- cf(SF_M3_CHF, series = 1)
plot(CF_LGDP_M3_CHF)

CF_LEER_M3_CHF <- cf(SF_M3_CHF, series = 2)
plot(CF_LEER_M3_CHF)

CF_CHFLT10Y_M3_CHF <- cf(SF_M3_CHF, series = 3)
plot(CF_CHFLT10Y_M3_CHF)

CF_LCTR_M3_CHF <- cf(SF_M3_CHF, series = 4)
plot(CF_LCTR_M3_CHF)

# (M4***) GDP, ER, CHFLT10Y, LCTR ####

CHFDATA$NIP <- as.numeric(CHFDATA$Date >= "201412")
CHFDATA_M4_exog <- dplyr::select(CHFDATA, NIP)
CHFDATA_M4 <- dplyr::select(CHFDATA, c(GDP, ER, CHFLT10Y, LCTR))

RF_M4_CHF <- vars::VAR(CHFDATA_M4, lag.max = 6, ic = "AIC", exogen = CHFDATA_M4_exog)

# ROBUSTNESS OF THE VAR MODEL

roots(RF_M4_CHF) # OK
NT_M4_CHF <- normality.test(RF_M4_CHF)
print(NT_M4_CHF)
SR_M4_CHF <- serial.test(RF_M4_CHF)
SR_M4_CHF # NO AUTOCORRELATION
plot(stability(RF_M4_CHF, type = "OLS-CUSUM"), nc = 2) # OK

# SVAR

SF_M4_CHF <- id.ngml(RF_M4_CHF)
summary(SF_M4_CHF)

# IRF

IRF_M4_CHF <- irf(SF_M4_CHF, n.ahead = 24)
plot(IRF_M4_CHF, scales = 'free_y')

cores <- parallel::detectCores() - 1
IRFBOOT_M4_CHF <- wild.boot(SF_M4_CHF, distr = "rademacher", n.ahead = 24, nboot = 1000, nc = cores)
CHF_M4 <- plot(IRFBOOT_M4_CHF)#, lowerq = 0.16, upperq = 0.84, percentile = 'hall')
CHF_M4_CUM <- plot(IRFBOOT_M4_CHF, cumulative = 1:4)
summary(IRFBOOT_M4_CHF)
ggsave(filename = "CHF_M4.png", CHF_M4,
       width = 10, height = 9, dpi = 600, units = "in", device='png')

# FEVD

FEVD_M4_CHF <- fevd(SF_M4_CHF, n.ahead = 12)
plot(FEVD_M4_CHF)

# HISTORICAL DECOMPOSITION

HD_GDP_M4_CHF <- hd(SF_M4_CHF, series = 1)
plot(HD_GDP_M4_CHF)

HD_ER_M4_CHF <- hd(SF_M4_CHF, series = 2)
plot(HD_ER_M4_CHF)

HD_CHFLT10Y_M4_CHF <- hd(SF_M4_CHF, series = 3)
plot(HD_CHFLT10Y_M4_CHF)

HD_LCTR_M4_CHF <- hd(SF_M4_CHF, series = 4)
plot(HD_LCTR_M4_CHF)

# COUNTERFACTUALS

CF_GDP_M4_CHF <- cf(SF_M4_CHF, series = 1)
plot(CF_GDP_M4_CHF)

CF_ER_M4_CHF <- cf(SF_M4_CHF, series = 2)
plot(CF_ER_M4_CHF)

CF_CHFLT10Y_M4_CHF <- cf(SF_M4_CHF, series = 3)
plot(CF_CHFLT10Y_M4_CHF)

CF_LCTR_M4_CHF <- cf(SF_M4_CHF, series = 4)
plot(CF_LCTR_M4_CHF)

# (M5) GDP, ER, CHFLT10Y, CTD ####
#DOES NOT WORK - NGML PRESENTS WEIRD VALUES FOR DEG. OF FREEDOM
CHFDATA$NIP <- as.numeric(CHFDATA$Date >= "201412")
CHFDATA_M5_exog <- dplyr::select(CHFDATA, NIP)
CHFDATA_M5 <- dplyr::select(CHFDATA, c(GDP, ER, CHFLT10Y, CTD))

RF_M5_CHF <- vars::VAR(CHFDATA_M5, lag.max = 6, ic = "AIC")#, exogen = CHFDATA_M5_exog)

# ROBUSTNESS OF THE VAR MODEL

roots(RF_M5_CHF) # OK
NT_M5_CHF <- normality.test(RF_M5_CHF)
print(NT_M5_CHF)
SR_M5_CHF <- serial.test(RF_M5_CHF)
SR_M5_CHF # NO AUTOCORRELATION
plot(stability(RF_M5_CHF, type = "OLS-CUSUM"), nc = 2) # OK

# SVAR

SF_M5_CHF <- id.ngml(RF_M5_CHF)
summary(SF_M5_CHF)

# IRF

IRF_M5_CHF <- irf(SF_M5_CHF, n.ahead = 24)
plot(IRF_M5_CHF, scales = 'free_y')

cores <- parallel::detectCores() - 1
IRFBOOT_M5_CHF <- wild.boot(SF_M5_CHF, distr = "rademacher", n.ahead = 24, nboot = 1000, nc = cores)
CHF_M5 <- plot(IRFBOOT_M5_CHF)#, lowerq = 0.16, upperq = 0.84, percentile = 'hall')
CHF_M5_CUM <- plot(IRFBOOT_M5_CHF, cumulative = 1:4)
summary(IRFBOOT_M5_CHF)
ggsave(filename = "CHF_M5.png", CHF_M5,
       width = 10, height = 9, dpi = 600, units = "in", device='png')

# FEVD

FEVD_M5_CHF <- fevd(SF_M5_CHF, n.ahead = 12)
plot(FEVD_M5_CHF)

# HISTORICAL DECOMPOSITION

HD_GDP_M5_CHF <- hd(SF_M5_CHF, series = 1)
plot(HD_GDP_M5_CHF)

HD_ER_M5_CHF <- hd(SF_M5_CHF, series = 2)
plot(HD_ER_M5_CHF)

HD_CHFLT10Y_M5_CHF <- hd(SF_M5_CHF, series = 3)
plot(HD_CHFLT10Y_M5_CHF)

HD_CTD_M5_CHF <- hd(SF_M5_CHF, series = 4)
plot(HD_CTD_M5_CHF)

# COUNTERFACTUALS

CF_GDP_M5_CHF <- cf(SF_M5_CHF, series = 1)
plot(CF_GDP_M5_CHF)

CF_ER_M5_CHF <- cf(SF_M5_CHF, series = 2)
plot(CF_ER_M5_CHF)

CF_CHFLT10Y_M5_CHF <- cf(SF_M5_CHF, series = 3)
plot(CF_CHFLT10Y_M5_CHF)

CF_CTD_M5_CHF <- cf(SF_M5_CHF, series = 4)
plot(CF_CTD_M5_CHF)

# (M6) LGDP, LER, CHFLT10Y, LCTR ####
# DOES NOT WORK, NGML ERROR
CHFDATA$NIP <- as.numeric(CHFDATA$Date >= "201412")
CHFDATA_M6_exog <- dplyr::select(CHFDATA, NIP)
CHFDATA_M6 <- dplyr::select(CHFDATA, c(LGDP, LER, CHFLT10Y, LCTR))

RF_M6_CHF <- vars::VAR(CHFDATA_M6, lag.max = 6, ic = "AIC", exogen = CHFDATA_M6_exog)

# ROBUSTNESS OF THE VAR MODEL

roots(RF_M6_CHF) # OK
NT_M6_CHF <- normality.test(RF_M6_CHF)
print(NT_M6_CHF)
SR_M6_CHF <- serial.test(RF_M6_CHF)
SR_M6_CHF # NO AUTOCORRELATION
plot(stability(RF_M6_CHF, type = "OLS-CUSUM"), nc = 2) # OK

# SVAR

SF_M6_CHF <- id.ngml(RF_M6_CHF)
summary(SF_M6_CHF)

# IRF

IRF_M6_CHF <- irf(SF_M6_CHF, n.ahead = 24)
plot(IRF_M6_CHF, scales = 'free_y')

cores <- parallel::detectCores() - 1
IRFBOOT_M6_CHF <- wild.boot(SF_M6_CHF, distr = "rademacher", n.ahead = 24, nboot = 1000, nc = cores)
CHF_M6 <- plot(IRFBOOT_M6_CHF)#, lowerq = 0.16, upperq = 0.84, percentile = 'hall')
CHF_M6_CUM <- plot(IRFBOOT_M6_CHF, cumulative = 1:4)
summary(IRFBOOT_M6_CHF)
ggsave(filename = "CHF_M6.png", CHF_M6,
       width = 10, height = 9, dpi = 600, units = "in", device='png')

# FEVD

FEVD_M6_CHF <- fevd(SF_M6_CHF, n.ahead = 12)
plot(FEVD_M6_CHF)

# HISTORICAL DECOMPOSITION

HD_LGDP_M6_CHF <- hd(SF_M6_CHF, series = 1)
plot(HD_LGDP_M6_CHF)

HD_LER_M6_CHF <- hd(SF_M6_CHF, series = 2)
plot(HD_LER_M6_CHF)

HD_CHFLT10Y_M6_CHF <- hd(SF_M6_CHF, series = 3)
plot(HD_CHFLT10Y_M6_CHF)

HD_LCTR_M6_CHF <- hd(SF_M6_CHF, series = 4)
plot(HD_LCTR_M6_CHF)

# COUNTERFACTUALS

CF_LGDP_M6_CHF <- cf(SF_M6_CHF, series = 1)
plot(CF_LGDP_M6_CHF)

CF_LER_M6_CHF <- cf(SF_M6_CHF, series = 2)
plot(CF_LER_M6_CHF)

CF_CHFLT10Y_M6_CHF <- cf(SF_M6_CHF, series = 3)
plot(CF_CHFLT10Y_M6_CHF)

CF_LCTR_M6_CHF <- cf(SF_M6_CHF, series = 4)
plot(CF_LCTR_M6_CHF)













































###TEST!### (VLSHORT) LCTR LIP INTLRES ####

CHFDATA_VLSHORT <- dplyr::select(CHFDATA, c(LCTR, LIP, INTLRES))
CHFDATA_VLSHORT_exog <-  dplyr::select(CHFDATA, LUSIR)

RF_VLSHORT_CHF <- vars::VAR(CHFDATA_VLSHORT, lag.max = 5, ic = "SC", exogen = CHFDATA_VLSHORT_exog)

# ROBUSTNESS OF THE VAR MODEL

roots(RF_VLSHORT_CHF) # OK
NT_VLSHORT_CHF <- normality.test(RF_VLSHORT_CHF)
print(NT_VLSHORT_CHF)
SR_VLSHORT_CHF <- serial.test(RF_VLSHORT_CHF)
SR_VLSHORT_CHF # NO AUTOCORRELATION
plot(stability(RF_VLSHORT_CHF, type = "OLS-CUSUM"), nc = 2) # OK

# SVAR

SF_VLSHORT_CHF <- id.ngml(RF_VLSHORT_CHF)
summary(SF_VLSHORT_CHF)

# SIGN RESTRICTIONS

CHFDATA_VLSHORT_signs <- data.frame("Variable" = c("LCTR", "LIP", "INTLRES"), 
                                  "$\\varepsilon$$\\texsubscript{$LCTR$}$$\\rightarrow$" = c("+", "-", "+"),
                                  "$\\varepsilon$$\\texsubscript{$LIP$}$$\\rightarrow$" = c("+", "+", "+"),
                                  "$\\varepsilon$$\\texsubscript{$INTLRES$}$$\\rightarrow$" = c("+", "+", "+"))  
colnames(CHFDATA_VLSHORT_signs) <- c("Variable", "$\\varepsilon$$\\textsubscript{$LCTR$}$$\\rightarrow$",
                                   "$\\varepsilon$$\\textsubscript{$LIP$}$$\\rightarrow$", 
                                   "$\\varepsilon$$\\textsubscript{$INTLRES$}$$\\rightarrow$")

SF_VLSHORT_CHF$B
SF_VLSHORT_CHF$B[2,1] <- SF_VLSHORT_CHF$B[2,1]*(-1)
SF_VLSHORT_CHF$B[c(1, 3),2] <- SF_VLSHORT_CHF$B[c(1, 3),2]*(-1)
SF_VLSHORT_CHF$B[1,3] <- SF_VLSHORT_CHF$B[1,3]*(-1)
SF_VLSHORT_CHF$B

#SF_VLSHORT_CHF$B <- SF_VLSHORT_CHF$B[,c(5, 2, 3, 4, 1)]
#SF_VLSHORT_CHF$B

# IRF

IRF_VLSHORT_CHF <- irf(SF_VLSHORT_CHF, n.ahead = 12)
plot(IRF_VLSHORT_CHF, scales = 'free_y')

cores <- parallel::detectCores() - 1
IRFBOOT_VLSHORT_CHF <- wild.boot(SF_VLSHORT_CHF, n.ahead = 12, nboot = 1000, nc = cores)
CHF_LOG_PRELRES_LCTR_VLSHORT_CHF <- plot(IRFBOOT_VLSHORT_CHF)
ggsave(filename = "CHF_LOG_PRELRES_LCTR_VLSHORT_CHF.png", CHF_LOG_PRELRES_LCTR_VLSHORT_CHF,
       width = 10, height = 9, dpi = 600, units = "in", device='png')

# FEVD

FEVD_VLSHORT_CHF <- fevd(SF_VLSHORT_CHF, n.ahead = 12)
plot(FEVD_VLSHORT_CHF)

# HISTORICAL DECOMPOSITION

HD_LCTR_VLSHORT_CHF <- hd(SF_VLSHORT_CHF, series = 1)
plot(HD_LCTR_VLSHORT_CHF)

HD_IP_VLSHORT_CHF <- hd(SF_VLSHORT_CHF, series = 2)
plot(HD_IP_VLSHORT_CHF)

HD_INTRES_VLSHORT_CHF <- hd(SF_VLSHORT_CHF, series = 3)
plot(HD_INTRES_VLSHORT_CHF)

HD_IR_VLSHORT_CHF <- hd(SF_VLSHORT_CHF, series = 4)
plot(HD_IR_VLSHORT_CHF)

HD_ER_VLSHORT_CHF <- hd(SF_VLSHORT_CHF, series = 5)
plot(HD_ER_VLSHORT_CHF)

# COUNTERFACTUALS

CF_LCTR_VLSHORT_CHF <- cf(SF_VLSHORT_CHF, series = 1)
plot(CF_LCTR_VLSHORT_CHF)

CF_IP_VLSHORT_CHF <- cf(SF_VLSHORT_CHF, series = 2)
plot(CF_IP_VLSHORT_CHF)

CF_INTRES_VLSHORT_CHF <- cf(SF_VLSHORT_CHF, series = 3)
plot(CF_INTRES_VLSHORT_CHF)

CF_IR_VLSHORT_CHF <- cf(SF_VLSHORT_CHF, series = 4)
plot(CF_IR_VLSHORT_CHF)

CF_ER_VLSHORT_CHF <- cf(SF_VLSHORT_CHF, series = 5)
plot(CF_ER_VLSHORT_CHF)

###TEST### (VLNEW2) LCTR LIP INTLRES IR LEER ####

CHFDATA_VLNEW2 <- dplyr::select(CHFDATA, c(LCTR, LIP, INTLRES, IR, LEER))
CHFDATA_VLNEW2_exog <-  dplyr::select(CHFDATA, LUSIR)

RF_VLNEW2_CHF <- vars::VAR(CHFDATA_VLNEW2, lag.max = 5, ic = "SC", exogen = CHFDATA_VLNEW2_exog)

# ROBUSTNESS OF THE VAR MODEL

roots(RF_VLNEW2_CHF) # OK
NT_VLNEW2_CHF <- normality.test(RF_VLNEW2_CHF)
print(NT_VLNEW2_CHF)
SR_VLNEW2_CHF <- serial.test(RF_VLNEW2_CHF)
SR_VLNEW2_CHF # NO AUTOCORRELATION
plot(stability(RF_VLNEW2_CHF, type = "OLS-CUSUM"), nc = 2) # OK

# SVAR

SF_VLNEW2_CHF <- id.ngml(RF_VLNEW2_CHF)
summary(SF_VLNEW2_CHF)

# SIGN RESTRICTIONS

CHFDATA_VLNEW2_signs <- data.frame("Variable" = c("LCTR", "LIP", "INTLRES", "IR", "LEER"), 
                                   "$\\varepsilon$$\\texsubscript{$LCTR$}$$\\rightarrow$" = c("+", "-", "+", "-", "+"),
                                   "$\\varepsilon$$\\texsubscript{$LIP$}$$\\rightarrow$" = c("+", "+", "+", "-", "-"),
                                   "$\\varepsilon$$\\texsubscript{$INTLRES$}$$\\rightarrow$" = c("+", "+", "+", "+", "-"),
                                   "$\\varepsilon$$\\texsubscript{$IR$}$$\\rightarrow$" = c("+", "-", "+", "+", "+"),
                                   "$\\varepsilon$$\\texsubscript{$LEER$}$$\\rightarrow$" = c("+", "-", "+", "-", "+"))  
colnames(CHFDATA_VLNEW2_signs) <- c("Variable", "$\\varepsilon$$\\textsubscript{$LCTR$}$$\\rightarrow$",
                                    "$\\varepsilon$$\\textsubscript{$LIP$}$$\\rightarrow$", 
                                    "$\\varepsilon$$\\textsubscript{$INTLRES$}$$\\rightarrow$",
                                    "$\\varepsilon$$\\textsubscript{$IR$}$$\\rightarrow$",
                                    "$\\varepsilon$$\\textsubscript{$LEER$}$$\\rightarrow$")

signrest <- list(CT = c(1,-1,1,-1,1), IP = c(1,1,1,-1,-1), RES = c(1,1,1,1,-1), IR = c(1,-1,1,1,1), EER = c(1,-1,1,-1,1))

SF_VLNEW2_CHF$B
SF_VLNEW2_CHF$B[2,1] <- SF_VLNEW2_CHF$B[2,1]*(-1)
SF_VLNEW2_CHF$B[c(1, 3),2] <- SF_VLNEW2_CHF$B[c(1, 3),2]*(-1)
SF_VLNEW2_CHF$B[c(1, 4:5),3] <- SF_VLNEW2_CHF$B[c(1, 4:5),3]*(-1)
SF_VLNEW2_CHF$B[c(2, 5),4] <- SF_VLNEW2_CHF$B[c(2, 5),4]*(-1)
SF_VLNEW2_CHF$B[c(1, 4),5] <- SF_VLNEW2_CHF$B[c(1, 4),5]*(-1)
SF_VLNEW2_CHF$B

#SF_VLNEW2_CHF$B <- SF_VLNEW2_CHF$B[,c(5, 2, 3, 4, 1)]
#SF_VLNEW2_CHF$B

# IRF

IRF_VLNEW2_CHF <- irf(SF_VLNEW2_CHF, n.ahead = 12)
plot(IRF_VLNEW2_CHF, scales = 'free_y')

cores <- parallel::detectCores() - 1
IRFBOOT_VLNEW2_CHF <- wild.boot(SF_VLNEW2_CHF, n.ahead = 12, nboot = 1000, nc = cores, signrest = signrest)
summary(IRFBOOT_VLNEW2_CHF)
CHF_LOG_PRELRES_LCTR2 <- plot(IRFBOOT_VLNEW2_CHF)
ggsave(filename = "CHF_LOG_PRELRES_LCTR2.png", CHF_LOG_PRELRES_LCTR2,
       width = 10, height = 9, dpi = 600, units = "in", device='png')

# FEVD

FEVD_VLNEW2_CHF <- fevd(SF_VLNEW2_CHF, n.ahead = 12)
plot(FEVD_VLNEW2_CHF)

# HISTORICAL DECOMPOSITION

HD_LCTR_VLNEW2_CHF <- hd(SF_VLNEW2_CHF, series = 1)
plot(HD_LCTR_VLNEW2_CHF)

HD_IP_VLNEW2_CHF <- hd(SF_VLNEW2_CHF, series = 2)
plot(HD_IP_VLNEW2_CHF)

HD_INTRES_VLNEW2_CHF <- hd(SF_VLNEW2_CHF, series = 3)
plot(HD_INTRES_VLNEW2_CHF)

HD_IR_VLNEW2_CHF <- hd(SF_VLNEW2_CHF, series = 4)
plot(HD_IR_VLNEW2_CHF)

HD_ER_VLNEW2_CHF <- hd(SF_VLNEW2_CHF, series = 5)
plot(HD_ER_VLNEW2_CHF)

# COUNTERFACTUALS

CF_LCTR_VLNEW2_CHF <- cf(SF_VLNEW2_CHF, series = 1)
plot(CF_LCTR_VLNEW2_CHF)

CF_IP_VLNEW2_CHF <- cf(SF_VLNEW2_CHF, series = 2)
plot(CF_IP_VLNEW2_CHF)

CF_INTRES_VLNEW2_CHF <- cf(SF_VLNEW2_CHF, series = 3)
plot(CF_INTRES_VLNEW2_CHF)

CF_IR_VLNEW2_CHF <- cf(SF_VLNEW2_CHF, series = 4)
plot(CF_IR_VLNEW2_CHF)

CF_ER_VLNEW2_CHF <- cf(SF_VLNEW2_CHF, series = 5)
plot(CF_ER_VLNEW2_CHF)

###TEST!### (VLNEW3) LCTR LIP INTLRES LEER ####

CHFDATA_VLNEW3 <- dplyr::select(CHFDATA, c(LCTR, LIP, INTLRES, LEER))
#CHFDATA_VLNEW3_exog <-  dplyr::select(CHFDATA, LUSIR)

RF_VLNEW3_CHF <- vars::VAR(CHFDATA_VLNEW3, lag.max = 5, ic = "SC")#, exogen = CHFDATA_VLNEW3_exog)

# ROBUSTNESS OF THE VAR MODEL

roots(RF_VLNEW3_CHF) # OK
NT_VLNEW3_CHF <- normality.test(RF_VLNEW3_CHF)
print(NT_VLNEW3_CHF)
SR_VLNEW3_CHF <- serial.test(RF_VLNEW3_CHF)
SR_VLNEW3_CHF # NO AUTOCORRELATION
plot(stability(RF_VLNEW3_CHF, type = "OLS-CUSUM"), nc = 2) # OK

# SVAR

SF_VLNEW3_CHF <- id.ngml(RF_VLNEW3_CHF)
summary(SF_VLNEW3_CHF)

# SIGN RESTRICTIONS

CHFDATA_VLNEW3_signs <- data.frame("Variable" = c("LCTR", "LIP", "INTLRES", "LEER"), 
                                  "$\\varepsilon$$\\texsubscript{$LCTR$}$$\\rightarrow$" = c("+", "-", "+", "+"),
                                  "$\\varepsilon$$\\texsubscript{$LIP$}$$\\rightarrow$" = c("+", "+", "+", "-"),
                                  "$\\varepsilon$$\\texsubscript{$INTLRES$}$$\\rightarrow$" = c("+", "+", "+", "-"),
                                  "$\\varepsilon$$\\texsubscript{$LEER$}$$\\rightarrow$" = c("+", "-", "+", "+"))  
colnames(CHFDATA_VLNEW3_signs) <- c("Variable", "$\\varepsilon$$\\textsubscript{$LCTR$}$$\\rightarrow$",
                                   "$\\varepsilon$$\\textsubscript{$LIP$}$$\\rightarrow$", 
                                   "$\\varepsilon$$\\textsubscript{$INTLRES$}$$\\rightarrow$",
                                   "$\\varepsilon$$\\textsubscript{$LEER$}$$\\rightarrow$")

signrest <- list(CT = c(1,-1,1,1), IP = c(1,1,1,-1), RES = c(1,1,1,-1), EER = c(1,-1,1,1))

SF_VLNEW3_CHF$B
#SF_VLNEW3_CHF$B[2,1] <- SF_VLNEW3_CHF$B[2,1]*(-1)
SF_VLNEW3_CHF$B[c(1, 4),2] <- SF_VLNEW3_CHF$B[c(1, 4),2]*(-1)
SF_VLNEW3_CHF$B[2,3] <- SF_VLNEW3_CHF$B[2,3]*(-1)
SF_VLNEW3_CHF$B[c(1, 3),4] <- SF_VLNEW3_CHF$B[c(1, 3),4]*(-1)
#SF_VLNEW3_CHF$B[c(1, 3),5] <- SF_VLNEW3_CHF$B[c(1, 3),5]*(-1)
SF_VLNEW3_CHF$B

#SF_VLNEW3_CHF$B <- SF_VLNEW3_CHF$B[,c(5, 2, 3, 4, 1)]
#SF_VLNEW3_CHF$B

# IRF

IRF_VLNEW3_CHF <- irf(SF_VLNEW3_CHF, n.ahead = 12)
plot(IRF_VLNEW3_CHF, scales = 'free_y')

cores <- parallel::detectCores() - 1
IRFBOOT_VLNEW3_CHF <- wild.boot(SF_VLNEW3_CHF, distr = "rademacher", n.ahead = 12, nboot = 500, nc = cores, signrest = signrest)
CHF_VLNEW3 <- plot(IRFBOOT_VLNEW3_CHF)
summary(IRFBOOT_VLNEW3_CHF)
ggsave(filename = "CHF_VLNEW3.png", CHF_VLNEW3,
       width = 10, height = 9, dpi = 600, units = "in", device='png')

# FEVD

FEVD_VLNEW3_CHF <- fevd(SF_VLNEW3_CHF, n.ahead = 12)
plot(FEVD_VLNEW3_CHF)

# HISTORICAL DECOMPOSITION

HD_LCTR_VLNEW3_CHF <- hd(SF_VLNEW3_CHF, series = 1)
plot(HD_LCTR_VLNEW3_CHF)

HD_IP_VLNEW3_CHF <- hd(SF_VLNEW3_CHF, series = 2)
plot(HD_IP_VLNEW3_CHF)

HD_INTRES_VLNEW3_CHF <- hd(SF_VLNEW3_CHF, series = 3)
plot(HD_INTRES_VLNEW3_CHF)

HD_IR_VLNEW3_CHF <- hd(SF_VLNEW3_CHF, series = 4)
plot(HD_IR_VLNEW3_CHF)

HD_ER_VLNEW3_CHF <- hd(SF_VLNEW3_CHF, series = 5)
plot(HD_ER_VLNEW3_CHF)

# COUNTERFACTUALS

CF_LCTR_VLNEW3_CHF <- cf(SF_VLNEW3_CHF, series = 1)
plot(CF_LCTR_VLNEW3_CHF)

CF_IP_VLNEW3_CHF <- cf(SF_VLNEW3_CHF, series = 2)
plot(CF_IP_VLNEW3_CHF)

CF_INTRES_VLNEW3_CHF <- cf(SF_VLNEW3_CHF, series = 3)
plot(CF_INTRES_VLNEW3_CHF)

CF_IR_VLNEW3_CHF <- cf(SF_VLNEW3_CHF, series = 4)
plot(CF_IR_VLNEW3_CHF)

CF_ER_VLNEW3_CHF <- cf(SF_VLNEW3_CHF, series = 5)
plot(CF_ER_VLNEW3_CHF)

###TEST### (VLNEW4) LCTR LIP INTLRES IR LEER ####

CHFDATA_VLNEW4 <- dplyr::select(CHFDATA, c(LCTR, LIP, LXM, IR, LEER))
CHFDATA_VLNEW4_exog <-  dplyr::select(CHFDATA, LUSIR)

RF_VLNEW4_CHF <- vars::VAR(CHFDATA_VLNEW4, lag.max = 5, ic = "SC")

# ROBUSTNESS OF THE VAR MODEL

roots(RF_VLNEW4_CHF) # OK
NT_VLNEW4_CHF <- normality.test(RF_VLNEW4_CHF)
print(NT_VLNEW4_CHF)
SR_VLNEW4_CHF <- serial.test(RF_VLNEW4_CHF)
SR_VLNEW4_CHF # NO AUTOCORRELATION
plot(stability(RF_VLNEW4_CHF, type = "OLS-CUSUM"), nc = 2) # OK

# SVAR

SF_VLNEW4_CHF <- id.ngml(RF_VLNEW4_CHF)
summary(SF_VLNEW4_CHF)

# SIGN RESTRICTIONS

CHFDATA_VLNEW4_signs <- data.frame("Variable" = c("LCTR", "LIP", "LXM", "IR", "LEER"), 
                                   "$\\varepsilon$$\\texsubscript{$LCTR$}$$\\rightarrow$" = c("+", "-", "-", "-", "+"),
                                   "$\\varepsilon$$\\texsubscript{$LIP$}$$\\rightarrow$" = c("+", "+", "+", "-", "-"),
                                   "$\\varepsilon$$\\texsubscript{$LXM$}$$\\rightarrow$" = c("+", "+", "+", "+", "-"),
                                   "$\\varepsilon$$\\texsubscript{$IR$}$$\\rightarrow$" = c("+", "-", "-", "+", "+"),
                                   "$\\varepsilon$$\\texsubscript{$LEER$}$$\\rightarrow$" = c("+", "-", "+", "-", "+"))  
colnames(CHFDATA_VLNEW4_signs) <- c("Variable", "$\\varepsilon$$\\textsubscript{$LCTR$}$$\\rightarrow$",
                                    "$\\varepsilon$$\\textsubscript{$LIP$}$$\\rightarrow$", 
                                    "$\\varepsilon$$\\textsubscript{$LXM$}$$\\rightarrow$",
                                    "$\\varepsilon$$\\textsubscript{$IR$}$$\\rightarrow$",
                                    "$\\varepsilon$$\\textsubscript{$LEER$}$$\\rightarrow$")

signrest <- list(CT = c(1,-1,-1,-1,1), IP = c(1,1,1,-1,-1), NX = c(1,1,1,1,-1), IR = c(1,-1,-1,1,1), EER = c(1,-1,1,-1,1))

SF_VLNEW4_CHF$B
SF_VLNEW4_CHF$B[2,1] <- SF_VLNEW4_CHF$B[2,1]*(-1)
SF_VLNEW4_CHF$B[c(1, 3),2] <- SF_VLNEW4_CHF$B[c(1, 3),2]*(-1)
SF_VLNEW4_CHF$B[c(1, 4:5),3] <- SF_VLNEW4_CHF$B[c(1, 4:5),3]*(-1)
SF_VLNEW4_CHF$B[c(2, 5),4] <- SF_VLNEW4_CHF$B[c(2, 5),4]*(-1)
SF_VLNEW4_CHF$B[c(1, 4),5] <- SF_VLNEW4_CHF$B[c(1, 4),5]*(-1)
SF_VLNEW4_CHF$B

#SF_VLNEW4_CHF$B <- SF_VLNEW4_CHF$B[,c(5, 2, 3, 4, 1)]
#SF_VLNEW4_CHF$B

# IRF

IRF_VLNEW4_CHF <- irf(SF_VLNEW4_CHF, n.ahead = 12)
plot(IRF_VLNEW4_CHF, scales = 'free_y')

cores <- parallel::detectCores() - 1
IRFBOOT_VLNEW4_CHF <- wild.boot(SF_VLNEW4_CHF, n.ahead = 12, nboot = 1000, nc = cores, signrest = signrest)
summary(IRFBOOT_VLNEW4_CHF)
CHF_VLNEW4 <- plot(IRFBOOT_VLNEW4_CHF)
ggsave(filename = "CHF_VLNEW4.png", VLNEW4,
       width = 10, height = 9, dpi = 600, units = "in", device='png')

# FEVD

FEVD_VLNEW4_CHF <- fevd(SF_VLNEW4_CHF, n.ahead = 12)
plot(FEVD_VLNEW4_CHF)

# HISTORICAL DECOMPOSITION

HD_LCTR_VLNEW4_CHF <- hd(SF_VLNEW4_CHF, series = 1)
plot(HD_LCTR_VLNEW4_CHF)

HD_IP_VLNEW4_CHF <- hd(SF_VLNEW4_CHF, series = 2)
plot(HD_IP_VLNEW4_CHF)

HD_INTRES_VLNEW4_CHF <- hd(SF_VLNEW4_CHF, series = 3)
plot(HD_INTRES_VLNEW4_CHF)

HD_IR_VLNEW4_CHF <- hd(SF_VLNEW4_CHF, series = 4)
plot(HD_IR_VLNEW4_CHF)

HD_ER_VLNEW4_CHF <- hd(SF_VLNEW4_CHF, series = 5)
plot(HD_ER_VLNEW4_CHF)

# COUNTERFACTUALS

CF_LCTR_VLNEW4_CHF <- cf(SF_VLNEW4_CHF, series = 1)
plot(CF_LCTR_VLNEW4_CHF)

CF_IP_VLNEW4_CHF <- cf(SF_VLNEW4_CHF, series = 2)
plot(CF_IP_VLNEW4_CHF)

CF_INTRES_VLNEW4_CHF <- cf(SF_VLNEW4_CHF, series = 3)
plot(CF_INTRES_VLNEW4_CHF)

CF_IR_VLNEW4_CHF <- cf(SF_VLNEW4_CHF, series = 4)
plot(CF_IR_VLNEW4_CHF)

CF_ER_VLNEW4_CHF <- cf(SF_VLNEW4_CHF, series = 5)
plot(CF_ER_VLNEW4_CHF)


###BEST!### (VLNEW) LCTR LIP INTLRES LIR LEER ####

CHFDATA_VLNEW <- dplyr::select(CHFDATA, c(LCTR, LIP, INTLRES, LIR, LEER))
#CHFDATA_VLNEW_exog <-  dplyr::select(CHFDATA, LUSIR)

RF_VLNEW_CHF <- vars::VAR(CHFDATA_VLNEW, lag.max = 5, ic = "SC")#, exogen = CHFDATA_VLNEW_exog)

# ROBUSTNESS OF THE VAR MODEL

roots(RF_VLNEW_CHF) # OK
NT_VLNEW_CHF <- normality.test(RF_VLNEW_CHF)
print(NT_VLNEW_CHF)
SR_VLNEW_CHF <- serial.test(RF_VLNEW_CHF)
SR_VLNEW_CHF # NO AUTOCORRELATION
plot(stability(RF_VLNEW_CHF, type = "OLS-CUSUM"), nc = 2) # OK

# SVAR

SF_VLNEW_CHF <- id.ngml(RF_VLNEW_CHF)
summary(SF_VLNEW_CHF)

# SIGN RESTRICTIONS

CHFDATA_VLNEW_signs <- data.frame("Variable" = c("LCTR", "LIP", "INTLRES", "LIR", "LEER"), 
                                  "$\\varepsilon$$\\texsubscript{$LCTR$}$$\\rightarrow$" = c("+", "-", "+", "-", "+"),
                                  "$\\varepsilon$$\\texsubscript{$LIP$}$$\\rightarrow$" = c("+", "+", "+", "-", "-"),
                                  "$\\varepsilon$$\\texsubscript{$INTLRES$}$$\\rightarrow$" = c("+", "+", "+", "+", "-"),
                                  "$\\varepsilon$$\\texsubscript{$LIR$}$$\\rightarrow$" = c("+", "-", "+", "+", "+"),
                                  "$\\varepsilon$$\\texsubscript{$LEER$}$$\\rightarrow$" = c("+", "-", "+", "-", "+"))  
colnames(CHFDATA_VLNEW_signs) <- c("Variable", "$\\varepsilon$$\\textsubscript{$LCTR$}$$\\rightarrow$",
                                   "$\\varepsilon$$\\textsubscript{$LIP$}$$\\rightarrow$", 
                                   "$\\varepsilon$$\\textsubscript{$INTLRES$}$$\\rightarrow$",
                                   "$\\varepsilon$$\\textsubscript{$LIR$}$$\\rightarrow$",
                                   "$\\varepsilon$$\\textsubscript{$LEER$}$$\\rightarrow$")

signrest <- list(CT = c(1,-1,1,-1,1), IP = c(1,1,1,-1,-1), RES = c(1,1,1,1,-1), IR = c(1,-1,1,1,1), EER = c(1,-1,1,-1,1))

SF_VLNEW_CHF$B
SF_VLNEW_CHF$B[2,1] <- SF_VLNEW_CHF$B[2,1]*(-1)
SF_VLNEW_CHF$B[c(1, 3),2] <- SF_VLNEW_CHF$B[c(1, 3),2]*(-1)
SF_VLNEW_CHF$B[c(1, 4:5),3] <- SF_VLNEW_CHF$B[c(1, 4:5),3]*(-1)
SF_VLNEW_CHF$B[1,4] <- SF_VLNEW_CHF$B[1,4]*(-1)
SF_VLNEW_CHF$B[c(1, 3),5] <- SF_VLNEW_CHF$B[c(1, 3),5]*(-1)
SF_VLNEW_CHF$B

#SF_VLNEW_CHF$B <- SF_VLNEW_CHF$B[,c(5, 2, 3, 4, 1)]
#SF_VLNEW_CHF$B

# IRF

IRF_VLNEW_CHF <- irf(SF_VLNEW_CHF, n.ahead = 12)
plot(IRF_VLNEW_CHF, scales = 'free_y')

cores <- parallel::detectCores() - 1
IRFBOOT_VLNEW_CHF <- wild.boot(SF_VLNEW_CHF, distr = "rademacher", n.ahead = 12, nboot = 1000, nc = cores, signrest = signrest)
CHF_LOG_PRELRES_LCTR <- plot(IRFBOOT_VLNEW_CHF, lowerq = 0.16, upperq = 0.84, percentile = 'hall')
summary(IRFBOOT_VLNEW_CHF)
ggsave(filename = "CHF_LOG_PRELRES_LCTR.png", CHF_LOG_PRELRES_LCTR,
       width = 10, height = 9, dpi = 600, units = "in", device='png')

# FEVD

FEVD_VLNEW_CHF <- fevd(SF_VLNEW_CHF, n.ahead = 12)
plot(FEVD_VLNEW_CHF)

# HISTORICAL DECOMPOSITION

HD_LCTR_VLNEW_CHF <- hd(SF_VLNEW_CHF, series = 1)
plot(HD_LCTR_VLNEW_CHF)

HD_IP_VLNEW_CHF <- hd(SF_VLNEW_CHF, series = 2)
plot(HD_IP_VLNEW_CHF)

HD_INTRES_VLNEW_CHF <- hd(SF_VLNEW_CHF, series = 3)
plot(HD_INTRES_VLNEW_CHF)

HD_IR_VLNEW_CHF <- hd(SF_VLNEW_CHF, series = 4)
plot(HD_IR_VLNEW_CHF)

HD_ER_VLNEW_CHF <- hd(SF_VLNEW_CHF, series = 5)
plot(HD_ER_VLNEW_CHF)

# COUNTERFACTUALS

CF_LCTR_VLNEW_CHF <- cf(SF_VLNEW_CHF, series = 1)
plot(CF_LCTR_VLNEW_CHF)

CF_IP_VLNEW_CHF <- cf(SF_VLNEW_CHF, series = 2)
plot(CF_IP_VLNEW_CHF)

CF_INTRES_VLNEW_CHF <- cf(SF_VLNEW_CHF, series = 3)
plot(CF_INTRES_VLNEW_CHF)

CF_IR_VLNEW_CHF <- cf(SF_VLNEW_CHF, series = 4)
plot(CF_IR_VLNEW_CHF)

CF_ER_VLNEW_CHF <- cf(SF_VLNEW_CHF, series = 5)
plot(CF_ER_VLNEW_CHF)

# MXN ####
###BEST!### (VLNEW) LCTR LIP INTLRES LIR LEER ####

MXNDATA_VLNEW <- dplyr::select(MXNDATA, c(LCTR, LIP, INTLRES, LIR, LEER))
#MXNDATA_VLNEW_exog <- dplyr::select(MXNDATA, LUSIR)

RF_VLNEW_MXN <- vars::VAR(MXNDATA_VLNEW, lag.max = 5, ic = "SC")#, exogen = MXNDATA_VLNEW_exog)

# ROBUSTNESS OF THE VAR MODEL

roots(RF_VLNEW_MXN) # OK
NT_VLNEW_MXN <- normality.test(RF_VLNEW_MXN)
print(NT_VLNEW_MXN)
SR_VLNEW_MXN <- serial.test(RF_VLNEW_MXN)
SR_VLNEW_MXN # NO AUTOCORRELATION
plot(stability(RF_VLNEW_MXN, type = "OLS-CUSUM"), nc = 2) # OK

# SVAR

SF_VLNEW_MXN <- id.ngml(RF_VLNEW_MXN)
summary(SF_VLNEW_MXN)

# SIGN RESTRICTIONS

MXNDATA_VLNEW_signs <- data.frame("Variable" = c("LCTR", "LIP", "INTLRES", "LIR", "LEER"), 
                                  "$\\varepsilon$$\\texsubscript{$LCTR$}$$\\rightarrow$" = c("+", "-", "+", "-", "+"),
                                  "$\\varepsilon$$\\texsubscript{$LIP$}$$\\rightarrow$" = c("+", "+", "+", "-", "-"),
                                  "$\\varepsilon$$\\texsubscript{$INTLRES$}$$\\rightarrow$" = c("+", "+", "+", "+", "-"),
                                  "$\\varepsilon$$\\texsubscript{$LIR$}$$\\rightarrow$" = c("+", "-", "+", "+", "+"),
                                  "$\\varepsilon$$\\texsubscript{$LEER$}$$\\rightarrow$" = c("+", "-", "+", "-", "+"))  
colnames(MXNDATA_VLNEW_signs) <- c("Variable", "$\\varepsilon$$\\textsubscript{$LCTR$}$$\\rightarrow$",
                                   "$\\varepsilon$$\\textsubscript{$LIP$}$$\\rightarrow$", 
                                   "$\\varepsilon$$\\textsubscript{$INTLRES$}$$\\rightarrow$",
                                   "$\\varepsilon$$\\textsubscript{$LIR$}$$\\rightarrow$",
                                   "$\\varepsilon$$\\textsubscript{$LEER$}$$\\rightarrow$")

signrest <- list(CT = c(1,-1,1,-1,1), IP = c(1,1,1,-1,-1), RES = c(1,1,1,1,-1), IR = c(1,-1,1,1,1), EER = c(1,-1,1,-1,1))

SF_VLNEW_MXN$B
SF_VLNEW_MXN$B[c(4:5),1] <- SF_VLNEW_MXN$B[c(4:5),1]*(-1)
SF_VLNEW_MXN$B[c(3, 5),2] <- SF_VLNEW_MXN$B[c(3, 5),2]*(-1)
SF_VLNEW_MXN$B[1,3] <- SF_VLNEW_MXN$B[1,3]*(-1)
SF_VLNEW_MXN$B[c(2:3),4] <- SF_VLNEW_MXN$B[c(2:3),4]*(-1)
SF_VLNEW_MXN$B[4,5] <- SF_VLNEW_MXN$B[4,5]*(-1)
SF_VLNEW_MXN$B

#SF_VLNEW_MXN$B <- SF_VLNEW_MXN$B[,c(5, 2, 3, 4, 1)]
#SF_VLNEW_MXN$B

# IRF

IRF_VLNEW_MXN <- irf(SF_VLNEW_MXN, n.ahead = 12)
plot(IRF_VLNEW_MXN, scales = 'free_y')

cores <- parallel::detectCores() - 1
IRFBOOT_VLNEW_MXN <- wild.boot(SF_VLNEW_MXN, distr = "rademacher", n.ahead = 12, nboot = 1000, nc = cores, signrest = signrest)
MXN_LOG_PRELRES_LCTR <- plot(IRFBOOT_VLNEW_MXN, lowerq = 0.16, upperq = 0.84, percentile = 'hall')
summary(IRFBOOT_VLNEW_MXN)
ggsave(filename = "MXN_LOG_PRELRES_LCTR.png", MXN_LOG_PRELRES_LCTR,
       width = 10, height = 9, dpi = 600, units = "in", device='png')

# FEVD

FEVD_VLNEW_MXN <- fevd(SF_VLNEW_MXN, n.ahead = 12)
plot(FEVD_VLNEW_MXN)

# HISTORICAL DECOMPOSITION

HD_LCTR_VLNEW_MXN <- hd(SF_VLNEW_MXN, series = 1)
plot(HD_LCTR_VLNEW_MXN)

HD_IP_VLNEW_MXN <- hd(SF_VLNEW_MXN, series = 2)
plot(HD_IP_VLNEW_MXN)

HD_INTRES_VLNEW_MXN <- hd(SF_VLNEW_MXN, series = 3)
plot(HD_INTRES_VLNEW_MXN)

HD_IR_VLNEW_MXN <- hd(SF_VLNEW_MXN, series = 4)
plot(HD_IR_VLNEW_MXN)

HD_ER_VLNEW_MXN <- hd(SF_VLNEW_MXN, series = 5)
plot(HD_ER_VLNEW_MXN)

# COUNTERFACTUALS

CF_LCTR_VLNEW_MXN <- cf(SF_VLNEW_MXN, series = 1)
plot(CF_LCTR_VLNEW_MXN)

CF_IP_VLNEW_MXN <- cf(SF_VLNEW_MXN, series = 2)
plot(CF_IP_VLNEW_MXN)

CF_INTRES_VLNEW_MXN <- cf(SF_VLNEW_MXN, series = 3)
plot(CF_INTRES_VLNEW_MXN)

CF_IR_VLNEW_MXN <- cf(SF_VLNEW_MXN, series = 4)
plot(CF_IR_VLNEW_MXN)

CF_ER_VLNEW_MXN <- cf(SF_VLNEW_MXN, series = 5)
plot(CF_ER_VLNEW_MXN)

# RBL ####
###BEST!### (VLNEW) LCTR LIP INTLRES LIR LEER ####

RBLDATA_VLNEW <- dplyr::select(RBLDATA, c(LCTR, LIP, INTLRES, LIR, LEER))
#RBLDATA_VLNEW_exog <- dplyr::select(RBLDATA, LUSIR)

RF_VLNEW_RBL <- vars::VAR(RBLDATA_VLNEW, lag.max = 5, ic = "SC")#, exogen = RBLDATA_VLNEW_exog)

# ROBUSTNESS OF THE VAR MODEL

roots(RF_VLNEW_RBL) # OK
NT_VLNEW_RBL <- normality.test(RF_VLNEW_RBL)
print(NT_VLNEW_RBL)
SR_VLNEW_RBL <- serial.test(RF_VLNEW_RBL)
SR_VLNEW_RBL # NO AUTOCORRELATION
plot(stability(RF_VLNEW_RBL, type = "OLS-CUSUM"), nc = 2) # OK

# SVAR

SF_VLNEW_RBL <- id.ngml(RF_VLNEW_RBL)
summary(SF_VLNEW_RBL)

# SIGN RESTRICTIONS

RBLDATA_VLNEW_signs <- data.frame("Variable" = c("LCTR", "LIP", "INTLRES", "LIR", "LEER"), 
                                  "$\\varepsilon$$\\texsubscript{$LCTR$}$$\\rightarrow$" = c("+", "-", "+", "-", "+"),
                                  "$\\varepsilon$$\\texsubscript{$LIP$}$$\\rightarrow$" = c("+", "+", "+", "-", "-"),
                                  "$\\varepsilon$$\\texsubscript{$INTLRES$}$$\\rightarrow$" = c("+", "+", "+", "+", "-"),
                                  "$\\varepsilon$$\\texsubscript{$LIR$}$$\\rightarrow$" = c("+", "-", "+", "+", "+"),
                                  "$\\varepsilon$$\\texsubscript{$LEER$}$$\\rightarrow$" = c("+", "-", "+", "-", "+"))  
colnames(RBLDATA_VLNEW_signs) <- c("Variable", "$\\varepsilon$$\\textsubscript{$LCTR$}$$\\rightarrow$",
                                   "$\\varepsilon$$\\textsubscript{$LIP$}$$\\rightarrow$", 
                                   "$\\varepsilon$$\\textsubscript{$INTLRES$}$$\\rightarrow$",
                                   "$\\varepsilon$$\\textsubscript{$LIR$}$$\\rightarrow$",
                                   "$\\varepsilon$$\\textsubscript{$LEER$}$$\\rightarrow$")

SF_VLNEW_RBL$B
SF_VLNEW_RBL$B[c(2, 5),1] <- SF_VLNEW_RBL$B[c(2, 5),1]*(-1)
SF_VLNEW_RBL$B[c(1, 4),2] <- SF_VLNEW_RBL$B[c(1, 4),2]*(-1)
SF_VLNEW_RBL$B[c(1:2, 5),3] <- SF_VLNEW_RBL$B[c(1:2, 5),3]*(-1)
SF_VLNEW_RBL$B[5,4] <- SF_VLNEW_RBL$B[5,4]*(-1)
SF_VLNEW_RBL$B[c(3:4),5] <- SF_VLNEW_RBL$B[c(3:4),5]*(-1)
SF_VLNEW_RBL$B

#SF_VLNEW_RBL$B <- SF_VLNEW_RBL$B[,c(5, 2, 3, 4, 1)]
#SF_VLNEW_RBL$B

# IRF

IRF_VLNEW_RBL <- irf(SF_VLNEW_RBL, n.ahead = 12)
plot(IRF_VLNEW_RBL, scales = 'free_y')

cores <- parallel::detectCores() - 1
IRFBOOT_VLNEW_RBL <- wild.boot(SF_VLNEW_RBL, distr = "rademacher", n.ahead = 12, nboot = 1000, nc = cores, signrest = signrest)
RBL_LOG_PRELRES_LCTR <- plot(IRFBOOT_VLNEW_RBL, lowerq = 0.16, upperq = 0.84, percentile = 'hall')
summary(IRFBOOT_VLNEW_RBL)
ggsave(filename = "RBL_LOG_PRELRES_LCTR.png", RBL_LOG_PRELRES_LCTR,
       width = 10, height = 9, dpi = 600, units = "in", device='png')

# FEVD

FEVD_VLNEW_RBL <- fevd(SF_VLNEW_RBL, n.ahead = 12, )
plot(FEVD_VLNEW_RBL)

# HISTORICAL DECOMPOSITION

HD_LCTR_VLNEW_RBL <- hd(SF_VLNEW_RBL, series = 1)
plot(HD_LCTR_VLNEW_RBL)

HD_IP_VLNEW_RBL <- hd(SF_VLNEW_RBL, series = 2)
plot(HD_IP_VLNEW_RBL)

HD_INTRES_VLNEW_RBL <- hd(SF_VLNEW_RBL, series = 3)
plot(HD_INTRES_VLNEW_RBL)

HD_IR_VLNEW_RBL <- hd(SF_VLNEW_RBL, series = 4)
plot(HD_IR_VLNEW_RBL)

HD_ER_VLNEW_RBL <- hd(SF_VLNEW_RBL, series = 5)
plot(HD_ER_VLNEW_RBL)

# COUNTERFACTUALS

CF_LCTR_VLNEW_RBL <- cf(SF_VLNEW_RBL, series = 1)
plot(CF_LCTR_VLNEW_RBL)

CF_IP_VLNEW_RBL <- cf(SF_VLNEW_RBL, series = 2)
plot(CF_IP_VLNEW_RBL)

CF_INTRES_VLNEW_RBL <- cf(SF_VLNEW_RBL, series = 3)
plot(CF_INTRES_VLNEW_RBL)

CF_IR_VLNEW_RBL <- cf(SF_VLNEW_RBL, series = 4)
plot(CF_IR_VLNEW_RBL)

CF_ER_VLNEW_RBL <- cf(SF_VLNEW_RBL, series = 5)
plot(CF_ER_VLNEW_RBL)
