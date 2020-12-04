library(dplyr)
library(readxl)
library(ggplot2)
library(cowplot)
library("extrafont")
loadfonts()

#### COIRF - USD ####

COIRF_USD <- read_excel("STATA - FINAL - LEVEL (LF)/IRFS.xlsx", sheet = "COIRF - USD - 40")

COIRF_USD_IMP_IRDUSDLT <- COIRF_USD[3:44,1:25]
COIRF_USD_IMP_IRDUSDLT <- COIRF_USD_IMP_IRDUSDLT[-1,-c(1,2,6,10,14,18,22)]
Steps <- seq(from = 0, to = 40)
colnames(COIRF_USD_IMP_IRDUSDLT) <- c("IRDUSDLT", "Lower_1_USD", "Upper_1_USD", "VIX_USD", "Lower_2_USD", "Upper_2_USD", "CT_USD", "Lower_3_USD", "Upper_3_USD",
                                        "USDCHF", "Lower_4_USD", "Upper_4_USD", "SMUSD_USD", "Lower_5_USD", "Upper_5_USD", "SM_USD", "Lower_6_USD", "Upper_6_USD")
COIRF_USD_IMP_IRDUSDLT <- cbind(Steps, COIRF_USD_IMP_IRDUSDLT)
COIRF_USD_IMP_IRDUSDLT <- sapply(COIRF_USD_IMP_IRDUSDLT,as.numeric) %>%
  as.data.frame()

COIRF_USD_IMP_VIX <- COIRF_USD[50:91,1:25]
COIRF_USD_IMP_VIX <- COIRF_USD_IMP_VIX[-1,-c(1,2,6,10,14,18,22)]
colnames(COIRF_USD_IMP_VIX) <- c("IRDUSDLT", "Lower_1_USD", "Upper_1_USD", "VIX_USD", "Lower_2_USD", "Upper_2_USD", "CT_USD", "Lower_3_USD", "Upper_3_USD",
                                  "USDCHF", "Lower_4_USD", "Upper_4_USD", "SMUSD_USD", "Lower_5_USD", "Upper_5_USD", "SM_USD", "Lower_6_USD", "Upper_6_USD")
COIRF_USD_IMP_VIX <- cbind(Steps, COIRF_USD_IMP_VIX)
COIRF_USD_IMP_VIX <- sapply(COIRF_USD_IMP_VIX,as.numeric) %>%
  as.data.frame()

COIRF_USD_IMP_CT <- COIRF_USD[97:138,1:25]
COIRF_USD_IMP_CT <- COIRF_USD_IMP_CT[-1,-c(1,2,6,10,14,18,22)]
colnames(COIRF_USD_IMP_CT) <- c("IRDUSDLT", "Lower_1_USD", "Upper_1_USD", "VIX_USD", "Lower_2_USD", "Upper_2_USD", "CT_USD", "Lower_3_USD", "Upper_3_USD",
                                  "USDCHF", "Lower_4_USD", "Upper_4_USD", "SMUSD_USD", "Lower_5_USD", "Upper_5_USD", "SM_USD", "Lower_6_USD", "Upper_6_USD")
COIRF_USD_IMP_CT <- cbind(Steps, COIRF_USD_IMP_CT)
COIRF_USD_IMP_CT <- sapply(COIRF_USD_IMP_CT,as.numeric) %>%
  as.data.frame()

COIRF_USD_IMP_USDCHF <- COIRF_USD[144:185,1:25]
COIRF_USD_IMP_USDCHF <- COIRF_USD_IMP_USDCHF[-1,-c(1,2,6,10,14,18,22)]
colnames(COIRF_USD_IMP_USDCHF) <- c("IRDUSDLT", "Lower_1_USD", "Upper_1_USD", "VIX_USD", "Lower_2_USD", "Upper_2_USD", "CT_USD", "Lower_3_USD", "Upper_3_USD",
                                     "USDCHF", "Lower_4_USD", "Upper_4_USD", "SMUSD_USD", "Lower_5_USD", "Upper_5_USD", "SM_USD", "Lower_6_USD", "Upper_6_USD")
COIRF_USD_IMP_USDCHF <- cbind(Steps, COIRF_USD_IMP_USDCHF)
COIRF_USD_IMP_USDCHF <- sapply(COIRF_USD_IMP_USDCHF,as.numeric) %>%
  as.data.frame()

COIRF_USD_IMP_SMUSD <- COIRF_USD[191:232,1:25]
COIRF_USD_IMP_SMUSD <- COIRF_USD_IMP_SMUSD[-1,-c(1,2,6,10,14,18,22)]
colnames(COIRF_USD_IMP_SMUSD) <- c("IRDUSDLT", "Lower_1_USD", "Upper_1_USD", "VIX_USD", "Lower_2_USD", "Upper_2_USD", "CT_USD", "Lower_3_USD", "Upper_3_USD",
                                    "USDCHF", "Lower_4_USD", "Upper_4_USD", "SMUSD_USD", "Lower_5_USD", "Upper_5_USD", "SM_USD", "Lower_6_USD", "Upper_6_USD")
COIRF_USD_IMP_SMUSD <- cbind(Steps, COIRF_USD_IMP_SMUSD)
COIRF_USD_IMP_SMUSD <- sapply(COIRF_USD_IMP_SMUSD,as.numeric) %>%
  as.data.frame()

COIRF_USD_IMP_SM <- COIRF_USD[238:279,1:25]
COIRF_USD_IMP_SM <- COIRF_USD_IMP_SM[-1,-c(1,2,6,10,14,18,22)]
colnames(COIRF_USD_IMP_SM) <- c("IRDUSDLT", "Lower_1_USD", "Upper_1_USD", "VIX_USD", "Lower_2_USD", "Upper_2_USD", "CT_USD", "Lower_3_USD", "Upper_3_USD",
                                 "USDCHF", "Lower_4_USD", "Upper_4_USD", "SMUSD_USD", "Lower_5_USD", "Upper_5_USD", "SM_USD", "Lower_6_USD", "Upper_6_USD")
COIRF_USD_IMP_SM <- cbind(Steps, COIRF_USD_IMP_SM)
COIRF_USD_IMP_SM <- sapply(COIRF_USD_IMP_SM,as.numeric) %>%
  as.data.frame()

#### COIRF - EUR ####

COIRF_EUR <- read_excel("STATA - FINAL - LEVEL (LF)/IRFS.xlsx", sheet = "COIRF - EUR - 40")

COIRF_EUR_IMP_IRDEURLT <- COIRF_EUR[3:44,1:25]
COIRF_EUR_IMP_IRDEURLT <- COIRF_EUR_IMP_IRDEURLT[-1,-c(1,2,6,10,14,18,22)]
Steps <- seq(from = 0, to = 40)
colnames(COIRF_EUR_IMP_IRDEURLT) <- c("IRDEURLT", "Lower_1_EUR", "Upper_1_EUR", "VIX_EUR", "Lower_2_EUR", "Upper_2_EUR", "CT_EUR", "Lower_3_EUR", "Upper_3_EUR",
                                        "EURCHF", "Lower_4_EUR", "Upper_4_EUR", "SMEUR_EUR", "Lower_5_EUR", "Upper_5_EUR", "SM_EUR", "Lower_6_EUR", "Upper_6_EUR")
COIRF_EUR_IMP_IRDEURLT <- cbind(Steps, COIRF_EUR_IMP_IRDEURLT)
COIRF_EUR_IMP_IRDEURLT <- sapply(COIRF_EUR_IMP_IRDEURLT,as.numeric) %>%
  as.data.frame()

COIRF_EUR_IMP_VIX <- COIRF_EUR[50:91,1:25]
COIRF_EUR_IMP_VIX <- COIRF_EUR_IMP_VIX[-1,-c(1,2,6,10,14,18,22)]
colnames(COIRF_EUR_IMP_VIX) <- c("IRDEURLT", "Lower_1_EUR", "Upper_1_EUR", "VIX_EUR", "Lower_2_EUR", "Upper_2_EUR", "CT_EUR", "Lower_3_EUR", "Upper_3_EUR",
                                  "EURCHF", "Lower_4_EUR", "Upper_4_EUR", "SMEUR_EUR", "Lower_5_EUR", "Upper_5_EUR", "SM_EUR", "Lower_6_EUR", "Upper_6_EUR")
COIRF_EUR_IMP_VIX <- cbind(Steps, COIRF_EUR_IMP_VIX)
COIRF_EUR_IMP_VIX <- sapply(COIRF_EUR_IMP_VIX,as.numeric) %>%
  as.data.frame()

COIRF_EUR_IMP_CT <- COIRF_EUR[97:138,1:25]
COIRF_EUR_IMP_CT <- COIRF_EUR_IMP_CT[-1,-c(1,2,6,10,14,18,22)]
colnames(COIRF_EUR_IMP_CT) <- c("IRDEURLT", "Lower_1_EUR", "Upper_1_EUR", "VIX_EUR", "Lower_2_EUR", "Upper_2_EUR", "CT_EUR", "Lower_3_EUR", "Upper_3_EUR",
                                  "EURCHF", "Lower_4_EUR", "Upper_4_EUR", "SMEUR_EUR", "Lower_5_EUR", "Upper_5_EUR", "SM_EUR", "Lower_6_EUR", "Upper_6_EUR")
COIRF_EUR_IMP_CT <- cbind(Steps, COIRF_EUR_IMP_CT)
COIRF_EUR_IMP_CT <- sapply(COIRF_EUR_IMP_CT,as.numeric) %>%
  as.data.frame()

COIRF_EUR_IMP_EURCHF <- COIRF_EUR[144:185,1:25]
COIRF_EUR_IMP_EURCHF <- COIRF_EUR_IMP_EURCHF[-1,-c(1,2,6,10,14,18,22)]
colnames(COIRF_EUR_IMP_EURCHF) <- c("IRDEURLT", "Lower_1_EUR", "Upper_1_EUR", "VIX_EUR", "Lower_2_EUR", "Upper_2_EUR", "CT_EUR", "Lower_3_EUR", "Upper_3_EUR",
                                     "EURCHF", "Lower_4_EUR", "Upper_4_EUR", "SMEUR_EUR", "Lower_5_EUR", "Upper_5_EUR", "SM_EUR", "Lower_6_EUR", "Upper_6_EUR")
COIRF_EUR_IMP_EURCHF <- cbind(Steps, COIRF_EUR_IMP_EURCHF)
COIRF_EUR_IMP_EURCHF <- sapply(COIRF_EUR_IMP_EURCHF,as.numeric) %>%
  as.data.frame()

COIRF_EUR_IMP_SMEUR <- COIRF_EUR[191:232,1:25]
COIRF_EUR_IMP_SMEUR <- COIRF_EUR_IMP_SMEUR[-1,-c(1,2,6,10,14,18,22)]
colnames(COIRF_EUR_IMP_SMEUR) <- c("IRDEURLT", "Lower_1_EUR", "Upper_1_EUR", "VIX_EUR", "Lower_2_EUR", "Upper_2_EUR", "CT_EUR", "Lower_3_EUR", "Upper_3_EUR",
                                    "EURCHF", "Lower_4_EUR", "Upper_4_EUR", "SMEUR_EUR", "Lower_5_EUR", "Upper_5_EUR", "SM_EUR", "Lower_6_EUR", "Upper_6_EUR")
COIRF_EUR_IMP_SMEUR <- cbind(Steps, COIRF_EUR_IMP_SMEUR)
COIRF_EUR_IMP_SMEUR <- sapply(COIRF_EUR_IMP_SMEUR,as.numeric) %>%
  as.data.frame()

COIRF_EUR_IMP_SM <- COIRF_EUR[238:279,1:25]
COIRF_EUR_IMP_SM <- COIRF_EUR_IMP_SM[-1,-c(1,2,6,10,14,18,22)]
colnames(COIRF_EUR_IMP_SM) <- c("IRDEURLT", "Lower_1_EUR", "Upper_1_EUR", "VIX_EUR", "Lower_2_EUR", "Upper_2_EUR", "CT_EUR", "Lower_3_EUR", "Upper_3_EUR",
                                 "EURCHF", "Lower_4_EUR", "Upper_4_EUR", "SMEUR_EUR", "Lower_5_EUR", "Upper_5_EUR", "SM_EUR", "Lower_6_EUR", "Upper_6_EUR")
COIRF_EUR_IMP_SM <- cbind(Steps, COIRF_EUR_IMP_SM)
COIRF_EUR_IMP_SM <- sapply(COIRF_EUR_IMP_SM,as.numeric) %>%
  as.data.frame()

#### COIRF - JPY ####

COIRF_JPY <- read_excel("STATA - FINAL - LEVEL (LF)/IRFS.xlsx", sheet = "COIRF - JPY - 40")

COIRF_JPY_IMP_IRDJPYLT <- COIRF_JPY[3:44,1:25]
COIRF_JPY_IMP_IRDJPYLT <- COIRF_JPY_IMP_IRDJPYLT[-1,-c(1,2,6,10,14,18,22)]
Steps <- seq(from = 0, to = 40)
colnames(COIRF_JPY_IMP_IRDJPYLT) <- c("IRDJPYLT", "Lower_1_JPY", "Upper_1_JPY", "VIX_JPY", "Lower_2_JPY", "Upper_2_JPY", "CT_JPY", "Lower_3_JPY", "Upper_3_JPY",
                                        "JPYCHF", "Lower_4_JPY", "Upper_4_JPY", "SMJPY_JPY", "Lower_5_JPY", "Upper_5_JPY", "SM_JPY", "Lower_6_JPY", "Upper_6_JPY")
COIRF_JPY_IMP_IRDJPYLT <- cbind(Steps, COIRF_JPY_IMP_IRDJPYLT)
COIRF_JPY_IMP_IRDJPYLT <- sapply(COIRF_JPY_IMP_IRDJPYLT,as.numeric) %>%
  as.data.frame()

COIRF_JPY_IMP_VIX <- COIRF_JPY[50:91,1:25]
COIRF_JPY_IMP_VIX <- COIRF_JPY_IMP_VIX[-1,-c(1,2,6,10,14,18,22)]
colnames(COIRF_JPY_IMP_VIX) <- c("IRDJPYLT", "Lower_1_JPY", "Upper_1_JPY", "VIX_JPY", "Lower_2_JPY", "Upper_2_JPY", "CT_JPY", "Lower_3_JPY", "Upper_3_JPY",
                                  "JPYCHF", "Lower_4_JPY", "Upper_4_JPY", "SMJPY_JPY", "Lower_5_JPY", "Upper_5_JPY", "SM_JPY", "Lower_6_JPY", "Upper_6_JPY")
COIRF_JPY_IMP_VIX <- cbind(Steps, COIRF_JPY_IMP_VIX)
COIRF_JPY_IMP_VIX <- sapply(COIRF_JPY_IMP_VIX,as.numeric) %>%
  as.data.frame()

COIRF_JPY_IMP_CT <- COIRF_JPY[97:138,1:25]
COIRF_JPY_IMP_CT <- COIRF_JPY_IMP_CT[-1,-c(1,2,6,10,14,18,22)]
colnames(COIRF_JPY_IMP_CT) <- c("IRDJPYLT", "Lower_1_JPY", "Upper_1_JPY", "VIX_JPY", "Lower_2_JPY", "Upper_2_JPY", "CT_JPY", "Lower_3_JPY", "Upper_3_JPY",
                                  "JPYCHF", "Lower_4_JPY", "Upper_4_JPY", "SMJPY_JPY", "Lower_5_JPY", "Upper_5_JPY", "SM_JPY", "Lower_6_JPY", "Upper_6_JPY")
COIRF_JPY_IMP_CT <- cbind(Steps, COIRF_JPY_IMP_CT)
COIRF_JPY_IMP_CT <- sapply(COIRF_JPY_IMP_CT,as.numeric) %>%
  as.data.frame()

COIRF_JPY_IMP_JPYCHF <- COIRF_JPY[144:185,1:25]
COIRF_JPY_IMP_JPYCHF <- COIRF_JPY_IMP_JPYCHF[-1,-c(1,2,6,10,14,18,22)]
colnames(COIRF_JPY_IMP_JPYCHF) <- c("IRDJPYLT", "Lower_1_JPY", "Upper_1_JPY", "VIX_JPY", "Lower_2_JPY", "Upper_2_JPY", "CT_JPY", "Lower_3_JPY", "Upper_3_JPY",
                                     "JPYCHF", "Lower_4_JPY", "Upper_4_JPY", "SMJPY_JPY", "Lower_5_JPY", "Upper_5_JPY", "SM_JPY", "Lower_6_JPY", "Upper_6_JPY")
COIRF_JPY_IMP_JPYCHF <- cbind(Steps, COIRF_JPY_IMP_JPYCHF)
COIRF_JPY_IMP_JPYCHF <- sapply(COIRF_JPY_IMP_JPYCHF,as.numeric) %>%
  as.data.frame()

COIRF_JPY_IMP_SMJPY <- COIRF_JPY[191:232,1:25]
COIRF_JPY_IMP_SMJPY <- COIRF_JPY_IMP_SMJPY[-1,-c(1,2,6,10,14,18,22)]
colnames(COIRF_JPY_IMP_SMJPY) <- c("IRDJPYLT", "Lower_1_JPY", "Upper_1_JPY", "VIX_JPY", "Lower_2_JPY", "Upper_2_JPY", "CT_JPY", "Lower_3_JPY", "Upper_3_JPY",
                                    "JPYCHF", "Lower_4_JPY", "Upper_4_JPY", "SMJPY_JPY", "Lower_5_JPY", "Upper_5_JPY", "SM_JPY", "Lower_6_JPY", "Upper_6_JPY")
COIRF_JPY_IMP_SMJPY <- cbind(Steps, COIRF_JPY_IMP_SMJPY)
COIRF_JPY_IMP_SMJPY <- sapply(COIRF_JPY_IMP_SMJPY,as.numeric) %>%
  as.data.frame()

COIRF_JPY_IMP_SM <- COIRF_JPY[238:279,1:25]
COIRF_JPY_IMP_SM <- COIRF_JPY_IMP_SM[-1,-c(1,2,6,10,14,18,22)]
colnames(COIRF_JPY_IMP_SM) <- c("IRDJPYLT", "Lower_1_JPY", "Upper_1_JPY", "VIX_JPY", "Lower_2_JPY", "Upper_2_JPY", "CT_JPY", "Lower_3_JPY", "Upper_3_JPY",
                                 "JPYCHF", "Lower_4_JPY", "Upper_4_JPY", "SMJPY_JPY", "Lower_5_JPY", "Upper_5_JPY", "SM_JPY", "Lower_6_JPY", "Upper_6_JPY")
COIRF_JPY_IMP_SM <- cbind(Steps, COIRF_JPY_IMP_SM)
COIRF_JPY_IMP_SM <- sapply(COIRF_JPY_IMP_SM,as.numeric) %>%
  as.data.frame()

#### COIRF - GBP ####

COIRF_GBP <- read_excel("STATA - FINAL - LEVEL (LF)/IRFS.xlsx", sheet = "COIRF - GBP - 40")

COIRF_GBP_IMP_IRDGBPLT <- COIRF_GBP[3:44,1:25]
COIRF_GBP_IMP_IRDGBPLT <- COIRF_GBP_IMP_IRDGBPLT[-1,-c(1,2,6,10,14,18,22)]
Steps <- seq(from = 0, to = 40)
colnames(COIRF_GBP_IMP_IRDGBPLT) <- c("IRDGBPLT", "Lower_1_GBP", "Upper_1_GBP", "VIX_GBP", "Lower_2_GBP", "Upper_2_GBP", "CT_GBP", "Lower_3_GBP", "Upper_3_GBP",
                                        "GBPCHF", "Lower_4_GBP", "Upper_4_GBP", "SMGBP_GBP", "Lower_5_GBP", "Upper_5_GBP", "SM_GBP", "Lower_6_GBP", "Upper_6_GBP")
COIRF_GBP_IMP_IRDGBPLT <- cbind(Steps, COIRF_GBP_IMP_IRDGBPLT)
COIRF_GBP_IMP_IRDGBPLT <- sapply(COIRF_GBP_IMP_IRDGBPLT,as.numeric) %>%
  as.data.frame()

COIRF_GBP_IMP_VIX <- COIRF_GBP[50:91,1:25]
COIRF_GBP_IMP_VIX <- COIRF_GBP_IMP_VIX[-1,-c(1,2,6,10,14,18,22)]
colnames(COIRF_GBP_IMP_VIX) <- c("IRDGBPLT", "Lower_1_GBP", "Upper_1_GBP", "VIX_GBP", "Lower_2_GBP", "Upper_2_GBP", "CT_GBP", "Lower_3_GBP", "Upper_3_GBP",
                                  "GBPCHF", "Lower_4_GBP", "Upper_4_GBP", "SMGBP_GBP", "Lower_5_GBP", "Upper_5_GBP", "SM_GBP", "Lower_6_GBP", "Upper_6_GBP")
COIRF_GBP_IMP_VIX <- cbind(Steps, COIRF_GBP_IMP_VIX)
COIRF_GBP_IMP_VIX <- sapply(COIRF_GBP_IMP_VIX,as.numeric) %>%
  as.data.frame()

COIRF_GBP_IMP_CT <- COIRF_GBP[97:138,1:25]
COIRF_GBP_IMP_CT <- COIRF_GBP_IMP_CT[-1,-c(1,2,6,10,14,18,22)]
colnames(COIRF_GBP_IMP_CT) <- c("IRDGBPLT", "Lower_1_GBP", "Upper_1_GBP", "VIX_GBP", "Lower_2_GBP", "Upper_2_GBP", "CT_GBP", "Lower_3_GBP", "Upper_3_GBP",
                                  "GBPCHF", "Lower_4_GBP", "Upper_4_GBP", "SMGBP_GBP", "Lower_5_GBP", "Upper_5_GBP", "SM_GBP", "Lower_6_GBP", "Upper_6_GBP")
COIRF_GBP_IMP_CT <- cbind(Steps, COIRF_GBP_IMP_CT)
COIRF_GBP_IMP_CT <- sapply(COIRF_GBP_IMP_CT,as.numeric) %>%
  as.data.frame()

COIRF_GBP_IMP_GBPCHF <- COIRF_GBP[144:185,1:25]
COIRF_GBP_IMP_GBPCHF <- COIRF_GBP_IMP_GBPCHF[-1,-c(1,2,6,10,14,18,22)]
colnames(COIRF_GBP_IMP_GBPCHF) <- c("IRDGBPLT", "Lower_1_GBP", "Upper_1_GBP", "VIX_GBP", "Lower_2_GBP", "Upper_2_GBP", "CT_GBP", "Lower_3_GBP", "Upper_3_GBP",
                                     "GBPCHF", "Lower_4_GBP", "Upper_4_GBP", "SMGBP_GBP", "Lower_5_GBP", "Upper_5_GBP", "SM_GBP", "Lower_6_GBP", "Upper_6_GBP")
COIRF_GBP_IMP_GBPCHF <- cbind(Steps, COIRF_GBP_IMP_GBPCHF)
COIRF_GBP_IMP_GBPCHF <- sapply(COIRF_GBP_IMP_GBPCHF,as.numeric) %>%
  as.data.frame()

COIRF_GBP_IMP_SMGBP <- COIRF_GBP[191:232,1:25]
COIRF_GBP_IMP_SMGBP <- COIRF_GBP_IMP_SMGBP[-1,-c(1,2,6,10,14,18,22)]
colnames(COIRF_GBP_IMP_SMGBP) <- c("IRDGBPLT", "Lower_1_GBP", "Upper_1_GBP", "VIX_GBP", "Lower_2_GBP", "Upper_2_GBP", "CT_GBP", "Lower_3_GBP", "Upper_3_GBP",
                                    "GBPCHF", "Lower_4_GBP", "Upper_4_GBP", "SMGBP_GBP", "Lower_5_GBP", "Upper_5_GBP", "SM_GBP", "Lower_6_GBP", "Upper_6_GBP")
COIRF_GBP_IMP_SMGBP <- cbind(Steps, COIRF_GBP_IMP_SMGBP)
COIRF_GBP_IMP_SMGBP <- sapply(COIRF_GBP_IMP_SMGBP,as.numeric) %>%
  as.data.frame()

COIRF_GBP_IMP_SM <- COIRF_GBP[238:279,1:25]
COIRF_GBP_IMP_SM <- COIRF_GBP_IMP_SM[-1,-c(1,2,6,10,14,18,22)]
colnames(COIRF_GBP_IMP_SM) <- c("IRDGBPLT", "Lower_1_GBP", "Upper_1_GBP", "VIX_GBP", "Lower_2_GBP", "Upper_2_GBP", "CT_GBP", "Lower_3_GBP", "Upper_3_GBP",
                                 "GBPCHF", "Lower_4_GBP", "Upper_4_GBP", "SMGBP_GBP", "Lower_5_GBP", "Upper_5_GBP", "SM_GBP", "Lower_6_GBP", "Upper_6_GBP")
COIRF_GBP_IMP_SM <- cbind(Steps, COIRF_GBP_IMP_SM)
COIRF_GBP_IMP_SM <- sapply(COIRF_GBP_IMP_SM,as.numeric) %>%
  as.data.frame()

#### SIRF - USD ####

SIRF_USD <- read_excel("STATA - FINAL - LEVEL (LF)/IRFS.xlsx", sheet = "SIRF - USD - 40")

SIRF_USD_IMP_IRDUSDLT <- SIRF_USD[3:44,1:25]
SIRF_USD_IMP_IRDUSDLT <- SIRF_USD_IMP_IRDUSDLT[-1,-c(1,2,6,10,14,18,22)]
Steps <- seq(from = 0, to = 40)
colnames(SIRF_USD_IMP_IRDUSDLT) <- c("IRDUSDLT", "Lower_1_USD", "Upper_1_USD", "VIX_USD", "Lower_2_USD", "Upper_2_USD", "CT_USD", "Lower_3_USD", "Upper_3_USD",
                                       "USDCHF", "Lower_4_USD", "Upper_4_USD", "SMUSD_USD", "Lower_5_USD", "Upper_5_USD", "SM_USD", "Lower_6_USD", "Upper_6_USD")
SIRF_USD_IMP_IRDUSDLT <- cbind(Steps, SIRF_USD_IMP_IRDUSDLT)
SIRF_USD_IMP_IRDUSDLT <- sapply(SIRF_USD_IMP_IRDUSDLT,as.numeric) %>%
  as.data.frame()

SIRF_USD_IMP_VIX <- SIRF_USD[50:91,1:25]
SIRF_USD_IMP_VIX <- SIRF_USD_IMP_VIX[-1,-c(1,2,6,10,14,18,22)]
colnames(SIRF_USD_IMP_VIX) <- c("IRDUSDLT", "Lower_1_USD", "Upper_1_USD", "VIX_USD", "Lower_2_USD", "Upper_2_USD", "CT_USD", "Lower_3_USD", "Upper_3_USD",
                                 "USDCHF", "Lower_4_USD", "Upper_4_USD", "SMUSD_USD", "Lower_5_USD", "Upper_5_USD", "SM_USD", "Lower_6_USD", "Upper_6_USD")
SIRF_USD_IMP_VIX <- cbind(Steps, SIRF_USD_IMP_VIX)
SIRF_USD_IMP_VIX <- sapply(SIRF_USD_IMP_VIX,as.numeric) %>%
  as.data.frame()

SIRF_USD_IMP_CT <- SIRF_USD[97:138,1:25]
SIRF_USD_IMP_CT <- SIRF_USD_IMP_CT[-1,-c(1,2,6,10,14,18,22)]
colnames(SIRF_USD_IMP_CT) <- c("IRDUSDLT", "Lower_1_USD", "Upper_1_USD", "VIX_USD", "Lower_2_USD", "Upper_2_USD", "CT_USD", "Lower_3_USD", "Upper_3_USD",
                                 "USDCHF", "Lower_4_USD", "Upper_4_USD", "SMUSD_USD", "Lower_5_USD", "Upper_5_USD", "SM_USD", "Lower_6_USD", "Upper_6_USD")
SIRF_USD_IMP_CT <- cbind(Steps, SIRF_USD_IMP_CT)
SIRF_USD_IMP_CT <- sapply(SIRF_USD_IMP_CT,as.numeric) %>%
  as.data.frame()

SIRF_USD_IMP_USDCHF <- SIRF_USD[144:185,1:25]
SIRF_USD_IMP_USDCHF <- SIRF_USD_IMP_USDCHF[-1,-c(1,2,6,10,14,18,22)]
colnames(SIRF_USD_IMP_USDCHF) <- c("IRDUSDLT", "Lower_1_USD", "Upper_1_USD", "VIX_USD", "Lower_2_USD", "Upper_2_USD", "CT_USD", "Lower_3_USD", "Upper_3_USD",
                                    "USDCHF", "Lower_4_USD", "Upper_4_USD", "SMUSD_USD", "Lower_5_USD", "Upper_5_USD", "SM_USD", "Lower_6_USD", "Upper_6_USD")
SIRF_USD_IMP_USDCHF <- cbind(Steps, SIRF_USD_IMP_USDCHF)
SIRF_USD_IMP_USDCHF <- sapply(SIRF_USD_IMP_USDCHF,as.numeric) %>%
  as.data.frame()

SIRF_USD_IMP_SMUSD <- SIRF_USD[191:232,1:25]
SIRF_USD_IMP_SMUSD <- SIRF_USD_IMP_SMUSD[-1,-c(1,2,6,10,14,18,22)]
colnames(SIRF_USD_IMP_SMUSD) <- c("IRDUSDLT", "Lower_1_USD", "Upper_1_USD", "VIX_USD", "Lower_2_USD", "Upper_2_USD", "CT_USD", "Lower_3_USD", "Upper_3_USD",
                                   "USDCHF", "Lower_4_USD", "Upper_4_USD", "SMUSD_USD", "Lower_5_USD", "Upper_5_USD", "SM_USD", "Lower_6_USD", "Upper_6_USD")
SIRF_USD_IMP_SMUSD <- cbind(Steps, SIRF_USD_IMP_SMUSD)
SIRF_USD_IMP_SMUSD <- sapply(SIRF_USD_IMP_SMUSD,as.numeric) %>%
  as.data.frame()

SIRF_USD_IMP_SM <- SIRF_USD[238:279,1:25]
SIRF_USD_IMP_SM <- SIRF_USD_IMP_SM[-1,-c(1,2,6,10,14,18,22)]
colnames(SIRF_USD_IMP_SM) <- c("IRDUSDLT", "Lower_1_USD", "Upper_1_USD", "VIX_USD", "Lower_2_USD", "Upper_2_USD", "CT_USD", "Lower_3_USD", "Upper_3_USD",
                                "USDCHF", "Lower_4_USD", "Upper_4_USD", "SMUSD_USD", "Lower_5_USD", "Upper_5_USD", "SM_USD", "Lower_6_USD", "Upper_6_USD")
SIRF_USD_IMP_SM <- cbind(Steps, SIRF_USD_IMP_SM)
SIRF_USD_IMP_SM <- sapply(SIRF_USD_IMP_SM,as.numeric) %>%
  as.data.frame()

#### SIRF - EUR ####

SIRF_EUR <- read_excel("STATA - FINAL - LEVEL (LF)/IRFS.xlsx", sheet = "SIRF - EUR - 40")

SIRF_EUR_IMP_IRDEURLT <- SIRF_EUR[3:44,1:25]
SIRF_EUR_IMP_IRDEURLT <- SIRF_EUR_IMP_IRDEURLT[-1,-c(1,2,6,10,14,18,22)]
Steps <- seq(from = 0, to = 40)
colnames(SIRF_EUR_IMP_IRDEURLT) <- c("IRDEURLT", "Lower_1_EUR", "Upper_1_EUR", "VIX_EUR", "Lower_2_EUR", "Upper_2_EUR", "CT_EUR", "Lower_3_EUR", "Upper_3_EUR",
                                       "EURCHF", "Lower_4_EUR", "Upper_4_EUR", "SMEUR_EUR", "Lower_5_EUR", "Upper_5_EUR", "SM_EUR", "Lower_6_EUR", "Upper_6_EUR")
SIRF_EUR_IMP_IRDEURLT <- cbind(Steps, SIRF_EUR_IMP_IRDEURLT)
SIRF_EUR_IMP_IRDEURLT <- sapply(SIRF_EUR_IMP_IRDEURLT,as.numeric) %>%
  as.data.frame()

SIRF_EUR_IMP_VIX <- SIRF_EUR[50:91,1:25]
SIRF_EUR_IMP_VIX <- SIRF_EUR_IMP_VIX[-1,-c(1,2,6,10,14,18,22)]
colnames(SIRF_EUR_IMP_VIX) <- c("IRDEURLT", "Lower_1_EUR", "Upper_1_EUR", "VIX_EUR", "Lower_2_EUR", "Upper_2_EUR", "CT_EUR", "Lower_3_EUR", "Upper_3_EUR",
                                 "EURCHF", "Lower_4_EUR", "Upper_4_EUR", "SMEUR_EUR", "Lower_5_EUR", "Upper_5_EUR", "SM_EUR", "Lower_6_EUR", "Upper_6_EUR")
SIRF_EUR_IMP_VIX <- cbind(Steps, SIRF_EUR_IMP_VIX)
SIRF_EUR_IMP_VIX <- sapply(SIRF_EUR_IMP_VIX,as.numeric) %>%
  as.data.frame()

SIRF_EUR_IMP_CT <- SIRF_EUR[97:138,1:25]
SIRF_EUR_IMP_CT <- SIRF_EUR_IMP_CT[-1,-c(1,2,6,10,14,18,22)]
colnames(SIRF_EUR_IMP_CT) <- c("IRDEURLT", "Lower_1_EUR", "Upper_1_EUR", "VIX_EUR", "Lower_2_EUR", "Upper_2_EUR", "CT_EUR", "Lower_3_EUR", "Upper_3_EUR",
                                 "EURCHF", "Lower_4_EUR", "Upper_4_EUR", "SMEUR_EUR", "Lower_5_EUR", "Upper_5_EUR", "SM_EUR", "Lower_6_EUR", "Upper_6_EUR")
SIRF_EUR_IMP_CT <- cbind(Steps, SIRF_EUR_IMP_CT)
SIRF_EUR_IMP_CT <- sapply(SIRF_EUR_IMP_CT,as.numeric) %>%
  as.data.frame()

SIRF_EUR_IMP_EURCHF <- SIRF_EUR[144:185,1:25]
SIRF_EUR_IMP_EURCHF <- SIRF_EUR_IMP_EURCHF[-1,-c(1,2,6,10,14,18,22)]
colnames(SIRF_EUR_IMP_EURCHF) <- c("IRDEURLT", "Lower_1_EUR", "Upper_1_EUR", "VIX_EUR", "Lower_2_EUR", "Upper_2_EUR", "CT_EUR", "Lower_3_EUR", "Upper_3_EUR",
                                    "EURCHF", "Lower_4_EUR", "Upper_4_EUR", "SMEUR_EUR", "Lower_5_EUR", "Upper_5_EUR", "SM_EUR", "Lower_6_EUR", "Upper_6_EUR")
SIRF_EUR_IMP_EURCHF <- cbind(Steps, SIRF_EUR_IMP_EURCHF)
SIRF_EUR_IMP_EURCHF <- sapply(SIRF_EUR_IMP_EURCHF,as.numeric) %>%
  as.data.frame()

SIRF_EUR_IMP_SMEUR <- SIRF_EUR[191:232,1:25]
SIRF_EUR_IMP_SMEUR <- SIRF_EUR_IMP_SMEUR[-1,-c(1,2,6,10,14,18,22)]
colnames(SIRF_EUR_IMP_SMEUR) <- c("IRDEURLT", "Lower_1_EUR", "Upper_1_EUR", "VIX_EUR", "Lower_2_EUR", "Upper_2_EUR", "CT_EUR", "Lower_3_EUR", "Upper_3_EUR",
                                   "EURCHF", "Lower_4_EUR", "Upper_4_EUR", "SMEUR_EUR", "Lower_5_EUR", "Upper_5_EUR", "SM_EUR", "Lower_6_EUR", "Upper_6_EUR")
SIRF_EUR_IMP_SMEUR <- cbind(Steps, SIRF_EUR_IMP_SMEUR)
SIRF_EUR_IMP_SMEUR <- sapply(SIRF_EUR_IMP_SMEUR,as.numeric) %>%
  as.data.frame()

SIRF_EUR_IMP_SM <- SIRF_EUR[238:279,1:25]
SIRF_EUR_IMP_SM <- SIRF_EUR_IMP_SM[-1,-c(1,2,6,10,14,18,22)]
colnames(SIRF_EUR_IMP_SM) <- c("IRDEURLT", "Lower_1_EUR", "Upper_1_EUR", "VIX_EUR", "Lower_2_EUR", "Upper_2_EUR", "CT_EUR", "Lower_3_EUR", "Upper_3_EUR",
                                "EURCHF", "Lower_4_EUR", "Upper_4_EUR", "SMEUR_EUR", "Lower_5_EUR", "Upper_5_EUR", "SM_EUR", "Lower_6_EUR", "Upper_6_EUR")
SIRF_EUR_IMP_SM <- cbind(Steps, SIRF_EUR_IMP_SM)
SIRF_EUR_IMP_SM <- sapply(SIRF_EUR_IMP_SM,as.numeric) %>%
  as.data.frame()

#### SIRF - JPY ####

SIRF_JPY <- read_excel("STATA - FINAL - LEVEL (LF)/IRFS.xlsx", sheet = "SIRF - JPY - 40")

SIRF_JPY_IMP_IRDJPYLT <- SIRF_JPY[3:44,1:25]
SIRF_JPY_IMP_IRDJPYLT <- SIRF_JPY_IMP_IRDJPYLT[-1,-c(1,2,6,10,14,18,22)]
Steps <- seq(from = 0, to = 40)
colnames(SIRF_JPY_IMP_IRDJPYLT) <- c("IRDJPYLT", "Lower_1_JPY", "Upper_1_JPY", "VIX_JPY", "Lower_2_JPY", "Upper_2_JPY", "CT_JPY", "Lower_3_JPY", "Upper_3_JPY",
                                       "JPYCHF", "Lower_4_JPY", "Upper_4_JPY", "SMJPY_JPY", "Lower_5_JPY", "Upper_5_JPY", "SM_JPY", "Lower_6_JPY", "Upper_6_JPY")
SIRF_JPY_IMP_IRDJPYLT <- cbind(Steps, SIRF_JPY_IMP_IRDJPYLT)
SIRF_JPY_IMP_IRDJPYLT <- sapply(SIRF_JPY_IMP_IRDJPYLT,as.numeric) %>%
  as.data.frame()

SIRF_JPY_IMP_VIX <- SIRF_JPY[50:91,1:25]
SIRF_JPY_IMP_VIX <- SIRF_JPY_IMP_VIX[-1,-c(1,2,6,10,14,18,22)]
colnames(SIRF_JPY_IMP_VIX) <- c("IRDJPYLT", "Lower_1_JPY", "Upper_1_JPY", "VIX_JPY", "Lower_2_JPY", "Upper_2_JPY", "CT_JPY", "Lower_3_JPY", "Upper_3_JPY",
                                 "JPYCHF", "Lower_4_JPY", "Upper_4_JPY", "SMJPY_JPY", "Lower_5_JPY", "Upper_5_JPY", "SM_JPY", "Lower_6_JPY", "Upper_6_JPY")
SIRF_JPY_IMP_VIX <- cbind(Steps, SIRF_JPY_IMP_VIX)
SIRF_JPY_IMP_VIX <- sapply(SIRF_JPY_IMP_VIX,as.numeric) %>%
  as.data.frame()

SIRF_JPY_IMP_CT <- SIRF_JPY[97:138,1:25]
SIRF_JPY_IMP_CT <- SIRF_JPY_IMP_CT[-1,-c(1,2,6,10,14,18,22)]
colnames(SIRF_JPY_IMP_CT) <- c("IRDJPYLT", "Lower_1_JPY", "Upper_1_JPY", "VIX_JPY", "Lower_2_JPY", "Upper_2_JPY", "CT_JPY", "Lower_3_JPY", "Upper_3_JPY",
                                 "JPYCHF", "Lower_4_JPY", "Upper_4_JPY", "SMJPY_JPY", "Lower_5_JPY", "Upper_5_JPY", "SM_JPY", "Lower_6_JPY", "Upper_6_JPY")
SIRF_JPY_IMP_CT <- cbind(Steps, SIRF_JPY_IMP_CT)
SIRF_JPY_IMP_CT <- sapply(SIRF_JPY_IMP_CT,as.numeric) %>%
  as.data.frame()

SIRF_JPY_IMP_JPYCHF <- SIRF_JPY[144:185,1:25]
SIRF_JPY_IMP_JPYCHF <- SIRF_JPY_IMP_JPYCHF[-1,-c(1,2,6,10,14,18,22)]
colnames(SIRF_JPY_IMP_JPYCHF) <- c("IRDJPYLT", "Lower_1_JPY", "Upper_1_JPY", "VIX_JPY", "Lower_2_JPY", "Upper_2_JPY", "CT_JPY", "Lower_3_JPY", "Upper_3_JPY",
                                    "JPYCHF", "Lower_4_JPY", "Upper_4_JPY", "SMJPY_JPY", "Lower_5_JPY", "Upper_5_JPY", "SM_JPY", "Lower_6_JPY", "Upper_6_JPY")
SIRF_JPY_IMP_JPYCHF <- cbind(Steps, SIRF_JPY_IMP_JPYCHF)
SIRF_JPY_IMP_JPYCHF <- sapply(SIRF_JPY_IMP_JPYCHF,as.numeric) %>%
  as.data.frame()

SIRF_JPY_IMP_SMJPY <- SIRF_JPY[191:232,1:25]
SIRF_JPY_IMP_SMJPY <- SIRF_JPY_IMP_SMJPY[-1,-c(1,2,6,10,14,18,22)]
colnames(SIRF_JPY_IMP_SMJPY) <- c("IRDJPYLT", "Lower_1_JPY", "Upper_1_JPY", "VIX_JPY", "Lower_2_JPY", "Upper_2_JPY", "CT_JPY", "Lower_3_JPY", "Upper_3_JPY",
                                   "JPYCHF", "Lower_4_JPY", "Upper_4_JPY", "SMJPY_JPY", "Lower_5_JPY", "Upper_5_JPY", "SM_JPY", "Lower_6_JPY", "Upper_6_JPY")
SIRF_JPY_IMP_SMJPY <- cbind(Steps, SIRF_JPY_IMP_SMJPY)
SIRF_JPY_IMP_SMJPY <- sapply(SIRF_JPY_IMP_SMJPY,as.numeric) %>%
  as.data.frame()

SIRF_JPY_IMP_SM <- SIRF_JPY[238:279,1:25]
SIRF_JPY_IMP_SM <- SIRF_JPY_IMP_SM[-1,-c(1,2,6,10,14,18,22)]
colnames(SIRF_JPY_IMP_SM) <- c("IRDJPYLT", "Lower_1_JPY", "Upper_1_JPY", "VIX_JPY", "Lower_2_JPY", "Upper_2_JPY", "CT_JPY", "Lower_3_JPY", "Upper_3_JPY",
                                "JPYCHF", "Lower_4_JPY", "Upper_4_JPY", "SMJPY_JPY", "Lower_5_JPY", "Upper_5_JPY", "SM_JPY", "Lower_6_JPY", "Upper_6_JPY")
SIRF_JPY_IMP_SM <- cbind(Steps, SIRF_JPY_IMP_SM)
SIRF_JPY_IMP_SM <- sapply(SIRF_JPY_IMP_SM,as.numeric) %>%
  as.data.frame()

#### SIRF - GBP ####

SIRF_GBP <- read_excel("STATA - FINAL - LEVEL (LF)/IRFS.xlsx", sheet = "SIRF - GBP - 40")

SIRF_GBP_IMP_IRDGBPLT <- SIRF_GBP[3:44,1:25]
SIRF_GBP_IMP_IRDGBPLT <- SIRF_GBP_IMP_IRDGBPLT[-1,-c(1,2,6,10,14,18,22)]
Steps <- seq(from = 0, to = 40)
colnames(SIRF_GBP_IMP_IRDGBPLT) <- c("IRDGBPLT", "Lower_1_GBP", "Upper_1_GBP", "VIX_GBP", "Lower_2_GBP", "Upper_2_GBP", "CT_GBP", "Lower_3_GBP", "Upper_3_GBP",
                                       "GBPCHF", "Lower_4_GBP", "Upper_4_GBP", "SMGBP_GBP", "Lower_5_GBP", "Upper_5_GBP", "SM_GBP", "Lower_6_GBP", "Upper_6_GBP")
SIRF_GBP_IMP_IRDGBPLT <- cbind(Steps, SIRF_GBP_IMP_IRDGBPLT)
SIRF_GBP_IMP_IRDGBPLT <- sapply(SIRF_GBP_IMP_IRDGBPLT,as.numeric) %>%
  as.data.frame()

SIRF_GBP_IMP_VIX <- SIRF_GBP[50:91,1:25]
SIRF_GBP_IMP_VIX <- SIRF_GBP_IMP_VIX[-1,-c(1,2,6,10,14,18,22)]
colnames(SIRF_GBP_IMP_VIX) <- c("IRDGBPLT", "Lower_1_GBP", "Upper_1_GBP", "VIX_GBP", "Lower_2_GBP", "Upper_2_GBP", "CT_GBP", "Lower_3_GBP", "Upper_3_GBP",
                                 "GBPCHF", "Lower_4_GBP", "Upper_4_GBP", "SMGBP_GBP", "Lower_5_GBP", "Upper_5_GBP", "SM_GBP", "Lower_6_GBP", "Upper_6_GBP")
SIRF_GBP_IMP_VIX <- cbind(Steps, SIRF_GBP_IMP_VIX)
SIRF_GBP_IMP_VIX <- sapply(SIRF_GBP_IMP_VIX,as.numeric) %>%
  as.data.frame()

SIRF_GBP_IMP_CT <- SIRF_GBP[97:138,1:25]
SIRF_GBP_IMP_CT <- SIRF_GBP_IMP_CT[-1,-c(1,2,6,10,14,18,22)]
colnames(SIRF_GBP_IMP_CT) <- c("IRDGBPLT", "Lower_1_GBP", "Upper_1_GBP", "VIX_GBP", "Lower_2_GBP", "Upper_2_GBP", "CT_GBP", "Lower_3_GBP", "Upper_3_GBP",
                                 "GBPCHF", "Lower_4_GBP", "Upper_4_GBP", "SMGBP_GBP", "Lower_5_GBP", "Upper_5_GBP", "SM_GBP", "Lower_6_GBP", "Upper_6_GBP")
SIRF_GBP_IMP_CT <- cbind(Steps, SIRF_GBP_IMP_CT)
SIRF_GBP_IMP_CT <- sapply(SIRF_GBP_IMP_CT,as.numeric) %>%
  as.data.frame()

SIRF_GBP_IMP_GBPCHF <- SIRF_GBP[144:185,1:25]
SIRF_GBP_IMP_GBPCHF <- SIRF_GBP_IMP_GBPCHF[-1,-c(1,2,6,10,14,18,22)]
colnames(SIRF_GBP_IMP_GBPCHF) <- c("IRDGBPLT", "Lower_1_GBP", "Upper_1_GBP", "VIX_GBP", "Lower_2_GBP", "Upper_2_GBP", "CT_GBP", "Lower_3_GBP", "Upper_3_GBP",
                                    "GBPCHF", "Lower_4_GBP", "Upper_4_GBP", "SMGBP_GBP", "Lower_5_GBP", "Upper_5_GBP", "SM_GBP", "Lower_6_GBP", "Upper_6_GBP")
SIRF_GBP_IMP_GBPCHF <- cbind(Steps, SIRF_GBP_IMP_GBPCHF)
SIRF_GBP_IMP_GBPCHF <- sapply(SIRF_GBP_IMP_GBPCHF,as.numeric) %>%
  as.data.frame()

SIRF_GBP_IMP_SMGBP <- SIRF_GBP[191:232,1:25]
SIRF_GBP_IMP_SMGBP <- SIRF_GBP_IMP_SMGBP[-1,-c(1,2,6,10,14,18,22)]
colnames(SIRF_GBP_IMP_SMGBP) <- c("IRDGBPLT", "Lower_1_GBP", "Upper_1_GBP", "VIX_GBP", "Lower_2_GBP", "Upper_2_GBP", "CT_GBP", "Lower_3_GBP", "Upper_3_GBP",
                                   "GBPCHF", "Lower_4_GBP", "Upper_4_GBP", "SMGBP_GBP", "Lower_5_GBP", "Upper_5_GBP", "SM_GBP", "Lower_6_GBP", "Upper_6_GBP")
SIRF_GBP_IMP_SMGBP <- cbind(Steps, SIRF_GBP_IMP_SMGBP)
SIRF_GBP_IMP_SMGBP <- sapply(SIRF_GBP_IMP_SMGBP,as.numeric) %>%
  as.data.frame()

SIRF_GBP_IMP_SM <- SIRF_GBP[238:279,1:25]
SIRF_GBP_IMP_SM <- SIRF_GBP_IMP_SM[-1,-c(1,2,6,10,14,18,22)]
colnames(SIRF_GBP_IMP_SM) <- c("IRDGBPLT", "Lower_1_GBP", "Upper_1_GBP", "VIX_GBP", "Lower_2_GBP", "Upper_2_GBP", "CT_GBP", "Lower_3_GBP", "Upper_3_GBP",
                                "GBPCHF", "Lower_4_GBP", "Upper_4_GBP", "SMGBP_GBP", "Lower_5_GBP", "Upper_5_GBP", "SM_GBP", "Lower_6_GBP", "Upper_6_GBP")
SIRF_GBP_IMP_SM <- cbind(Steps, SIRF_GBP_IMP_SM)
SIRF_GBP_IMP_SM <- sapply(SIRF_GBP_IMP_SM,as.numeric) %>%
  as.data.frame()

### INDIVIDUAL PLOTS ####
### COIRF ####
## IMPULSE CT ####
# RESPONSE INTEREST RATE DIFFERENTIAL ####

g_COIRF_IMP_CT_RESP_IRD <- cbind(select(COIRF_USD_IMP_CT, Steps, Upper_1_USD, IRDUSDLT, Lower_1_USD),
                                 select(COIRF_EUR_IMP_CT, Upper_1_EUR, IRDEURLT, Lower_1_EUR),
                                 select(COIRF_JPY_IMP_CT, Upper_1_JPY, IRDJPYLT, Lower_1_JPY),
                                 select(COIRF_GBP_IMP_CT, Upper_1_GBP, IRDGBPLT, Lower_1_GBP))

gUSD_COIRF_IMP_CT_RESP_IRD <-
  ggplot(g_COIRF_IMP_CT_RESP_IRD, aes(x = Steps)) + 
  geom_line(aes(y = Upper_1_USD), linetype = "dashed") +
  geom_line(aes(y = IRDUSDLT), size = 1) +
  geom_line(aes(y = Lower_1_USD), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_1_USD, ymax = Upper_1_USD), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title.x = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  ylab(expression(atop(paste(bold("Interest rate")), paste(bold("differential ("), italic("IRD"[i]), bold(")"))))) +
  ggtitle("USD") +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.01))

gEUR_COIRF_IMP_CT_RESP_IRD <-
  ggplot(g_COIRF_IMP_CT_RESP_IRD, aes(x = Steps)) + 
  geom_line(aes(y = Upper_1_EUR), linetype = "dashed") +
  geom_line(aes(y = IRDEURLT), size = 1) +
  geom_line(aes(y = Lower_1_EUR), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_1_EUR, ymax = Upper_1_EUR), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  ggtitle("EUR") +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.01))

gJPY_COIRF_IMP_CT_RESP_IRD <-
  ggplot(g_COIRF_IMP_CT_RESP_IRD, aes(x = Steps)) + 
  geom_line(aes(y = Upper_1_JPY), linetype = "dashed") +
  geom_line(aes(y = IRDJPYLT), size = 1) +
  geom_line(aes(y = Lower_1_JPY), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_1_JPY, ymax = Upper_1_JPY), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  ggtitle("JPY") +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.01))

gGBP_COIRF_IMP_CT_RESP_IRD <-
  ggplot(g_COIRF_IMP_CT_RESP_IRD, aes(x = Steps)) + 
  geom_line(aes(y = Upper_1_GBP), linetype = "dashed") +
  geom_line(aes(y = IRDGBPLT), size = 1) +
  geom_line(aes(y = Lower_1_GBP), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_1_GBP, ymax = Upper_1_GBP), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  ggtitle("GBP") +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.01))

gALL_COIRF_IMP_CT_RESP_IRD <- plot_grid(gUSD_COIRF_IMP_CT_RESP_IRD, gEUR_COIRF_IMP_CT_RESP_IRD, 
                                        gJPY_COIRF_IMP_CT_RESP_IRD, gGBP_COIRF_IMP_CT_RESP_IRD,
                                        ncol = 4, align = "hv")

# RESPONSE VIX ####

g_COIRF_IMP_CT_RESP_VIX <- cbind(select(COIRF_USD_IMP_CT, Steps, Upper_2_USD, VIX_USD, Lower_2_USD), 
                                 select(COIRF_EUR_IMP_CT, Upper_2_EUR, VIX_EUR, Lower_2_EUR),
                                 select(COIRF_JPY_IMP_CT, Upper_2_JPY, VIX_JPY, Lower_2_JPY),
                                 select(COIRF_GBP_IMP_CT, Upper_2_GBP, VIX_GBP, Lower_2_GBP))

gUSD_COIRF_IMP_CT_RESP_VIX <-
  ggplot(g_COIRF_IMP_CT_RESP_VIX, aes(x = Steps)) + 
  geom_line(aes(y = Upper_2_USD), linetype = "dashed") +
  geom_line(aes(y = VIX_USD), size = 1) +
  geom_line(aes(y = Lower_2_USD), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_2_USD, ymax = Upper_2_USD), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title.x = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  ylab(expression(atop(paste(bold("Market sentiment")), paste(bold("("), italic("VIX"), bold(")"))))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.1))

gEUR_COIRF_IMP_CT_RESP_VIX <-
  ggplot(g_COIRF_IMP_CT_RESP_VIX, aes(x = Steps)) + 
  geom_line(aes(y = Upper_2_EUR), linetype = "dashed") +
  geom_line(aes(y = VIX_EUR), size = 1) +
  geom_line(aes(y = Lower_2_EUR), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_2_EUR, ymax = Upper_2_EUR), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.1))

gJPY_COIRF_IMP_CT_RESP_VIX <-
  ggplot(g_COIRF_IMP_CT_RESP_VIX, aes(x = Steps)) + 
  geom_line(aes(y = Upper_2_JPY), linetype = "dashed") +
  geom_line(aes(y = VIX_JPY), size = 1) +
  geom_line(aes(y = Lower_2_JPY), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_2_JPY, ymax = Upper_2_JPY), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.1))

gGBP_COIRF_IMP_CT_RESP_VIX <-
  ggplot(g_COIRF_IMP_CT_RESP_VIX, aes(x = Steps)) + 
  geom_line(aes(y = Upper_2_GBP), linetype = "dashed") +
  geom_line(aes(y = VIX_GBP), size = 1) +
  geom_line(aes(y = Lower_2_GBP), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_2_GBP, ymax = Upper_2_GBP), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.1))

gALL_COIRF_IMP_CT_RESP_VIX <- plot_grid(gUSD_COIRF_IMP_CT_RESP_VIX, gEUR_COIRF_IMP_CT_RESP_VIX, 
                                        gJPY_COIRF_IMP_CT_RESP_VIX, gGBP_COIRF_IMP_CT_RESP_VIX,
                                        ncol = 4, align = "hv")

# RESPONSE ER ####

g_COIRF_IMP_CT_RESP_ER <- cbind(select(COIRF_USD_IMP_CT, Steps, Upper_4_USD, USDCHF, Lower_4_USD),
                                 select(COIRF_EUR_IMP_CT, Upper_4_EUR, EURCHF, Lower_4_EUR),
                                 select(COIRF_JPY_IMP_CT, Upper_4_JPY, JPYCHF, Lower_4_JPY),
                                 select(COIRF_GBP_IMP_CT, Upper_4_GBP, GBPCHF, Lower_4_GBP))

gUSD_COIRF_IMP_CT_RESP_ER <-
  ggplot(g_COIRF_IMP_CT_RESP_ER, aes(x = Steps)) + 
  geom_line(aes(y = Upper_4_USD), linetype = "dashed") +
  geom_line(aes(y = USDCHF), size = 1) +
  geom_line(aes(y = Lower_4_USD), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_4_USD, ymax = Upper_4_USD), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title.x = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  ylab(expression(atop(paste(bold("Exchange rate")), paste(bold("("), italic("ER"[i]), bold(")"))))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

gEUR_COIRF_IMP_CT_RESP_ER <-
  ggplot(g_COIRF_IMP_CT_RESP_ER, aes(x = Steps)) + 
  geom_line(aes(y = Upper_4_EUR), linetype = "dashed") +
  geom_line(aes(y = EURCHF), size = 1) +
  geom_line(aes(y = Lower_4_EUR), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_4_EUR, ymax = Upper_4_EUR), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

gJPY_COIRF_IMP_CT_RESP_ER <-
  ggplot(g_COIRF_IMP_CT_RESP_ER, aes(x = Steps)) + 
  geom_line(aes(y = Upper_4_JPY), linetype = "dashed") +
  geom_line(aes(y = JPYCHF), size = 1) +
  geom_line(aes(y = Lower_4_JPY), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_4_JPY, ymax = Upper_4_JPY), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

gGBP_COIRF_IMP_CT_RESP_ER <-
  ggplot(g_COIRF_IMP_CT_RESP_ER, aes(x = Steps)) + 
  geom_line(aes(y = Upper_4_GBP), linetype = "dashed") +
  geom_line(aes(y = GBPCHF), size = 1) +
  geom_line(aes(y = Lower_4_GBP), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_4_GBP, ymax = Upper_4_GBP), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

gALL_COIRF_IMP_CT_RESP_ER <- plot_grid(gUSD_COIRF_IMP_CT_RESP_ER, gEUR_COIRF_IMP_CT_RESP_ER, 
                                        gJPY_COIRF_IMP_CT_RESP_ER, gGBP_COIRF_IMP_CT_RESP_ER,
                                        ncol = 4, align = "hv")

# RESPONSE FSM ####

g_COIRF_IMP_CT_RESP_FSM <- cbind(select(COIRF_USD_IMP_CT, Steps, Upper_5_USD, SMUSD_USD, Lower_5_USD),
                                  select(COIRF_EUR_IMP_CT, Upper_5_EUR, SMEUR_EUR, Lower_5_EUR),
                                  select(COIRF_JPY_IMP_CT, Upper_5_JPY, SMJPY_JPY, Lower_5_JPY),
                                  select(COIRF_GBP_IMP_CT, Upper_5_GBP, SMGBP_GBP, Lower_5_GBP))

gUSD_COIRF_IMP_CT_RESP_FSM <-
  ggplot(g_COIRF_IMP_CT_RESP_FSM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_5_USD), linetype = "dashed") +
  geom_line(aes(y = SMUSD_USD), size = 1) +
  geom_line(aes(y = Lower_5_USD), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_5_USD, ymax = Upper_5_USD), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title.x = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  ylab(expression(atop(paste(bold("Foreign stock market")), paste(bold("index ("), italic("FSM"[i]), bold(")"))))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 5L))

gEUR_COIRF_IMP_CT_RESP_FSM <-
  ggplot(g_COIRF_IMP_CT_RESP_FSM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_5_EUR), linetype = "dashed") +
  geom_line(aes(y = SMEUR_EUR), size = 1) +
  geom_line(aes(y = Lower_5_EUR), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_5_EUR, ymax = Upper_5_EUR), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  scale_y_continuous(labels = scales::number_format(accuracy = 5L))

gJPY_COIRF_IMP_CT_RESP_FSM <-
  ggplot(g_COIRF_IMP_CT_RESP_FSM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_5_JPY), linetype = "dashed") +
  geom_line(aes(y = SMJPY_JPY), size = 1) +
  geom_line(aes(y = Lower_5_JPY), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_5_JPY, ymax = Upper_5_JPY), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  scale_y_continuous(labels = scales::number_format(accuracy = 5L))

gGBP_COIRF_IMP_CT_RESP_FSM <-
  ggplot(g_COIRF_IMP_CT_RESP_FSM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_5_GBP), linetype = "dashed") +
  geom_line(aes(y = SMGBP_GBP), size = 1) +
  geom_line(aes(y = Lower_5_GBP), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_5_GBP, ymax = Upper_5_GBP), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  scale_y_continuous(labels = scales::number_format(accuracy = 5L))

gALL_COIRF_IMP_CT_RESP_FSM <- plot_grid(gUSD_COIRF_IMP_CT_RESP_FSM, gEUR_COIRF_IMP_CT_RESP_FSM, 
                                       gJPY_COIRF_IMP_CT_RESP_FSM, gGBP_COIRF_IMP_CT_RESP_FSM,
                                       ncol = 4, align = "hv")

# RESPONSE SM ####

g_COIRF_IMP_CT_RESP_SM <- cbind(select(COIRF_USD_IMP_CT, Steps, Upper_6_USD, SM_USD, Lower_6_USD), 
                                select(COIRF_EUR_IMP_CT, Upper_6_EUR, SM_EUR, Lower_6_EUR),
                                select(COIRF_JPY_IMP_CT, Upper_6_JPY, SM_JPY, Lower_6_JPY),
                                select(COIRF_GBP_IMP_CT, Upper_6_GBP, SM_GBP, Lower_6_GBP))

gUSD_COIRF_IMP_CT_RESP_SM <-
  ggplot(g_COIRF_IMP_CT_RESP_SM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_6_USD), linetype = "dashed") +
  geom_line(aes(y = SM_USD), size = 1) +
  geom_line(aes(y = Lower_6_USD), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_6_USD, ymax = Upper_6_USD), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title.x = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  ylab(expression(atop(paste(bold("Swiss stock market")), paste(bold("index ("), italic("SM"[i]), bold(")"))))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 5L))

gEUR_COIRF_IMP_CT_RESP_SM <-
  ggplot(g_COIRF_IMP_CT_RESP_SM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_6_EUR), linetype = "dashed") +
  geom_line(aes(y = SM_EUR), size = 1) +
  geom_line(aes(y = Lower_6_EUR), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_6_EUR, ymax = Upper_6_EUR), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  scale_y_continuous(labels = scales::number_format(accuracy = 5L))

gJPY_COIRF_IMP_CT_RESP_SM <-
  ggplot(g_COIRF_IMP_CT_RESP_SM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_6_JPY), linetype = "dashed") +
  geom_line(aes(y = SM_JPY), size = 1) +
  geom_line(aes(y = Lower_6_JPY), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_6_JPY, ymax = Upper_6_JPY), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  scale_y_continuous(labels = scales::number_format(accuracy = 5L))

gGBP_COIRF_IMP_CT_RESP_SM <-
  ggplot(g_COIRF_IMP_CT_RESP_SM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_6_GBP), linetype = "dashed") +
  geom_line(aes(y = SM_GBP), size = 1) +
  geom_line(aes(y = Lower_6_GBP), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_6_GBP, ymax = Upper_6_GBP), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  scale_y_continuous(labels = scales::number_format(accuracy = 5L))

gALL_COIRF_IMP_CT_RESP_SM <- plot_grid(gUSD_COIRF_IMP_CT_RESP_SM, gEUR_COIRF_IMP_CT_RESP_SM, 
                                        gJPY_COIRF_IMP_CT_RESP_SM, gGBP_COIRF_IMP_CT_RESP_SM,
                                        ncol = 4, align = "hv")

# MERGE PLOTS ####

gALL_COIRF40 <- plot_grid(gALL_COIRF_IMP_CT_RESP_IRD, gALL_COIRF_IMP_CT_RESP_VIX, gALL_COIRF_IMP_CT_RESP_ER, 
                          gALL_COIRF_IMP_CT_RESP_FSM, gALL_COIRF_IMP_CT_RESP_SM, 
                          ncol = 1, align = "hv")

ggsave(filename = "gALL_COIRF40.png", gALL_COIRF40,
       width = 15, height = 10, dpi = 300, units = "in", device='png')

## RESPONSE CT ####
# IMPULSE INTEREST RATE DIFFERENTIAL ####

g_COIRF_RESP_CT_IMP_IRD <- cbind(select(COIRF_USD_IMP_IRDUSDLT, Steps, Upper_3_USD, CT_USD, Lower_3_USD),
                                 select(COIRF_EUR_IMP_IRDEURLT, Upper_3_EUR, CT_EUR, Lower_3_EUR),
                                 select(COIRF_JPY_IMP_IRDJPYLT, Upper_3_JPY, CT_JPY, Lower_3_JPY),
                                 select(COIRF_GBP_IMP_IRDGBPLT, Upper_3_GBP, CT_GBP, Lower_3_GBP))

gUSD_COIRF_RESP_CT_IMP_IRD <-
  ggplot(g_COIRF_RESP_CT_IMP_IRD, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_USD), linetype = "dashed") +
  geom_line(aes(y = CT_USD), size = 1) +
  geom_line(aes(y = Lower_3_USD), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_USD, ymax = Upper_3_USD), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title.x = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  ylab(expression(atop(paste(bold("Interest rate")), paste(bold("differential ("), italic("IRD"[i]), bold(")"))))) +
  ggtitle("USD") +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.1))

gEUR_COIRF_RESP_CT_IMP_IRD <-
  ggplot(g_COIRF_RESP_CT_IMP_IRD, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_EUR), linetype = "dashed") +
  geom_line(aes(y = CT_EUR), size = 1) +
  geom_line(aes(y = Lower_3_EUR), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_EUR, ymax = Upper_3_EUR), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  ggtitle("EUR") +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.1))

gJPY_COIRF_RESP_CT_IMP_IRD <-
  ggplot(g_COIRF_RESP_CT_IMP_IRD, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_JPY), linetype = "dashed") +
  geom_line(aes(y = CT_JPY), size = 1) +
  geom_line(aes(y = Lower_3_JPY), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_JPY, ymax = Upper_3_JPY), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  ggtitle("JPY") +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.1))

gGBP_COIRF_RESP_CT_IMP_IRD <-
  ggplot(g_COIRF_RESP_CT_IMP_IRD, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_GBP), linetype = "dashed") +
  geom_line(aes(y = CT_GBP), size = 1) +
  geom_line(aes(y = Lower_3_GBP), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_GBP, ymax = Upper_3_GBP), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  ggtitle("GBP") +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.1))

gALL_COIRF_RESP_CT_IMP_IRD <- plot_grid(gUSD_COIRF_RESP_CT_IMP_IRD, gEUR_COIRF_RESP_CT_IMP_IRD, 
                                        gJPY_COIRF_RESP_CT_IMP_IRD, gGBP_COIRF_RESP_CT_IMP_IRD,
                                        ncol = 4, align = "hv")

# IMPULSE VIX ####

g_COIRF_RESP_CT_IMP_VIX <- cbind(select(COIRF_USD_IMP_VIX, Steps, Upper_3_USD, CT_USD, Lower_3_USD), 
                                 select(COIRF_EUR_IMP_VIX, Upper_3_EUR, CT_EUR, Lower_3_EUR),
                                 select(COIRF_JPY_IMP_VIX, Upper_3_JPY, CT_JPY, Lower_3_JPY),
                                 select(COIRF_GBP_IMP_VIX, Upper_3_GBP, CT_GBP, Lower_3_GBP))

gUSD_COIRF_RESP_CT_IMP_VIX <-
  ggplot(g_COIRF_RESP_CT_IMP_VIX, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_USD), linetype = "dashed") +
  geom_line(aes(y = CT_USD), size = 1) +
  geom_line(aes(y = Lower_3_USD), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_USD, ymax = Upper_3_USD), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title.x = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  ylab(expression(atop(paste(bold("Market sentiment")), paste(bold("("), italic("VIX"), bold(")"))))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.1))

gEUR_COIRF_RESP_CT_IMP_VIX <-
  ggplot(g_COIRF_RESP_CT_IMP_VIX, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_EUR), linetype = "dashed") +
  geom_line(aes(y = CT_EUR), size = 1) +
  geom_line(aes(y = Lower_3_EUR), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_EUR, ymax = Upper_3_EUR), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.1))

gJPY_COIRF_RESP_CT_IMP_VIX <-
  ggplot(g_COIRF_RESP_CT_IMP_VIX, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_JPY), linetype = "dashed") +
  geom_line(aes(y = CT_JPY), size = 1) +
  geom_line(aes(y = Lower_3_JPY), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_JPY, ymax = Upper_3_JPY), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.1))

gGBP_COIRF_RESP_CT_IMP_VIX <-
  ggplot(g_COIRF_RESP_CT_IMP_VIX, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_GBP), linetype = "dashed") +
  geom_line(aes(y = CT_GBP), size = 1) +
  geom_line(aes(y = Lower_3_GBP), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_GBP, ymax = Upper_3_GBP), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.1))

gALL_COIRF_RESP_CT_IMP_VIX <- plot_grid(gUSD_COIRF_RESP_CT_IMP_VIX, gEUR_COIRF_RESP_CT_IMP_VIX, 
                                        gJPY_COIRF_RESP_CT_IMP_VIX, gGBP_COIRF_RESP_CT_IMP_VIX,
                                        ncol = 4, align = "hv")

# IMPULSE ER ####

g_COIRF_RESP_CT_IMP_ER <- cbind(select(COIRF_USD_IMP_USDCHF, Steps, Upper_3_USD, CT_USD, Lower_3_USD),
                                 select(COIRF_EUR_IMP_EURCHF, Upper_3_EUR, CT_EUR, Lower_3_EUR),
                                 select(COIRF_JPY_IMP_JPYCHF, Upper_3_JPY, CT_JPY, Lower_3_JPY),
                                 select(COIRF_GBP_IMP_GBPCHF, Upper_3_GBP, CT_GBP, Lower_3_GBP))

gUSD_COIRF_RESP_CT_IMP_ER <-
  ggplot(g_COIRF_RESP_CT_IMP_ER, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_USD), linetype = "dashed") +
  geom_line(aes(y = CT_USD), size = 1) +
  geom_line(aes(y = Lower_3_USD), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_USD, ymax = Upper_3_USD), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title.x = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  ylab(expression(atop(paste(bold("Exchange rate")), paste(bold("("), italic("ER"[i]), bold(")"))))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.1))

gEUR_COIRF_RESP_CT_IMP_ER <-
  ggplot(g_COIRF_RESP_CT_IMP_ER, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_EUR), linetype = "dashed") +
  geom_line(aes(y = CT_EUR), size = 1) +
  geom_line(aes(y = Lower_3_EUR), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_EUR, ymax = Upper_3_EUR), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.1))

gJPY_COIRF_RESP_CT_IMP_ER <-
  ggplot(g_COIRF_RESP_CT_IMP_ER, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_JPY), linetype = "dashed") +
  geom_line(aes(y = CT_JPY), size = 1) +
  geom_line(aes(y = Lower_3_JPY), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_JPY, ymax = Upper_3_JPY), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.1))

gGBP_COIRF_RESP_CT_IMP_ER <-
  ggplot(g_COIRF_RESP_CT_IMP_ER, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_GBP), linetype = "dashed") +
  geom_line(aes(y = CT_GBP), size = 1) +
  geom_line(aes(y = Lower_3_GBP), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_GBP, ymax = Upper_3_GBP), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.1))

gALL_COIRF_RESP_CT_IMP_ER <- plot_grid(gUSD_COIRF_RESP_CT_IMP_ER, gEUR_COIRF_RESP_CT_IMP_ER, 
                                       gJPY_COIRF_RESP_CT_IMP_ER, gGBP_COIRF_RESP_CT_IMP_ER,
                                       ncol = 4, align = "hv")

# IMPULSE FSM ####

g_COIRF_RESP_CT_IMP_FSM <- cbind(select(COIRF_USD_IMP_SMUSD, Steps, Upper_3_USD, CT_USD, Lower_3_USD),
                                  select(COIRF_EUR_IMP_SMEUR, Upper_3_EUR, CT_EUR, Lower_3_EUR),
                                  select(COIRF_JPY_IMP_SMJPY, Upper_3_JPY, CT_JPY, Lower_3_JPY),
                                  select(COIRF_GBP_IMP_SMGBP, Upper_3_GBP, CT_GBP, Lower_3_GBP))

gUSD_COIRF_RESP_CT_IMP_FSM <-
  ggplot(g_COIRF_RESP_CT_IMP_FSM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_USD), linetype = "dashed") +
  geom_line(aes(y = CT_USD), size = 1) +
  geom_line(aes(y = Lower_3_USD), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_USD, ymax = Upper_3_USD), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title.x = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  ylab(expression(atop(paste(bold("Foreign stock market")), paste(bold("index ("), italic("FSM"[i]), bold(")"))))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.1))

gEUR_COIRF_RESP_CT_IMP_FSM <-
  ggplot(g_COIRF_RESP_CT_IMP_FSM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_EUR), linetype = "dashed") +
  geom_line(aes(y = CT_EUR), size = 1) +
  geom_line(aes(y = Lower_3_EUR), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_EUR, ymax = Upper_3_EUR), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.1))

gJPY_COIRF_RESP_CT_IMP_FSM <-
  ggplot(g_COIRF_RESP_CT_IMP_FSM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_JPY), linetype = "dashed") +
  geom_line(aes(y = CT_JPY), size = 1) +
  geom_line(aes(y = Lower_3_JPY), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_JPY, ymax = Upper_3_JPY), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.1))

gGBP_COIRF_RESP_CT_IMP_FSM <-
  ggplot(g_COIRF_RESP_CT_IMP_FSM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_GBP), linetype = "dashed") +
  geom_line(aes(y = CT_GBP), size = 1) +
  geom_line(aes(y = Lower_3_GBP), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_GBP, ymax = Upper_3_GBP), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.1))

gALL_COIRF_RESP_CT_IMP_FSM <- plot_grid(gUSD_COIRF_RESP_CT_IMP_FSM, gEUR_COIRF_RESP_CT_IMP_FSM, 
                                        gJPY_COIRF_RESP_CT_IMP_FSM, gGBP_COIRF_RESP_CT_IMP_FSM,
                                        ncol = 4, align = "hv")

# IMPULSE SM ####

g_COIRF_RESP_CT_IMP_SM <- cbind(select(COIRF_USD_IMP_SM, Steps, Upper_3_USD, CT_USD, Lower_3_USD), 
                                select(COIRF_EUR_IMP_SM, Upper_3_EUR, CT_EUR, Lower_3_EUR),
                                select(COIRF_JPY_IMP_SM, Upper_3_JPY, CT_JPY, Lower_3_JPY),
                                select(COIRF_GBP_IMP_SM, Upper_3_GBP, CT_GBP, Lower_3_GBP))

gUSD_COIRF_RESP_CT_IMP_SM <-
  ggplot(g_COIRF_RESP_CT_IMP_SM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_USD), linetype = "dashed") +
  geom_line(aes(y = CT_USD), size = 1) +
  geom_line(aes(y = Lower_3_USD), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_USD, ymax = Upper_3_USD), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title.x = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  ylab(expression(atop(paste(bold("Swiss stock market")), paste(bold("index ("), italic("SM"[i]), bold(")"))))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.1))

gEUR_COIRF_RESP_CT_IMP_SM <-
  ggplot(g_COIRF_RESP_CT_IMP_SM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_EUR), linetype = "dashed") +
  geom_line(aes(y = CT_EUR), size = 1) +
  geom_line(aes(y = Lower_3_EUR), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_EUR, ymax = Upper_3_EUR), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.1))

gJPY_COIRF_RESP_CT_IMP_SM <-
  ggplot(g_COIRF_RESP_CT_IMP_SM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_JPY), linetype = "dashed") +
  geom_line(aes(y = CT_JPY), size = 1) +
  geom_line(aes(y = Lower_3_JPY), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_JPY, ymax = Upper_3_JPY), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.1))

gGBP_COIRF_RESP_CT_IMP_SM <-
  ggplot(g_COIRF_RESP_CT_IMP_SM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_GBP), linetype = "dashed") +
  geom_line(aes(y = CT_GBP), size = 1) +
  geom_line(aes(y = Lower_3_GBP), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_GBP, ymax = Upper_3_GBP), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.1))

gALL_COIRF_RESP_CT_IMP_SM <- plot_grid(gUSD_COIRF_RESP_CT_IMP_SM, gEUR_COIRF_RESP_CT_IMP_SM, 
                                       gJPY_COIRF_RESP_CT_IMP_SM, gGBP_COIRF_RESP_CT_IMP_SM,
                                       ncol = 4, align = "hv")

# MERGE PLOTS ####

gALL_COIRF40_RESP40 <- plot_grid(gALL_COIRF_RESP_CT_IMP_IRD, gALL_COIRF_RESP_CT_IMP_VIX, gALL_COIRF_RESP_CT_IMP_ER, 
                                 gALL_COIRF_RESP_CT_IMP_FSM, gALL_COIRF_RESP_CT_IMP_SM,
                                 ncol = 1, align = "hv")

ggsave(filename = "gALL_COIRF40_RESP40.png", gALL_COIRF40_RESP40,
       width = 15, height = 10, dpi = 300, units = "in", device='png')

### SIRF ####
## IMPULSE CT ####
# RESPONSE INTEREST RATE DIFFERENTIAL ####

g_SIRF_IMP_CT_RESP_IRD <- cbind(select(SIRF_USD_IMP_CT, Steps, Upper_1_USD, IRDUSDLT, Lower_1_USD),
                                 select(SIRF_EUR_IMP_CT, Upper_1_EUR, IRDEURLT, Lower_1_EUR),
                                 select(SIRF_JPY_IMP_CT, Upper_1_JPY, IRDJPYLT, Lower_1_JPY),
                                 select(SIRF_GBP_IMP_CT, Upper_1_GBP, IRDGBPLT, Lower_1_GBP))

gUSD_SIRF_IMP_CT_RESP_IRD <-
  ggplot(g_SIRF_IMP_CT_RESP_IRD, aes(x = Steps)) + 
  geom_line(aes(y = Upper_1_USD), linetype = "dashed") +
  geom_line(aes(y = IRDUSDLT), size = 1) +
  geom_line(aes(y = Lower_1_USD), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_1_USD, ymax = Upper_1_USD), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title.x = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  ylab(expression(atop(paste(bold("Interest rate")), paste(bold("differential ("), italic("IRD"[i]), bold(")"))))) +
  ggtitle("USD") +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.01))

gEUR_SIRF_IMP_CT_RESP_IRD <-
  ggplot(g_SIRF_IMP_CT_RESP_IRD, aes(x = Steps)) + 
  geom_line(aes(y = Upper_1_EUR), linetype = "dashed") +
  geom_line(aes(y = IRDEURLT), size = 1) +
  geom_line(aes(y = Lower_1_EUR), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_1_EUR, ymax = Upper_1_EUR), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  ggtitle("EUR") +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.01))

gJPY_SIRF_IMP_CT_RESP_IRD <-
  ggplot(g_SIRF_IMP_CT_RESP_IRD, aes(x = Steps)) + 
  geom_line(aes(y = Upper_1_JPY), linetype = "dashed") +
  geom_line(aes(y = IRDJPYLT), size = 1) +
  geom_line(aes(y = Lower_1_JPY), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_1_JPY, ymax = Upper_1_JPY), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  ggtitle("JPY") +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.01))

gGBP_SIRF_IMP_CT_RESP_IRD <-
  ggplot(g_SIRF_IMP_CT_RESP_IRD, aes(x = Steps)) + 
  geom_line(aes(y = Upper_1_GBP), linetype = "dashed") +
  geom_line(aes(y = IRDGBPLT), size = 1) +
  geom_line(aes(y = Lower_1_GBP), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_1_GBP, ymax = Upper_1_GBP), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  ggtitle("GBP") +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.01))

gALL_SIRF_IMP_CT_RESP_IRD <- plot_grid(gUSD_SIRF_IMP_CT_RESP_IRD, gEUR_SIRF_IMP_CT_RESP_IRD, 
                                        gJPY_SIRF_IMP_CT_RESP_IRD, gGBP_SIRF_IMP_CT_RESP_IRD,
                                        ncol = 4, align = "hv")

# RESPONSE VIX ####

g_SIRF_IMP_CT_RESP_VIX <- cbind(select(SIRF_USD_IMP_CT, Steps, Upper_2_USD, VIX_USD, Lower_2_USD), 
                                 select(SIRF_EUR_IMP_CT, Upper_2_EUR, VIX_EUR, Lower_2_EUR),
                                 select(SIRF_JPY_IMP_CT, Upper_2_JPY, VIX_JPY, Lower_2_JPY),
                                 select(SIRF_GBP_IMP_CT, Upper_2_GBP, VIX_GBP, Lower_2_GBP))

gUSD_SIRF_IMP_CT_RESP_VIX <-
  ggplot(g_SIRF_IMP_CT_RESP_VIX, aes(x = Steps)) + 
  geom_line(aes(y = Upper_2_USD), linetype = "dashed") +
  geom_line(aes(y = VIX_USD), size = 1) +
  geom_line(aes(y = Lower_2_USD), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_2_USD, ymax = Upper_2_USD), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title.x = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  ylab(expression(atop(paste(bold("Market sentiment")), paste(bold("("), italic("VIX"), bold(")"))))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.1))

gEUR_SIRF_IMP_CT_RESP_VIX <-
  ggplot(g_SIRF_IMP_CT_RESP_VIX, aes(x = Steps)) + 
  geom_line(aes(y = Upper_2_EUR), linetype = "dashed") +
  geom_line(aes(y = VIX_EUR), size = 1) +
  geom_line(aes(y = Lower_2_EUR), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_2_EUR, ymax = Upper_2_EUR), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.1))

gJPY_SIRF_IMP_CT_RESP_VIX <-
  ggplot(g_SIRF_IMP_CT_RESP_VIX, aes(x = Steps)) + 
  geom_line(aes(y = Upper_2_JPY), linetype = "dashed") +
  geom_line(aes(y = VIX_JPY), size = 1) +
  geom_line(aes(y = Lower_2_JPY), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_2_JPY, ymax = Upper_2_JPY), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.1))

gGBP_SIRF_IMP_CT_RESP_VIX <-
  ggplot(g_SIRF_IMP_CT_RESP_VIX, aes(x = Steps)) + 
  geom_line(aes(y = Upper_2_GBP), linetype = "dashed") +
  geom_line(aes(y = VIX_GBP), size = 1) +
  geom_line(aes(y = Lower_2_GBP), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_2_GBP, ymax = Upper_2_GBP), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.1))

gALL_SIRF_IMP_CT_RESP_VIX <- plot_grid(gUSD_SIRF_IMP_CT_RESP_VIX, gEUR_SIRF_IMP_CT_RESP_VIX, 
                                        gJPY_SIRF_IMP_CT_RESP_VIX, gGBP_SIRF_IMP_CT_RESP_VIX,
                                        ncol = 4, align = "hv")

# RESPONSE ER ####

g_SIRF_IMP_CT_RESP_ER <- cbind(select(SIRF_USD_IMP_CT, Steps, Upper_4_USD, USDCHF, Lower_4_USD),
                                select(SIRF_EUR_IMP_CT, Upper_4_EUR, EURCHF, Lower_4_EUR),
                                select(SIRF_JPY_IMP_CT, Upper_4_JPY, JPYCHF, Lower_4_JPY),
                                select(SIRF_GBP_IMP_CT, Upper_4_GBP, GBPCHF, Lower_4_GBP))

gUSD_SIRF_IMP_CT_RESP_ER <-
  ggplot(g_SIRF_IMP_CT_RESP_ER, aes(x = Steps)) + 
  geom_line(aes(y = Upper_4_USD), linetype = "dashed") +
  geom_line(aes(y = USDCHF), size = 1) +
  geom_line(aes(y = Lower_4_USD), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_4_USD, ymax = Upper_4_USD), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title.x = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  ylab(expression(atop(paste(bold("Exchange rate")), paste(bold("("), italic("ER"[i]), bold(")"))))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

gEUR_SIRF_IMP_CT_RESP_ER <-
  ggplot(g_SIRF_IMP_CT_RESP_ER, aes(x = Steps)) + 
  geom_line(aes(y = Upper_4_EUR), linetype = "dashed") +
  geom_line(aes(y = EURCHF), size = 1) +
  geom_line(aes(y = Lower_4_EUR), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_4_EUR, ymax = Upper_4_EUR), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

gJPY_SIRF_IMP_CT_RESP_ER <-
  ggplot(g_SIRF_IMP_CT_RESP_ER, aes(x = Steps)) + 
  geom_line(aes(y = Upper_4_JPY), linetype = "dashed") +
  geom_line(aes(y = JPYCHF), size = 1) +
  geom_line(aes(y = Lower_4_JPY), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_4_JPY, ymax = Upper_4_JPY), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

gGBP_SIRF_IMP_CT_RESP_ER <-
  ggplot(g_SIRF_IMP_CT_RESP_ER, aes(x = Steps)) + 
  geom_line(aes(y = Upper_4_GBP), linetype = "dashed") +
  geom_line(aes(y = GBPCHF), size = 1) +
  geom_line(aes(y = Lower_4_GBP), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_4_GBP, ymax = Upper_4_GBP), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

gALL_SIRF_IMP_CT_RESP_ER <- plot_grid(gUSD_SIRF_IMP_CT_RESP_ER, gEUR_SIRF_IMP_CT_RESP_ER, 
                                       gJPY_SIRF_IMP_CT_RESP_ER, gGBP_SIRF_IMP_CT_RESP_ER,
                                       ncol = 4, align = "hv")

# RESPONSE FSM ####

g_SIRF_IMP_CT_RESP_FSM <- cbind(select(SIRF_USD_IMP_CT, Steps, Upper_5_USD, SMUSD_USD, Lower_5_USD),
                                 select(SIRF_EUR_IMP_CT, Upper_5_EUR, SMEUR_EUR, Lower_5_EUR),
                                 select(SIRF_JPY_IMP_CT, Upper_5_JPY, SMJPY_JPY, Lower_5_JPY),
                                 select(SIRF_GBP_IMP_CT, Upper_5_GBP, SMGBP_GBP, Lower_5_GBP))

gUSD_SIRF_IMP_CT_RESP_FSM <-
  ggplot(g_SIRF_IMP_CT_RESP_FSM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_5_USD), linetype = "dashed") +
  geom_line(aes(y = SMUSD_USD), size = 1) +
  geom_line(aes(y = Lower_5_USD), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_5_USD, ymax = Upper_5_USD), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title.x = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  ylab(expression(atop(paste(bold("Foreign stock market")), paste(bold("index ("), italic("FSM"[i]), bold(")"))))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 5L))

gEUR_SIRF_IMP_CT_RESP_FSM <-
  ggplot(g_SIRF_IMP_CT_RESP_FSM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_5_EUR), linetype = "dashed") +
  geom_line(aes(y = SMEUR_EUR), size = 1) +
  geom_line(aes(y = Lower_5_EUR), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_5_EUR, ymax = Upper_5_EUR), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  scale_y_continuous(labels = scales::number_format(accuracy = 5L))

gJPY_SIRF_IMP_CT_RESP_FSM <-
  ggplot(g_SIRF_IMP_CT_RESP_FSM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_5_JPY), linetype = "dashed") +
  geom_line(aes(y = SMJPY_JPY), size = 1) +
  geom_line(aes(y = Lower_5_JPY), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_5_JPY, ymax = Upper_5_JPY), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  scale_y_continuous(labels = scales::number_format(accuracy = 5L))

gGBP_SIRF_IMP_CT_RESP_FSM <-
  ggplot(g_SIRF_IMP_CT_RESP_FSM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_5_GBP), linetype = "dashed") +
  geom_line(aes(y = SMGBP_GBP), size = 1) +
  geom_line(aes(y = Lower_5_GBP), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_5_GBP, ymax = Upper_5_GBP), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  scale_y_continuous(labels = scales::number_format(accuracy = 5L))

gALL_SIRF_IMP_CT_RESP_FSM <- plot_grid(gUSD_SIRF_IMP_CT_RESP_FSM, gEUR_SIRF_IMP_CT_RESP_FSM, 
                                        gJPY_SIRF_IMP_CT_RESP_FSM, gGBP_SIRF_IMP_CT_RESP_FSM,
                                        ncol = 4, align = "hv")

# RESPONSE SM ####

g_SIRF_IMP_CT_RESP_SM <- cbind(select(SIRF_USD_IMP_CT, Steps, Upper_6_USD, SM_USD, Lower_6_USD), 
                                select(SIRF_EUR_IMP_CT, Upper_6_EUR, SM_EUR, Lower_6_EUR),
                                select(SIRF_JPY_IMP_CT, Upper_6_JPY, SM_JPY, Lower_6_JPY),
                                select(SIRF_GBP_IMP_CT, Upper_6_GBP, SM_GBP, Lower_6_GBP))

gUSD_SIRF_IMP_CT_RESP_SM <-
  ggplot(g_SIRF_IMP_CT_RESP_SM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_6_USD), linetype = "dashed") +
  geom_line(aes(y = SM_USD), size = 1) +
  geom_line(aes(y = Lower_6_USD), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_6_USD, ymax = Upper_6_USD), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title.x = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  ylab(expression(atop(paste(bold("Swiss stock market")), paste(bold("index ("), italic("SM"[i]), bold(")"))))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 5L))

gEUR_SIRF_IMP_CT_RESP_SM <-
  ggplot(g_SIRF_IMP_CT_RESP_SM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_6_EUR), linetype = "dashed") +
  geom_line(aes(y = SM_EUR), size = 1) +
  geom_line(aes(y = Lower_6_EUR), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_6_EUR, ymax = Upper_6_EUR), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  scale_y_continuous(labels = scales::number_format(accuracy = 5L))

gJPY_SIRF_IMP_CT_RESP_SM <-
  ggplot(g_SIRF_IMP_CT_RESP_SM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_6_JPY), linetype = "dashed") +
  geom_line(aes(y = SM_JPY), size = 1) +
  geom_line(aes(y = Lower_6_JPY), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_6_JPY, ymax = Upper_6_JPY), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  scale_y_continuous(labels = scales::number_format(accuracy = 5L))

gGBP_SIRF_IMP_CT_RESP_SM <-
  ggplot(g_SIRF_IMP_CT_RESP_SM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_6_GBP), linetype = "dashed") +
  geom_line(aes(y = SM_GBP), size = 1) +
  geom_line(aes(y = Lower_6_GBP), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_6_GBP, ymax = Upper_6_GBP), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  scale_y_continuous(labels = scales::number_format(accuracy = 5L))

gALL_SIRF_IMP_CT_RESP_SM <- plot_grid(gUSD_SIRF_IMP_CT_RESP_SM, gEUR_SIRF_IMP_CT_RESP_SM, 
                                       gJPY_SIRF_IMP_CT_RESP_SM, gGBP_SIRF_IMP_CT_RESP_SM,
                                       ncol = 4, align = "hv")

# MERGE PLOTS ####

gALL_SIRF40 <- plot_grid(gALL_SIRF_IMP_CT_RESP_IRD, gALL_SIRF_IMP_CT_RESP_VIX, gALL_SIRF_IMP_CT_RESP_ER, 
                          gALL_SIRF_IMP_CT_RESP_FSM, gALL_SIRF_IMP_CT_RESP_SM, 
                          ncol = 1, align = "hv")

ggsave(filename = "gALL_SIRF40.png", gALL_SIRF40,
       width = 15, height = 10, dpi = 300, units = "in", device='png')

## RESPONSE CT ####
# IMPULSE INTEREST RATE DIFFERENTIAL ####

g_SIRF_RESP_CT_IMP_IRD <- cbind(select(SIRF_USD_IMP_IRDUSDLT, Steps, Upper_3_USD, CT_USD, Lower_3_USD),
                                 select(SIRF_EUR_IMP_IRDEURLT, Upper_3_EUR, CT_EUR, Lower_3_EUR),
                                 select(SIRF_JPY_IMP_IRDJPYLT, Upper_3_JPY, CT_JPY, Lower_3_JPY),
                                 select(SIRF_GBP_IMP_IRDGBPLT, Upper_3_GBP, CT_GBP, Lower_3_GBP))

gUSD_SIRF_RESP_CT_IMP_IRD <-
  ggplot(g_SIRF_RESP_CT_IMP_IRD, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_USD), linetype = "dashed") +
  geom_line(aes(y = CT_USD), size = 1) +
  geom_line(aes(y = Lower_3_USD), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_USD, ymax = Upper_3_USD), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title.x = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  ylab(expression(atop(paste(bold("Interest rate")), paste(bold("differential ("), italic("IRD"[i]), bold(")"))))) +
  ggtitle("USD") +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.01))

gEUR_SIRF_RESP_CT_IMP_IRD <-
  ggplot(g_SIRF_RESP_CT_IMP_IRD, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_EUR), linetype = "dashed") +
  geom_line(aes(y = CT_EUR), size = 1) +
  geom_line(aes(y = Lower_3_EUR), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_EUR, ymax = Upper_3_EUR), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  ggtitle("EUR") +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.01))

gJPY_SIRF_RESP_CT_IMP_IRD <-
  ggplot(g_SIRF_RESP_CT_IMP_IRD, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_JPY), linetype = "dashed") +
  geom_line(aes(y = CT_JPY), size = 1) +
  geom_line(aes(y = Lower_3_JPY), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_JPY, ymax = Upper_3_JPY), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  ggtitle("JPY") +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.01))

gGBP_SIRF_RESP_CT_IMP_IRD <-
  ggplot(g_SIRF_RESP_CT_IMP_IRD, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_GBP), linetype = "dashed") +
  geom_line(aes(y = CT_GBP), size = 1) +
  geom_line(aes(y = Lower_3_GBP), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_GBP, ymax = Upper_3_GBP), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  ggtitle("GBP") +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.01))

gALL_SIRF_RESP_CT_IMP_IRD <- plot_grid(gUSD_SIRF_RESP_CT_IMP_IRD, gEUR_SIRF_RESP_CT_IMP_IRD, 
                                        gJPY_SIRF_RESP_CT_IMP_IRD, gGBP_SIRF_RESP_CT_IMP_IRD,
                                        ncol = 4, align = "hv")

# IMPULSE VIX ####

g_SIRF_RESP_CT_IMP_VIX <- cbind(select(SIRF_USD_IMP_VIX, Steps, Upper_3_USD, CT_USD, Lower_3_USD), 
                                 select(SIRF_EUR_IMP_VIX, Upper_3_EUR, CT_EUR, Lower_3_EUR),
                                 select(SIRF_JPY_IMP_VIX, Upper_3_JPY, CT_JPY, Lower_3_JPY),
                                 select(SIRF_GBP_IMP_VIX, Upper_3_GBP, CT_GBP, Lower_3_GBP))

gUSD_SIRF_RESP_CT_IMP_VIX <-
  ggplot(g_SIRF_RESP_CT_IMP_VIX, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_USD), linetype = "dashed") +
  geom_line(aes(y = CT_USD), size = 1) +
  geom_line(aes(y = Lower_3_USD), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_USD, ymax = Upper_3_USD), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title.x = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  ylab(expression(atop(paste(bold("Market sentiment")), paste(bold("("), italic("VIX"), bold(")"))))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.01))

gEUR_SIRF_RESP_CT_IMP_VIX <-
  ggplot(g_SIRF_RESP_CT_IMP_VIX, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_EUR), linetype = "dashed") +
  geom_line(aes(y = CT_EUR), size = 1) +
  geom_line(aes(y = Lower_3_EUR), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_EUR, ymax = Upper_3_EUR), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.01))

gJPY_SIRF_RESP_CT_IMP_VIX <-
  ggplot(g_SIRF_RESP_CT_IMP_VIX, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_JPY), linetype = "dashed") +
  geom_line(aes(y = CT_JPY), size = 1) +
  geom_line(aes(y = Lower_3_JPY), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_JPY, ymax = Upper_3_JPY), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.01))

gGBP_SIRF_RESP_CT_IMP_VIX <-
  ggplot(g_SIRF_RESP_CT_IMP_VIX, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_GBP), linetype = "dashed") +
  geom_line(aes(y = CT_GBP), size = 1) +
  geom_line(aes(y = Lower_3_GBP), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_GBP, ymax = Upper_3_GBP), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.01))

gALL_SIRF_RESP_CT_IMP_VIX <- plot_grid(gUSD_SIRF_RESP_CT_IMP_VIX, gEUR_SIRF_RESP_CT_IMP_VIX, 
                                        gJPY_SIRF_RESP_CT_IMP_VIX, gGBP_SIRF_RESP_CT_IMP_VIX,
                                        ncol = 4, align = "hv")

# IMPULSE ER ####

g_SIRF_RESP_CT_IMP_ER <- cbind(select(SIRF_USD_IMP_USDCHF, Steps, Upper_3_USD, CT_USD, Lower_3_USD),
                                select(SIRF_EUR_IMP_EURCHF, Upper_3_EUR, CT_EUR, Lower_3_EUR),
                                select(SIRF_JPY_IMP_JPYCHF, Upper_3_JPY, CT_JPY, Lower_3_JPY),
                                select(SIRF_GBP_IMP_GBPCHF, Upper_3_GBP, CT_GBP, Lower_3_GBP))

gUSD_SIRF_RESP_CT_IMP_ER <-
  ggplot(g_SIRF_RESP_CT_IMP_ER, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_USD), linetype = "dashed") +
  geom_line(aes(y = CT_USD), size = 1) +
  geom_line(aes(y = Lower_3_USD), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_USD, ymax = Upper_3_USD), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title.x = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  ylab(expression(atop(paste(bold("Exchange rate")), paste(bold("("), italic("ER"[i]), bold(")"))))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.01))

gEUR_SIRF_RESP_CT_IMP_ER <-
  ggplot(g_SIRF_RESP_CT_IMP_ER, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_EUR), linetype = "dashed") +
  geom_line(aes(y = CT_EUR), size = 1) +
  geom_line(aes(y = Lower_3_EUR), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_EUR, ymax = Upper_3_EUR), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.01))

gJPY_SIRF_RESP_CT_IMP_ER <-
  ggplot(g_SIRF_RESP_CT_IMP_ER, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_JPY), linetype = "dashed") +
  geom_line(aes(y = CT_JPY), size = 1) +
  geom_line(aes(y = Lower_3_JPY), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_JPY, ymax = Upper_3_JPY), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.01))

gGBP_SIRF_RESP_CT_IMP_ER <-
  ggplot(g_SIRF_RESP_CT_IMP_ER, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_GBP), linetype = "dashed") +
  geom_line(aes(y = CT_GBP), size = 1) +
  geom_line(aes(y = Lower_3_GBP), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_GBP, ymax = Upper_3_GBP), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.01))

gALL_SIRF_RESP_CT_IMP_ER <- plot_grid(gUSD_SIRF_RESP_CT_IMP_ER, gEUR_SIRF_RESP_CT_IMP_ER, 
                                       gJPY_SIRF_RESP_CT_IMP_ER, gGBP_SIRF_RESP_CT_IMP_ER,
                                       ncol = 4, align = "hv")

# IMPULSE FSM ####

g_SIRF_RESP_CT_IMP_FSM <- cbind(select(SIRF_USD_IMP_SMUSD, Steps, Upper_3_USD, CT_USD, Lower_3_USD),
                                 select(SIRF_EUR_IMP_SMEUR, Upper_3_EUR, CT_EUR, Lower_3_EUR),
                                 select(SIRF_JPY_IMP_SMJPY, Upper_3_JPY, CT_JPY, Lower_3_JPY),
                                 select(SIRF_GBP_IMP_SMGBP, Upper_3_GBP, CT_GBP, Lower_3_GBP))

gUSD_SIRF_RESP_CT_IMP_FSM <-
  ggplot(g_SIRF_RESP_CT_IMP_FSM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_USD), linetype = "dashed") +
  geom_line(aes(y = CT_USD), size = 1) +
  geom_line(aes(y = Lower_3_USD), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_USD, ymax = Upper_3_USD), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title.x = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  ylab(expression(atop(paste(bold("Foreign stock market")), paste(bold("index ("), italic("FSM"[i]), bold(")"))))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.01))

gEUR_SIRF_RESP_CT_IMP_FSM <-
  ggplot(g_SIRF_RESP_CT_IMP_FSM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_EUR), linetype = "dashed") +
  geom_line(aes(y = CT_EUR), size = 1) +
  geom_line(aes(y = Lower_3_EUR), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_EUR, ymax = Upper_3_EUR), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.01))

gJPY_SIRF_RESP_CT_IMP_FSM <-
  ggplot(g_SIRF_RESP_CT_IMP_FSM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_JPY), linetype = "dashed") +
  geom_line(aes(y = CT_JPY), size = 1) +
  geom_line(aes(y = Lower_3_JPY), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_JPY, ymax = Upper_3_JPY), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.01))

gGBP_SIRF_RESP_CT_IMP_FSM <-
  ggplot(g_SIRF_RESP_CT_IMP_FSM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_GBP), linetype = "dashed") +
  geom_line(aes(y = CT_GBP), size = 1) +
  geom_line(aes(y = Lower_3_GBP), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_GBP, ymax = Upper_3_GBP), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.01))

gALL_SIRF_RESP_CT_IMP_FSM <- plot_grid(gUSD_SIRF_RESP_CT_IMP_FSM, gEUR_SIRF_RESP_CT_IMP_FSM, 
                                        gJPY_SIRF_RESP_CT_IMP_FSM, gGBP_SIRF_RESP_CT_IMP_FSM,
                                        ncol = 4, align = "hv")

# IMPULSE SM ####

g_SIRF_RESP_CT_IMP_SM <- cbind(select(SIRF_USD_IMP_SM, Steps, Upper_3_USD, CT_USD, Lower_3_USD), 
                                select(SIRF_EUR_IMP_SM, Upper_3_EUR, CT_EUR, Lower_3_EUR),
                                select(SIRF_JPY_IMP_SM, Upper_3_JPY, CT_JPY, Lower_3_JPY),
                                select(SIRF_GBP_IMP_SM, Upper_3_GBP, CT_GBP, Lower_3_GBP))

gUSD_SIRF_RESP_CT_IMP_SM <-
  ggplot(g_SIRF_RESP_CT_IMP_SM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_USD), linetype = "dashed") +
  geom_line(aes(y = CT_USD), size = 1) +
  geom_line(aes(y = Lower_3_USD), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_USD, ymax = Upper_3_USD), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title.x = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  ylab(expression(atop(paste(bold("Swiss stock market")), paste(bold("index ("), italic("SM"[i]), bold(")"))))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.01))

gEUR_SIRF_RESP_CT_IMP_SM <-
  ggplot(g_SIRF_RESP_CT_IMP_SM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_EUR), linetype = "dashed") +
  geom_line(aes(y = CT_EUR), size = 1) +
  geom_line(aes(y = Lower_3_EUR), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_EUR, ymax = Upper_3_EUR), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.01))

gJPY_SIRF_RESP_CT_IMP_SM <-
  ggplot(g_SIRF_RESP_CT_IMP_SM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_JPY), linetype = "dashed") +
  geom_line(aes(y = CT_JPY), size = 1) +
  geom_line(aes(y = Lower_3_JPY), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_JPY, ymax = Upper_3_JPY), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.01))

gGBP_SIRF_RESP_CT_IMP_SM <-
  ggplot(g_SIRF_RESP_CT_IMP_SM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_GBP), linetype = "dashed") +
  geom_line(aes(y = CT_GBP), size = 1) +
  geom_line(aes(y = Lower_3_GBP), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_GBP, ymax = Upper_3_GBP), fill = "black", alpha = 1/30) +
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 14, face = "bold")) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.01))

gALL_SIRF_RESP_CT_IMP_SM <- plot_grid(gUSD_SIRF_RESP_CT_IMP_SM, gEUR_SIRF_RESP_CT_IMP_SM, 
                                       gJPY_SIRF_RESP_CT_IMP_SM, gGBP_SIRF_RESP_CT_IMP_SM,
                                       ncol = 4, align = "hv")

# MERGE PLOTS ####

gALL_SIRF40_RESP40 <- plot_grid(gALL_SIRF_RESP_CT_IMP_IRD, gALL_SIRF_RESP_CT_IMP_VIX, gALL_SIRF_RESP_CT_IMP_ER, 
                                 gALL_SIRF_RESP_CT_IMP_FSM, gALL_SIRF_RESP_CT_IMP_SM,
                                 ncol = 1, align = "hv")

ggsave(filename = "gALL_SIRF40_RESP40.png", gALL_SIRF40_RESP40,
       width = 15, height = 10, dpi = 300, units = "in", device='png')

### PLOTS ####
### COIRF ####
## IMPULSE CT ####
# RESPONSE INTEREST RATE DIFFERENTIAL ####

g_COIRF_IMP_CT_RESP_IRD <- cbind(select(COIRF_USD_IMP_CT, Steps, Upper_1_USD, IRDUSDLT, Lower_1_USD),
                                   select(COIRF_EUR_IMP_CT, Upper_1_EUR, IRDEURLT, Lower_1_EUR),
                                   select(COIRF_JPY_IMP_CT, Upper_1_JPY, IRDJPYLT, Lower_1_JPY),
                                   select(COIRF_GBP_IMP_CT, Upper_1_GBP, IRDGBPLT, Lower_1_GBP))

g1_COIRF_IMP_CT_RESP_IRD <-
  ggplot(g_COIRF_IMP_CT_RESP_IRD, aes(x = Steps)) + 
  geom_line(aes(y = Upper_1_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = IRDUSDLT, color = "red"), size = 1) +
  geom_line(aes(y = Lower_1_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_1_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = IRDEURLT, color = "orange"), size = 1) +
  geom_line(aes(y = Lower_1_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = Upper_1_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = IRDJPYLT, color = "green3"), size = 1) +
  geom_line(aes(y = Lower_1_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = Upper_1_GBP, color = "blue"), linetype = "dashed") +
  geom_line(aes(y = IRDGBPLT, color = "blue"), size = 1) +
  geom_line(aes(y = Lower_1_GBP, color = "blue"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_1_USD, ymax = Upper_1_USD), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_1_EUR, ymax = Upper_1_EUR), fill = "orange", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_1_JPY, ymax = Upper_1_JPY), fill = "green3", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_1_GBP, ymax = Upper_1_GBP), fill = "blue", alpha = 1/30) +
  scale_colour_manual("", values = c("red", "red", "red", "orange", "orange", "orange",
                                     "green3", "green3", "green3", "blue", "blue", "blue"),
                      breaks = c("red", "red", "red", "orange", "orange", "orange",
                                 "green3", "green3", "green3", "blue", "blue", "blue"),
                      labels = c("USD", "USD", "USD", "EUR", "EUR", "EUR",
                                 "JPY", "JPY", "JPY", "GBP", "GBP", "GBP")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 11)) + 
  ggtitle(expression(paste("Interest rate differential (", italic("IRD"[i]), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# RESPONSE VIX ####

g_COIRF_IMP_CT_RESP_VIX <- cbind(select(COIRF_USD_IMP_CT, Steps, Upper_2_USD, VIX_USD, Lower_2_USD), 
                                    select(COIRF_EUR_IMP_CT, Upper_2_EUR, VIX_EUR, Lower_2_EUR),
                                    select(COIRF_JPY_IMP_CT, Upper_2_JPY, VIX_JPY, Lower_2_JPY),
                                    select(COIRF_GBP_IMP_CT, Upper_2_GBP, VIX_GBP, Lower_2_GBP))

g1_COIRF_IMP_CT_RESP_VIX <-
  ggplot(g_COIRF_IMP_CT_RESP_VIX, aes(x = Steps)) + 
  geom_line(aes(y = Upper_2_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = VIX_USD, color = "red"), size = 1) +
  geom_line(aes(y = Lower_2_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_2_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = VIX_EUR, color = "orange"), size = 1) +
  geom_line(aes(y = Lower_2_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = Upper_2_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = VIX_JPY, color = "green3"), size = 1) +
  geom_line(aes(y = Lower_2_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = Upper_2_GBP, color = "blue"), linetype = "dashed") +
  geom_line(aes(y = VIX_GBP, color = "blue"), size = 1) +
  geom_line(aes(y = Lower_2_GBP, color = "blue"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_2_USD, ymax = Upper_2_USD), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_2_EUR, ymax = Upper_2_EUR), fill = "orange", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_2_JPY, ymax = Upper_2_JPY), fill = "green3", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_2_GBP, ymax = Upper_2_GBP), fill = "blue", alpha = 1/30) +
  scale_colour_manual("", values = c("red", "red", "red", "orange", "orange", "orange",
                                     "green3", "green3", "green3", "blue", "blue", "blue"),
                      breaks = c("red", "red", "red", "orange", "orange", "orange",
                                 "green3", "green3", "green3", "blue", "blue", "blue"),
                      labels = c("USD", "USD", "USD", "EUR", "EUR", "EUR",
                                 "JPY", "JPY", "JPY", "GBP", "GBP", "GBP")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 11)) + 
  ggtitle(expression(paste("Market sentiment (", italic("VIX"), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# RESPONSE LER ####

g_COIRF_IMP_CT_RESP_LER <- cbind(select(COIRF_USD_IMP_CT, Steps, Upper_4_USD, USDCHF, Lower_4_USD),
                                   select(COIRF_EUR_IMP_CT, Upper_4_EUR, EURCHF, Lower_4_EUR),
                                   select(COIRF_JPY_IMP_CT, Upper_4_JPY, JPYCHF, Lower_4_JPY),
                                   select(COIRF_GBP_IMP_CT, Upper_4_GBP, GBPCHF, Lower_4_GBP))

g1_COIRF_IMP_CT_RESP_LER <-
  ggplot(g_COIRF_IMP_CT_RESP_LER, aes(x = Steps)) + 
  geom_line(aes(y = Upper_4_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = USDCHF, color = "red"), size = 1) +
  geom_line(aes(y = Lower_4_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_4_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = EURCHF, color = "orange"), size = 1) +
  geom_line(aes(y = Lower_4_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = Upper_4_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = JPYCHF, color = "green3"), size = 1) +
  geom_line(aes(y = Lower_4_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = Upper_4_GBP, color = "blue"), linetype = "dashed") +
  geom_line(aes(y = GBPCHF, color = "blue"), size = 1) +
  geom_line(aes(y = Lower_4_GBP, color = "blue"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_4_USD, ymax = Upper_4_USD), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_4_EUR, ymax = Upper_4_EUR), fill = "orange", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_4_JPY, ymax = Upper_4_JPY), fill = "green3", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_4_GBP, ymax = Upper_4_GBP), fill = "blue", alpha = 1/30) +
  scale_colour_manual("", values = c("red", "red", "red", "orange", "orange", "orange",
                                     "green3", "green3", "green3", "blue", "blue", "blue"),
                      breaks = c("red", "red", "red", "orange", "orange", "orange",
                                 "green3", "green3", "green3", "blue", "blue", "blue"),
                      labels = c("USD", "USD", "USD", "EUR", "EUR", "EUR",
                                 "JPY", "JPY", "JPY", "GBP", "GBP", "GBP")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 11)) + 
  ggtitle(expression(paste("Exchange rate (", italic("ER"[i]), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# RESPONSE LFSM ####

g_COIRF_IMP_CT_RESP_LFSM <- cbind(select(COIRF_USD_IMP_CT, Steps, Upper_5_USD, SMUSD_USD, Lower_5_USD),
                                    select(COIRF_EUR_IMP_CT, Upper_5_EUR, SMEUR_EUR, Lower_5_EUR),
                                    select(COIRF_JPY_IMP_CT, Upper_5_JPY, SMJPY_JPY, Lower_5_JPY),
                                    select(COIRF_GBP_IMP_CT, Upper_5_GBP, SMGBP_GBP, Lower_5_GBP))

g1_COIRF_IMP_CT_RESP_LFSM <-
  ggplot(g_COIRF_IMP_CT_RESP_LFSM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_5_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = SMUSD_USD, color = "red"), size = 1) +
  geom_line(aes(y = Lower_5_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_5_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = SMEUR_EUR, color = "orange"), size = 1) +
  geom_line(aes(y = Lower_5_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = Upper_5_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = SMJPY_JPY, color = "green3"), size = 1) +
  geom_line(aes(y = Lower_5_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = Upper_5_GBP, color = "blue"), linetype = "dashed") +
  geom_line(aes(y = SMGBP_GBP, color = "blue"), size = 1) +
  geom_line(aes(y = Lower_5_GBP, color = "blue"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_5_USD, ymax = Upper_5_USD), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_5_EUR, ymax = Upper_5_EUR), fill = "orange", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_5_JPY, ymax = Upper_5_JPY), fill = "green3", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_5_GBP, ymax = Upper_5_GBP), fill = "blue", alpha = 1/30) +
  scale_colour_manual("", values = c("red", "red", "red", "orange", "orange", "orange",
                                     "green3", "green3", "green3", "blue", "blue", "blue"),
                      breaks = c("red", "red", "red", "orange", "orange", "orange",
                                 "green3", "green3", "green3", "blue", "blue", "blue"),
                      labels = c("USD", "USD", "USD", "EUR", "EUR", "EUR",
                                 "JPY", "JPY", "JPY", "GBP", "GBP", "GBP")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 11)) + 
  ggtitle(expression(paste("Foreign stock market index (", italic("FSM"[i]), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# RESPONSE SM ####

g_COIRF_IMP_CT_RESP_SM <- cbind(select(COIRF_USD_IMP_CT, Steps, Upper_6_USD, SM_USD, Lower_6_USD), 
                                   select(COIRF_EUR_IMP_CT, Upper_6_EUR, SM_EUR, Lower_6_EUR),
                                   select(COIRF_JPY_IMP_CT, Upper_6_JPY, SM_JPY, Lower_6_JPY),
                                   select(COIRF_GBP_IMP_CT, Upper_6_GBP, SM_GBP, Lower_6_GBP))

g1_COIRF_IMP_CT_RESP_SM <-
  ggplot(g_COIRF_IMP_CT_RESP_SM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_6_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = SM_USD, color = "red"), size = 1) +
  geom_line(aes(y = Lower_6_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_6_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = SM_EUR, color = "orange"), size = 1) +
  geom_line(aes(y = Lower_6_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = Upper_6_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = SM_JPY, color = "green3"), size = 1) +
  geom_line(aes(y = Lower_6_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = Upper_6_GBP, color = "blue"), linetype = "dashed") +
  geom_line(aes(y = SM_GBP, color = "blue"), size = 1) +
  geom_line(aes(y = Lower_6_GBP, color = "blue"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_6_USD, ymax = Upper_6_USD), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_6_EUR, ymax = Upper_6_EUR), fill = "orange", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_6_JPY, ymax = Upper_6_JPY), fill = "green3", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_6_GBP, ymax = Upper_6_GBP), fill = "blue", alpha = 1/30) +
  scale_colour_manual("", values = c("red", "red", "red", "orange", "orange", "orange",
                                     "green3", "green3", "green3", "blue", "blue", "blue"),
                      breaks = c("red", "red", "red", "orange", "orange", "orange",
                                 "green3", "green3", "green3", "blue", "blue", "blue"),
                      labels = c("USD", "USD", "USD", "EUR", "EUR", "EUR",
                                 "JPY", "JPY", "JPY", "GBP", "GBP", "GBP")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 11)) + 
  ggtitle(expression(paste("Swiss stock market index (", italic("SM"), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# EXTRACT LEGEND ####

gCOIRF40_legend <- 
  ggplot(g_COIRF_IMP_CT_RESP_SM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_6_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = SM_USD, color = "red"), size = 1) +
  geom_line(aes(y = Lower_6_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_6_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = SM_EUR, color = "orange"), size = 1) +
  geom_line(aes(y = Lower_6_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = Upper_6_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = SM_JPY, color = "green3"), size = 1) +
  geom_line(aes(y = Lower_6_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = Upper_6_GBP, color = "blue"), linetype = "dashed") +
  geom_line(aes(y = SM_GBP, color = "blue"), size = 1) +
  geom_line(aes(y = Lower_6_GBP, color = "blue"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_6_USD, ymax = Upper_6_USD), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_6_EUR, ymax = Upper_6_EUR), fill = "orange", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_6_JPY, ymax = Upper_6_JPY), fill = "green3", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_6_GBP, ymax = Upper_6_GBP), fill = "blue", alpha = 1/30) +
  scale_colour_manual("", values = c("red", "red", "red", "orange", "orange", "orange",
                                     "green3", "green3", "green3", "blue", "blue", "blue"),
                      breaks = c("red", "red", "red", "orange", "orange", "orange",
                                 "green3", "green3", "green3", "blue", "blue", "blue"),
                      labels = c("USD", "USD", "USD", "EUR", "EUR", "EUR",
                                 "JPY", "JPY", "JPY", "GBP", "GBP", "GBP")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "bottom", legend.direction = "horizontal",
        legend.background = element_blank(),
        legend.margin = margin(t = 0, unit='cm'),
        panel.grid.minor = element_blank(),
        axis.title = element_blank(),
        legend.text = element_text(size = 11),
        plot.title = element_text(hjust = 0.5, size = 11)) + 
  ggtitle(expression(paste("Swiss stock market index (", italic("SM"), ")")))

gCOIRF40_legend <- get_legend(gCOIRF40_legend)

# MERGE PLOTS ####

gCOIRF40_temp1 <- plot_grid(g1_COIRF_IMP_CT_RESP_IRD, g1_COIRF_IMP_CT_RESP_VIX, g1_COIRF_IMP_CT_RESP_LER, ncol = 3, align = "hv")
gCOIRF40_temp2 <- plot_grid(NULL, g1_COIRF_IMP_CT_RESP_LFSM, g1_COIRF_IMP_CT_RESP_SM, NULL, ncol = 4, rel_widths = c(0.17,0.33,0.33,0.17))
gCOIRF40 <- plot_grid(gCOIRF40_temp1, gCOIRF40_temp2, ncol = 1)

gCOIRF40 <- plot_grid(gCOIRF40, gCOIRF40_legend, ncol = 1, rel_heights = c(1, 0.05))
print(gCOIRF40)
ggsave(filename = "gCOIRF40.png", gCOIRF40,
       width = 10, height = 5, dpi = 600, units = "in", device='png')

## RESPONSE CT ####
# IMPULSE INTEREST RATE DIFFERENTIAL ####

g_COIRF_RESP_CT_IMP_IRD <- cbind(select(COIRF_USD_IMP_IRDUSDLT, Steps, Upper_3_USD, CT_USD, Lower_3_USD),
                                   select(COIRF_EUR_IMP_IRDEURLT, Upper_3_EUR, CT_EUR, Lower_3_EUR),
                                   select(COIRF_JPY_IMP_IRDJPYLT, Upper_3_JPY, CT_JPY, Lower_3_JPY),
                                   select(COIRF_GBP_IMP_IRDGBPLT, Upper_3_GBP, CT_GBP, Lower_3_GBP))

g1_COIRF_RESP_CT_IMP_IRD <-
  ggplot(g_COIRF_RESP_CT_IMP_IRD, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = CT_USD, color = "red"), size = 1) +
  geom_line(aes(y = Lower_3_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = CT_EUR, color = "orange"), size = 1) +
  geom_line(aes(y = Lower_3_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = CT_JPY, color = "green3"), size = 1) +
  geom_line(aes(y = Lower_3_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_GBP, color = "blue"), linetype = "dashed") +
  geom_line(aes(y = CT_GBP, color = "blue"), size = 1) +
  geom_line(aes(y = Lower_3_GBP, color = "blue"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_USD, ymax = Upper_3_USD), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_EUR, ymax = Upper_3_EUR), fill = "orange", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_JPY, ymax = Upper_3_JPY), fill = "green3", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_GBP, ymax = Upper_3_GBP), fill = "blue", alpha = 1/30) +
  scale_colour_manual("", values = c("red", "red", "red", "orange", "orange", "orange",
                                     "green3", "green3", "green3", "blue", "blue", "blue"),
                      breaks = c("red", "red", "red", "orange", "orange", "orange",
                                 "green3", "green3", "green3", "blue", "blue", "blue"),
                      labels = c("USD", "USD", "USD", "EUR", "EUR", "EUR",
                                 "JPY", "JPY", "JPY", "GBP", "GBP", "GBP")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 11)) + 
  ggtitle(expression(paste("Interest rate differential (", italic("IRD"[i]), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# IMPULSE VIX ####

g_COIRF_RESP_CT_IMP_VIX <- cbind(select(COIRF_USD_IMP_VIX, Steps, Upper_3_USD, CT_USD, Lower_3_USD), 
                                    select(COIRF_EUR_IMP_VIX, Upper_3_EUR, CT_EUR, Lower_3_EUR),
                                    select(COIRF_JPY_IMP_VIX, Upper_3_JPY, CT_JPY, Lower_3_JPY),
                                    select(COIRF_GBP_IMP_VIX, Upper_3_GBP, CT_GBP, Lower_3_GBP))

g1_COIRF_RESP_CT_IMP_VIX <-
  ggplot(g_COIRF_RESP_CT_IMP_VIX, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = CT_USD, color = "red"), size = 1) +
  geom_line(aes(y = Lower_3_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = CT_EUR, color = "orange"), size = 1) +
  geom_line(aes(y = Lower_3_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = CT_JPY, color = "green3"), size = 1) +
  geom_line(aes(y = Lower_3_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_GBP, color = "blue"), linetype = "dashed") +
  geom_line(aes(y = CT_GBP, color = "blue"), size = 1) +
  geom_line(aes(y = Lower_3_GBP, color = "blue"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_USD, ymax = Upper_3_USD), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_EUR, ymax = Upper_3_EUR), fill = "orange", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_JPY, ymax = Upper_3_JPY), fill = "green3", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_GBP, ymax = Upper_3_GBP), fill = "blue", alpha = 1/30) +
  scale_colour_manual("", values = c("red", "red", "red", "orange", "orange", "orange",
                                     "green3", "green3", "green3", "blue", "blue", "blue"),
                      breaks = c("red", "red", "red", "orange", "orange", "orange",
                                 "green3", "green3", "green3", "blue", "blue", "blue"),
                      labels = c("USD", "USD", "USD", "EUR", "EUR", "EUR",
                                 "JPY", "JPY", "JPY", "GBP", "GBP", "GBP")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 11)) + 
  ggtitle(expression(paste("Market sentiment (", italic("VIX"), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# IMPULSE LER ####

g_COIRF_RESP_CT_IMP_LER <- cbind(select(COIRF_USD_IMP_USDCHF, Steps, Upper_3_USD, CT_USD, Lower_3_USD),
                                   select(COIRF_EUR_IMP_EURCHF, Upper_3_EUR, CT_EUR, Lower_3_EUR),
                                   select(COIRF_JPY_IMP_JPYCHF, Upper_3_JPY, CT_JPY, Lower_3_JPY),
                                   select(COIRF_GBP_IMP_GBPCHF, Upper_3_GBP, CT_GBP, Lower_3_GBP))

g1_COIRF_RESP_CT_IMP_LER <-
  ggplot(g_COIRF_RESP_CT_IMP_LER, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = CT_USD, color = "red"), size = 1) +
  geom_line(aes(y = Lower_3_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = CT_EUR, color = "orange"), size = 1) +
  geom_line(aes(y = Lower_3_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = CT_JPY, color = "green3"), size = 1) +
  geom_line(aes(y = Lower_3_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_GBP, color = "blue"), linetype = "dashed") +
  geom_line(aes(y = CT_GBP, color = "blue"), size = 1) +
  geom_line(aes(y = Lower_3_GBP, color = "blue"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_USD, ymax = Upper_3_USD), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_EUR, ymax = Upper_3_EUR), fill = "orange", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_JPY, ymax = Upper_3_JPY), fill = "green3", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_GBP, ymax = Upper_3_GBP), fill = "blue", alpha = 1/30) +
  scale_colour_manual("", values = c("red", "red", "red", "orange", "orange", "orange",
                                     "green3", "green3", "green3", "blue", "blue", "blue"),
                      breaks = c("red", "red", "red", "orange", "orange", "orange",
                                 "green3", "green3", "green3", "blue", "blue", "blue"),
                      labels = c("USD", "USD", "USD", "EUR", "EUR", "EUR",
                                 "JPY", "JPY", "JPY", "GBP", "GBP", "GBP")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 11)) + 
  ggtitle(expression(paste("Exchange rate (", italic("ER"[i]), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# IMPULSE LFSM ####

g_COIRF_RESP_CT_IMP_LFSM <- cbind(select(COIRF_USD_IMP_SMUSD, Steps, Upper_3_USD, CT_USD, Lower_3_USD),
                                    select(COIRF_EUR_IMP_SMEUR, Upper_3_EUR, CT_EUR, Lower_3_EUR),
                                    select(COIRF_JPY_IMP_SMJPY, Upper_3_JPY, CT_JPY, Lower_3_JPY),
                                    select(COIRF_GBP_IMP_SMGBP, Upper_3_GBP, CT_GBP, Lower_3_GBP))

g1_COIRF_RESP_CT_IMP_LFSM <-
  ggplot(g_COIRF_RESP_CT_IMP_LFSM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = CT_USD, color = "red"), size = 1) +
  geom_line(aes(y = Lower_3_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = CT_EUR, color = "orange"), size = 1) +
  geom_line(aes(y = Lower_3_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = CT_JPY, color = "green3"), size = 1) +
  geom_line(aes(y = Lower_3_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_GBP, color = "blue"), linetype = "dashed") +
  geom_line(aes(y = CT_GBP, color = "blue"), size = 1) +
  geom_line(aes(y = Lower_3_GBP, color = "blue"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_USD, ymax = Upper_3_USD), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_EUR, ymax = Upper_3_EUR), fill = "orange", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_JPY, ymax = Upper_3_JPY), fill = "green3", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_GBP, ymax = Upper_3_GBP), fill = "blue", alpha = 1/30) +
  scale_colour_manual("", values = c("red", "red", "red", "orange", "orange", "orange",
                                     "green3", "green3", "green3", "blue", "blue", "blue"),
                      breaks = c("red", "red", "red", "orange", "orange", "orange",
                                 "green3", "green3", "green3", "blue", "blue", "blue"),
                      labels = c("USD", "USD", "USD", "EUR", "EUR", "EUR",
                                 "JPY", "JPY", "JPY", "GBP", "GBP", "GBP")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 11)) + 
  ggtitle(expression(paste("Foreign stock market index (", italic("FSM"[i]), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# IMPULSE SM ####

g_COIRF_RESP_CT_IMP_SM <- cbind(select(COIRF_USD_IMP_SM, Steps, Upper_3_USD, CT_USD, Lower_3_USD), 
                                   select(COIRF_EUR_IMP_SM, Upper_3_EUR, CT_EUR, Lower_3_EUR),
                                   select(COIRF_JPY_IMP_SM, Upper_3_JPY, CT_JPY, Lower_3_JPY),
                                   select(COIRF_GBP_IMP_SM, Upper_3_GBP, CT_GBP, Lower_3_GBP))

g1_COIRF_RESP_CT_IMP_SM <-
  ggplot(g_COIRF_RESP_CT_IMP_SM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = CT_USD, color = "red"), size = 1) +
  geom_line(aes(y = Lower_3_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = CT_EUR, color = "orange"), size = 1) +
  geom_line(aes(y = Lower_3_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = CT_JPY, color = "green3"), size = 1) +
  geom_line(aes(y = Lower_3_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_GBP, color = "blue"), linetype = "dashed") +
  geom_line(aes(y = CT_GBP, color = "blue"), size = 1) +
  geom_line(aes(y = Lower_3_GBP, color = "blue"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_USD, ymax = Upper_3_USD), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_EUR, ymax = Upper_3_EUR), fill = "orange", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_JPY, ymax = Upper_3_JPY), fill = "green3", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_GBP, ymax = Upper_3_GBP), fill = "blue", alpha = 1/30) +
  scale_colour_manual("", values = c("red", "red", "red", "orange", "orange", "orange",
                                     "green3", "green3", "green3", "blue", "blue", "blue"),
                      breaks = c("red", "red", "red", "orange", "orange", "orange",
                                 "green3", "green3", "green3", "blue", "blue", "blue"),
                      labels = c("USD", "USD", "USD", "EUR", "EUR", "EUR",
                                 "JPY", "JPY", "JPY", "GBP", "GBP", "GBP")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 11)) + 
  ggtitle(expression(paste("Swiss stock market index (", italic("SM"), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# EXTRACT LEGEND ####

gCOIRF40_RESP40_legend <- 
  ggplot(g_COIRF_IMP_CT_RESP_SM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_6_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = SM_USD, color = "red"), size = 1) +
  geom_line(aes(y = Lower_6_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_6_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = SM_EUR, color = "orange"), size = 1) +
  geom_line(aes(y = Lower_6_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = Upper_6_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = SM_JPY, color = "green3"), size = 1) +
  geom_line(aes(y = Lower_6_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = Upper_6_GBP, color = "blue"), linetype = "dashed") +
  geom_line(aes(y = SM_GBP, color = "blue"), size = 1) +
  geom_line(aes(y = Lower_6_GBP, color = "blue"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_6_USD, ymax = Upper_6_USD), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_6_EUR, ymax = Upper_6_EUR), fill = "orange", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_6_JPY, ymax = Upper_6_JPY), fill = "green3", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_6_GBP, ymax = Upper_6_GBP), fill = "blue", alpha = 1/30) +
  scale_colour_manual("", values = c("red", "red", "red", "orange", "orange", "orange",
                                     "green3", "green3", "green3", "blue", "blue", "blue"),
                      breaks = c("red", "red", "red", "orange", "orange", "orange",
                                 "green3", "green3", "green3", "blue", "blue", "blue"),
                      labels = c("USD", "USD", "USD", "EUR", "EUR", "EUR",
                                 "JPY", "JPY", "JPY", "GBP", "GBP", "GBP")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "bottom", legend.direction = "horizontal",
        legend.background = element_blank(),
        legend.margin = margin(t = 0, unit='cm'),
        panel.grid.minor = element_blank(),
        axis.title = element_blank(),
        legend.text = element_text(size = 11),
        plot.title = element_text(hjust = 0.5, size = 11)) + 
  ggtitle(expression(paste("Swiss stock market index (", italic("SM"), ")")))

gCOIRF40_RESP40_legend <- get_legend(gCOIRF40_RESP40_legend)

# MERGE PLOTS ####

gCOIRF40_RESP40_temp1 <- plot_grid(g1_COIRF_RESP_CT_IMP_IRD, g1_COIRF_RESP_CT_IMP_VIX, g1_COIRF_RESP_CT_IMP_LER, ncol = 3, align = "hv")
gCOIRF40_RESP40_temp2 <- plot_grid(NULL, g1_COIRF_RESP_CT_IMP_LFSM, g1_COIRF_RESP_CT_IMP_SM, NULL, ncol = 4, rel_widths = c(0.17,0.33,0.33,0.17))
gCOIRF40_RESP40 <- plot_grid(gCOIRF40_RESP40_temp1, gCOIRF40_RESP40_temp2, ncol = 1)

gCOIRF40_RESP40 <- plot_grid(gCOIRF40_RESP40, gCOIRF40_RESP40_legend, ncol = 1, rel_heights = c(1, 0.05))
print(gCOIRF40_RESP40)
ggsave(filename = "gCOIRF40_RESP40.png", gCOIRF40_RESP40,
       width = 10, height = 5, dpi = 600, units = "in", device='png')

### SIRF ####
## IMPULSE CT ####
# RESPONSE INTEREST RATE DIFFERENTIAL ####

g_SIRF_IMP_CT_RESP_IRD <- cbind(select(SIRF_USD_IMP_CT, Steps, Upper_1_USD, IRDUSDLT, Lower_1_USD),
                                  select(SIRF_EUR_IMP_CT, Upper_1_EUR, IRDEURLT, Lower_1_EUR),
                                  select(SIRF_JPY_IMP_CT, Upper_1_JPY, IRDJPYLT, Lower_1_JPY),
                                  select(SIRF_GBP_IMP_CT, Upper_1_GBP, IRDGBPLT, Lower_1_GBP))

g1_SIRF_IMP_CT_RESP_IRD <-
  ggplot(g_SIRF_IMP_CT_RESP_IRD, aes(x = Steps)) + 
  geom_line(aes(y = Upper_1_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = IRDUSDLT, color = "red"), size = 1) +
  geom_line(aes(y = Lower_1_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_1_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = IRDEURLT, color = "orange"), size = 1) +
  geom_line(aes(y = Lower_1_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = Upper_1_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = IRDJPYLT, color = "green3"), size = 1) +
  geom_line(aes(y = Lower_1_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = Upper_1_GBP, color = "blue"), linetype = "dashed") +
  geom_line(aes(y = IRDGBPLT, color = "blue"), size = 1) +
  geom_line(aes(y = Lower_1_GBP, color = "blue"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_1_USD, ymax = Upper_1_USD), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_1_EUR, ymax = Upper_1_EUR), fill = "orange", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_1_JPY, ymax = Upper_1_JPY), fill = "green3", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_1_GBP, ymax = Upper_1_GBP), fill = "blue", alpha = 1/30) +
  scale_colour_manual("", values = c("red", "red", "red", "orange", "orange", "orange",
                                     "green3", "green3", "green3", "blue", "blue", "blue"),
                      breaks = c("red", "red", "red", "orange", "orange", "orange",
                                 "green3", "green3", "green3", "blue", "blue", "blue"),
                      labels = c("USD", "USD", "USD", "EUR", "EUR", "EUR",
                                 "JPY", "JPY", "JPY", "GBP", "GBP", "GBP")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 11)) + 
  ggtitle(expression(paste("Interest rate differential (", italic("IRD"[i]), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# RESPONSE VIX ####

g_SIRF_IMP_CT_RESP_VIX <- cbind(select(SIRF_USD_IMP_CT, Steps, Upper_2_USD, VIX_USD, Lower_2_USD), 
                                   select(SIRF_EUR_IMP_CT, Upper_2_EUR, VIX_EUR, Lower_2_EUR),
                                   select(SIRF_JPY_IMP_CT, Upper_2_JPY, VIX_JPY, Lower_2_JPY),
                                   select(SIRF_GBP_IMP_CT, Upper_2_GBP, VIX_GBP, Lower_2_GBP))

g1_SIRF_IMP_CT_RESP_VIX <-
  ggplot(g_SIRF_IMP_CT_RESP_VIX, aes(x = Steps)) + 
  geom_line(aes(y = Upper_2_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = VIX_USD, color = "red"), size = 1) +
  geom_line(aes(y = Lower_2_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_2_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = VIX_EUR, color = "orange"), size = 1) +
  geom_line(aes(y = Lower_2_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = Upper_2_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = VIX_JPY, color = "green3"), size = 1) +
  geom_line(aes(y = Lower_2_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = Upper_2_GBP, color = "blue"), linetype = "dashed") +
  geom_line(aes(y = VIX_GBP, color = "blue"), size = 1) +
  geom_line(aes(y = Lower_2_GBP, color = "blue"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_2_USD, ymax = Upper_2_USD), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_2_EUR, ymax = Upper_2_EUR), fill = "orange", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_2_JPY, ymax = Upper_2_JPY), fill = "green3", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_2_GBP, ymax = Upper_2_GBP), fill = "blue", alpha = 1/30) +
  scale_colour_manual("", values = c("red", "red", "red", "orange", "orange", "orange",
                                     "green3", "green3", "green3", "blue", "blue", "blue"),
                      breaks = c("red", "red", "red", "orange", "orange", "orange",
                                 "green3", "green3", "green3", "blue", "blue", "blue"),
                      labels = c("USD", "USD", "USD", "EUR", "EUR", "EUR",
                                 "JPY", "JPY", "JPY", "GBP", "GBP", "GBP")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 11)) + 
  ggtitle(expression(paste("Market sentiment (", italic("VIX"), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# RESPONSE LER ####

g_SIRF_IMP_CT_RESP_LER <- cbind(select(SIRF_USD_IMP_CT, Steps, Upper_4_USD, USDCHF, Lower_4_USD),
                                  select(SIRF_EUR_IMP_CT, Upper_4_EUR, EURCHF, Lower_4_EUR),
                                  select(SIRF_JPY_IMP_CT, Upper_4_JPY, JPYCHF, Lower_4_JPY),
                                  select(SIRF_GBP_IMP_CT, Upper_4_GBP, GBPCHF, Lower_4_GBP))

g1_SIRF_IMP_CT_RESP_LER <-
  ggplot(g_SIRF_IMP_CT_RESP_LER, aes(x = Steps)) + 
  geom_line(aes(y = Upper_4_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = USDCHF, color = "red"), size = 1) +
  geom_line(aes(y = Lower_4_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_4_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = EURCHF, color = "orange"), size = 1) +
  geom_line(aes(y = Lower_4_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = Upper_4_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = JPYCHF, color = "green3"), size = 1) +
  geom_line(aes(y = Lower_4_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = Upper_4_GBP, color = "blue"), linetype = "dashed") +
  geom_line(aes(y = GBPCHF, color = "blue"), size = 1) +
  geom_line(aes(y = Lower_4_GBP, color = "blue"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_4_USD, ymax = Upper_4_USD), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_4_EUR, ymax = Upper_4_EUR), fill = "orange", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_4_JPY, ymax = Upper_4_JPY), fill = "green3", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_4_GBP, ymax = Upper_4_GBP), fill = "blue", alpha = 1/30) +
  scale_colour_manual("", values = c("red", "red", "red", "orange", "orange", "orange",
                                     "green3", "green3", "green3", "blue", "blue", "blue"),
                      breaks = c("red", "red", "red", "orange", "orange", "orange",
                                 "green3", "green3", "green3", "blue", "blue", "blue"),
                      labels = c("USD", "USD", "USD", "EUR", "EUR", "EUR",
                                 "JPY", "JPY", "JPY", "GBP", "GBP", "GBP")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 11)) + 
  ggtitle(expression(paste("Exchange rate (", italic("ER"[i]), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# RESPONSE LFSM ####

g_SIRF_IMP_CT_RESP_LFSM <- cbind(select(SIRF_USD_IMP_CT, Steps, Upper_5_USD, SMUSD_USD, Lower_5_USD),
                                   select(SIRF_EUR_IMP_CT, Upper_5_EUR, SMEUR_EUR, Lower_5_EUR),
                                   select(SIRF_JPY_IMP_CT, Upper_5_JPY, SMJPY_JPY, Lower_5_JPY),
                                   select(SIRF_GBP_IMP_CT, Upper_5_GBP, SMGBP_GBP, Lower_5_GBP))

g1_SIRF_IMP_CT_RESP_LFSM <-
  ggplot(g_SIRF_IMP_CT_RESP_LFSM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_5_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = SMUSD_USD, color = "red"), size = 1) +
  geom_line(aes(y = Lower_5_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_5_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = SMEUR_EUR, color = "orange"), size = 1) +
  geom_line(aes(y = Lower_5_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = Upper_5_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = SMJPY_JPY, color = "green3"), size = 1) +
  geom_line(aes(y = Lower_5_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = Upper_5_GBP, color = "blue"), linetype = "dashed") +
  geom_line(aes(y = SMGBP_GBP, color = "blue"), size = 1) +
  geom_line(aes(y = Lower_5_GBP, color = "blue"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_5_USD, ymax = Upper_5_USD), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_5_EUR, ymax = Upper_5_EUR), fill = "orange", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_5_JPY, ymax = Upper_5_JPY), fill = "green3", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_5_GBP, ymax = Upper_5_GBP), fill = "blue", alpha = 1/30) +
  scale_colour_manual("", values = c("red", "red", "red", "orange", "orange", "orange",
                                     "green3", "green3", "green3", "blue", "blue", "blue"),
                      breaks = c("red", "red", "red", "orange", "orange", "orange",
                                 "green3", "green3", "green3", "blue", "blue", "blue"),
                      labels = c("USD", "USD", "USD", "EUR", "EUR", "EUR",
                                 "JPY", "JPY", "JPY", "GBP", "GBP", "GBP")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 11)) + 
  ggtitle(expression(paste("Foreign stock market index (", italic("FSM"[i]), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# RESPONSE SM ####

g_SIRF_IMP_CT_RESP_SM <- cbind(select(SIRF_USD_IMP_CT, Steps, Upper_6_USD, SM_USD, Lower_6_USD), 
                                  select(SIRF_EUR_IMP_CT, Upper_6_EUR, SM_EUR, Lower_6_EUR),
                                  select(SIRF_JPY_IMP_CT, Upper_6_JPY, SM_JPY, Lower_6_JPY),
                                  select(SIRF_GBP_IMP_CT, Upper_6_GBP, SM_GBP, Lower_6_GBP))

g1_SIRF_IMP_CT_RESP_SM <-
  ggplot(g_SIRF_IMP_CT_RESP_SM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_6_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = SM_USD, color = "red"), size = 1) +
  geom_line(aes(y = Lower_6_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_6_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = SM_EUR, color = "orange"), size = 1) +
  geom_line(aes(y = Lower_6_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = Upper_6_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = SM_JPY, color = "green3"), size = 1) +
  geom_line(aes(y = Lower_6_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = Upper_6_GBP, color = "blue"), linetype = "dashed") +
  geom_line(aes(y = SM_GBP, color = "blue"), size = 1) +
  geom_line(aes(y = Lower_6_GBP, color = "blue"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_6_USD, ymax = Upper_6_USD), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_6_EUR, ymax = Upper_6_EUR), fill = "orange", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_6_JPY, ymax = Upper_6_JPY), fill = "green3", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_6_GBP, ymax = Upper_6_GBP), fill = "blue", alpha = 1/30) +
  scale_colour_manual("", values = c("red", "red", "red", "orange", "orange", "orange",
                                     "green3", "green3", "green3", "blue", "blue", "blue"),
                      breaks = c("red", "red", "red", "orange", "orange", "orange",
                                 "green3", "green3", "green3", "blue", "blue", "blue"),
                      labels = c("USD", "USD", "USD", "EUR", "EUR", "EUR",
                                 "JPY", "JPY", "JPY", "GBP", "GBP", "GBP")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 11)) + 
  ggtitle(expression(paste("Swiss stock market index (", italic("SM"), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# EXTRACT LEGEND ####

gSIRF40_legend <- 
  ggplot(g_SIRF_IMP_CT_RESP_SM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_6_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = SM_USD, color = "red"), size = 1) +
  geom_line(aes(y = Lower_6_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_6_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = SM_EUR, color = "orange"), size = 1) +
  geom_line(aes(y = Lower_6_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = Upper_6_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = SM_JPY, color = "green3"), size = 1) +
  geom_line(aes(y = Lower_6_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = Upper_6_GBP, color = "blue"), linetype = "dashed") +
  geom_line(aes(y = SM_GBP, color = "blue"), size = 1) +
  geom_line(aes(y = Lower_6_GBP, color = "blue"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_6_USD, ymax = Upper_6_USD), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_6_EUR, ymax = Upper_6_EUR), fill = "orange", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_6_JPY, ymax = Upper_6_JPY), fill = "green3", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_6_GBP, ymax = Upper_6_GBP), fill = "blue", alpha = 1/30) +
  scale_colour_manual("", values = c("red", "red", "red", "orange", "orange", "orange",
                                     "green3", "green3", "green3", "blue", "blue", "blue"),
                      breaks = c("red", "red", "red", "orange", "orange", "orange",
                                 "green3", "green3", "green3", "blue", "blue", "blue"),
                      labels = c("USD", "USD", "USD", "EUR", "EUR", "EUR",
                                 "JPY", "JPY", "JPY", "GBP", "GBP", "GBP")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "bottom", legend.direction = "horizontal",
        legend.background = element_blank(),
        legend.margin = margin(t = 0, unit='cm'),
        panel.grid.minor = element_blank(),
        axis.title = element_blank(),
        legend.text = element_text(size = 11),
        plot.title = element_text(hjust = 0.5, size = 11)) + 
  ggtitle(expression(paste("Swiss stock market index (", italic("SM"), ")")))

gSIRF40_legend <- get_legend(gSIRF40_legend)

# MERGE PLOTS ####

gSIRF40_temp1 <- plot_grid(g1_SIRF_IMP_CT_RESP_IRD, g1_SIRF_IMP_CT_RESP_VIX, g1_SIRF_IMP_CT_RESP_LER, ncol = 3, align = "hv")
gSIRF40_temp2 <- plot_grid(NULL, g1_SIRF_IMP_CT_RESP_LFSM, g1_SIRF_IMP_CT_RESP_SM, NULL, ncol = 4, rel_widths = c(0.17,0.33,0.33,0.17))
gSIRF40 <- plot_grid(gSIRF40_temp1, gSIRF40_temp2, ncol = 1)

gSIRF40 <- plot_grid(gSIRF40, gSIRF40_legend, ncol = 1, rel_heights = c(1, 0.05))
print(gSIRF40)
ggsave(filename = "gSIRF40.png", gSIRF40,
       width = 10, height = 5, dpi = 600, units = "in", device='png')

## RESPONSE CT ####
# IMPULSE INTEREST RATE DIFFERENTIAL ####

g_SIRF_RESP_CT_IMP_IRD <- cbind(select(SIRF_USD_IMP_IRDUSDLT, Steps, Upper_3_USD, CT_USD, Lower_3_USD),
                                  select(SIRF_EUR_IMP_IRDEURLT, Upper_3_EUR, CT_EUR, Lower_3_EUR),
                                  select(SIRF_JPY_IMP_IRDJPYLT, Upper_3_JPY, CT_JPY, Lower_3_JPY),
                                  select(SIRF_GBP_IMP_IRDGBPLT, Upper_3_GBP, CT_GBP, Lower_3_GBP))

g1_SIRF_RESP_CT_IMP_IRD <-
  ggplot(g_SIRF_RESP_CT_IMP_IRD, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = CT_USD, color = "red"), size = 1) +
  geom_line(aes(y = Lower_3_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = CT_EUR, color = "orange"), size = 1) +
  geom_line(aes(y = Lower_3_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = CT_JPY, color = "green3"), size = 1) +
  geom_line(aes(y = Lower_3_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_GBP, color = "blue"), linetype = "dashed") +
  geom_line(aes(y = CT_GBP, color = "blue"), size = 1) +
  geom_line(aes(y = Lower_3_GBP, color = "blue"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_USD, ymax = Upper_3_USD), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_EUR, ymax = Upper_3_EUR), fill = "orange", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_JPY, ymax = Upper_3_JPY), fill = "green3", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_GBP, ymax = Upper_3_GBP), fill = "blue", alpha = 1/30) +
  scale_colour_manual("", values = c("red", "red", "red", "orange", "orange", "orange",
                                     "green3", "green3", "green3", "blue", "blue", "blue"),
                      breaks = c("red", "red", "red", "orange", "orange", "orange",
                                 "green3", "green3", "green3", "blue", "blue", "blue"),
                      labels = c("USD", "USD", "USD", "EUR", "EUR", "EUR",
                                 "JPY", "JPY", "JPY", "GBP", "GBP", "GBP")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 11)) + 
  ggtitle(expression(paste("Interest rate differential (", italic("IRD"[i]), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# IMPULSE VIX ####

g_SIRF_RESP_CT_IMP_VIX <- cbind(select(SIRF_USD_IMP_VIX, Steps, Upper_3_USD, CT_USD, Lower_3_USD), 
                                   select(SIRF_EUR_IMP_VIX, Upper_3_EUR, CT_EUR, Lower_3_EUR),
                                   select(SIRF_JPY_IMP_VIX, Upper_3_JPY, CT_JPY, Lower_3_JPY),
                                   select(SIRF_GBP_IMP_VIX, Upper_3_GBP, CT_GBP, Lower_3_GBP))

g1_SIRF_RESP_CT_IMP_VIX <-
  ggplot(g_SIRF_RESP_CT_IMP_VIX, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = CT_USD, color = "red"), size = 1) +
  geom_line(aes(y = Lower_3_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = CT_EUR, color = "orange"), size = 1) +
  geom_line(aes(y = Lower_3_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = CT_JPY, color = "green3"), size = 1) +
  geom_line(aes(y = Lower_3_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_GBP, color = "blue"), linetype = "dashed") +
  geom_line(aes(y = CT_GBP, color = "blue"), size = 1) +
  geom_line(aes(y = Lower_3_GBP, color = "blue"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_USD, ymax = Upper_3_USD), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_EUR, ymax = Upper_3_EUR), fill = "orange", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_JPY, ymax = Upper_3_JPY), fill = "green3", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_GBP, ymax = Upper_3_GBP), fill = "blue", alpha = 1/30) +
  scale_colour_manual("", values = c("red", "red", "red", "orange", "orange", "orange",
                                     "green3", "green3", "green3", "blue", "blue", "blue"),
                      breaks = c("red", "red", "red", "orange", "orange", "orange",
                                 "green3", "green3", "green3", "blue", "blue", "blue"),
                      labels = c("USD", "USD", "USD", "EUR", "EUR", "EUR",
                                 "JPY", "JPY", "JPY", "GBP", "GBP", "GBP")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 11)) + 
  ggtitle(expression(paste("Market sentiment (", italic("VIX"), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# IMPULSE LER ####

g_SIRF_RESP_CT_IMP_LER <- cbind(select(SIRF_USD_IMP_USDCHF, Steps, Upper_3_USD, CT_USD, Lower_3_USD),
                                  select(SIRF_EUR_IMP_EURCHF, Upper_3_EUR, CT_EUR, Lower_3_EUR),
                                  select(SIRF_JPY_IMP_JPYCHF, Upper_3_JPY, CT_JPY, Lower_3_JPY),
                                  select(SIRF_GBP_IMP_GBPCHF, Upper_3_GBP, CT_GBP, Lower_3_GBP))

g1_SIRF_RESP_CT_IMP_LER <-
  ggplot(g_SIRF_RESP_CT_IMP_LER, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = CT_USD, color = "red"), size = 1) +
  geom_line(aes(y = Lower_3_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = CT_EUR, color = "orange"), size = 1) +
  geom_line(aes(y = Lower_3_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = CT_JPY, color = "green3"), size = 1) +
  geom_line(aes(y = Lower_3_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_GBP, color = "blue"), linetype = "dashed") +
  geom_line(aes(y = CT_GBP, color = "blue"), size = 1) +
  geom_line(aes(y = Lower_3_GBP, color = "blue"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_USD, ymax = Upper_3_USD), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_EUR, ymax = Upper_3_EUR), fill = "orange", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_JPY, ymax = Upper_3_JPY), fill = "green3", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_GBP, ymax = Upper_3_GBP), fill = "blue", alpha = 1/30) +
  scale_colour_manual("", values = c("red", "red", "red", "orange", "orange", "orange",
                                     "green3", "green3", "green3", "blue", "blue", "blue"),
                      breaks = c("red", "red", "red", "orange", "orange", "orange",
                                 "green3", "green3", "green3", "blue", "blue", "blue"),
                      labels = c("USD", "USD", "USD", "EUR", "EUR", "EUR",
                                 "JPY", "JPY", "JPY", "GBP", "GBP", "GBP")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 11)) + 
  ggtitle(expression(paste("Exchange rate (", italic("ER"[i]), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# IMPULSE LFSM ####

g_SIRF_RESP_CT_IMP_LFSM <- cbind(select(SIRF_USD_IMP_SMUSD, Steps, Upper_3_USD, CT_USD, Lower_3_USD),
                                   select(SIRF_EUR_IMP_SMEUR, Upper_3_EUR, CT_EUR, Lower_3_EUR),
                                   select(SIRF_JPY_IMP_SMJPY, Upper_3_JPY, CT_JPY, Lower_3_JPY),
                                   select(SIRF_GBP_IMP_SMGBP, Upper_3_GBP, CT_GBP, Lower_3_GBP))

g1_SIRF_RESP_CT_IMP_LFSM <-
  ggplot(g_SIRF_RESP_CT_IMP_LFSM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = CT_USD, color = "red"), size = 1) +
  geom_line(aes(y = Lower_3_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = CT_EUR, color = "orange"), size = 1) +
  geom_line(aes(y = Lower_3_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = CT_JPY, color = "green3"), size = 1) +
  geom_line(aes(y = Lower_3_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_GBP, color = "blue"), linetype = "dashed") +
  geom_line(aes(y = CT_GBP, color = "blue"), size = 1) +
  geom_line(aes(y = Lower_3_GBP, color = "blue"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_USD, ymax = Upper_3_USD), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_EUR, ymax = Upper_3_EUR), fill = "orange", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_JPY, ymax = Upper_3_JPY), fill = "green3", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_GBP, ymax = Upper_3_GBP), fill = "blue", alpha = 1/30) +
  scale_colour_manual("", values = c("red", "red", "red", "orange", "orange", "orange",
                                     "green3", "green3", "green3", "blue", "blue", "blue"),
                      breaks = c("red", "red", "red", "orange", "orange", "orange",
                                 "green3", "green3", "green3", "blue", "blue", "blue"),
                      labels = c("USD", "USD", "USD", "EUR", "EUR", "EUR",
                                 "JPY", "JPY", "JPY", "GBP", "GBP", "GBP")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 11)) + 
  ggtitle(expression(paste("Foreign stock market index (", italic("FSM"[i]), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# IMPULSE SM ####

g_SIRF_RESP_CT_IMP_SM <- cbind(select(SIRF_USD_IMP_SM, Steps, Upper_3_USD, CT_USD, Lower_3_USD), 
                                  select(SIRF_EUR_IMP_SM, Upper_3_EUR, CT_EUR, Lower_3_EUR),
                                  select(SIRF_JPY_IMP_SM, Upper_3_JPY, CT_JPY, Lower_3_JPY),
                                  select(SIRF_GBP_IMP_SM, Upper_3_GBP, CT_GBP, Lower_3_GBP))

g1_SIRF_RESP_CT_IMP_SM <-
  ggplot(g_SIRF_RESP_CT_IMP_SM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = CT_USD, color = "red"), size = 1) +
  geom_line(aes(y = Lower_3_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = CT_EUR, color = "orange"), size = 1) +
  geom_line(aes(y = Lower_3_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = CT_JPY, color = "green3"), size = 1) +
  geom_line(aes(y = Lower_3_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_GBP, color = "blue"), linetype = "dashed") +
  geom_line(aes(y = CT_GBP, color = "blue"), size = 1) +
  geom_line(aes(y = Lower_3_GBP, color = "blue"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_USD, ymax = Upper_3_USD), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_EUR, ymax = Upper_3_EUR), fill = "orange", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_JPY, ymax = Upper_3_JPY), fill = "green3", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_GBP, ymax = Upper_3_GBP), fill = "blue", alpha = 1/30) +
  scale_colour_manual("", values = c("red", "red", "red", "orange", "orange", "orange",
                                     "green3", "green3", "green3", "blue", "blue", "blue"),
                      breaks = c("red", "red", "red", "orange", "orange", "orange",
                                 "green3", "green3", "green3", "blue", "blue", "blue"),
                      labels = c("USD", "USD", "USD", "EUR", "EUR", "EUR",
                                 "JPY", "JPY", "JPY", "GBP", "GBP", "GBP")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 11)) + 
  ggtitle(expression(paste("Swiss stock market index (", italic("SM"), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# EXTRACT LEGEND ####

gSIRF40_RESP40_legend <- 
  ggplot(g_SIRF_IMP_CT_RESP_SM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_6_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = SM_USD, color = "red"), size = 1) +
  geom_line(aes(y = Lower_6_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_6_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = SM_EUR, color = "orange"), size = 1) +
  geom_line(aes(y = Lower_6_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = Upper_6_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = SM_JPY, color = "green3"), size = 1) +
  geom_line(aes(y = Lower_6_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = Upper_6_GBP, color = "blue"), linetype = "dashed") +
  geom_line(aes(y = SM_GBP, color = "blue"), size = 1) +
  geom_line(aes(y = Lower_6_GBP, color = "blue"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_6_USD, ymax = Upper_6_USD), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_6_EUR, ymax = Upper_6_EUR), fill = "orange", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_6_JPY, ymax = Upper_6_JPY), fill = "green3", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_6_GBP, ymax = Upper_6_GBP), fill = "blue", alpha = 1/30) +
  scale_colour_manual("", values = c("red", "red", "red", "orange", "orange", "orange",
                                     "green3", "green3", "green3", "blue", "blue", "blue"),
                      breaks = c("red", "red", "red", "orange", "orange", "orange",
                                 "green3", "green3", "green3", "blue", "blue", "blue"),
                      labels = c("USD", "USD", "USD", "EUR", "EUR", "EUR",
                                 "JPY", "JPY", "JPY", "GBP", "GBP", "GBP")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "bottom", legend.direction = "horizontal",
        legend.background = element_blank(),
        legend.margin = margin(t = 0, unit='cm'),
        panel.grid.minor = element_blank(),
        axis.title = element_blank(),
        legend.text = element_text(size = 11),
        plot.title = element_text(hjust = 0.5, size = 11)) + 
  ggtitle(expression(paste("Swiss stock market index (", italic("SM"), ")")))

gSIRF40_RESP40_legend <- get_legend(gSIRF40_RESP40_legend)

# MERGE PLOTS ####

gSIRF40_RESP40_temp1 <- plot_grid(g1_SIRF_RESP_CT_IMP_IRD, g1_SIRF_RESP_CT_IMP_VIX, g1_SIRF_RESP_CT_IMP_LER, ncol = 3, align = "hv")
gSIRF40_RESP40_temp2 <- plot_grid(NULL, g1_SIRF_RESP_CT_IMP_LFSM, g1_SIRF_RESP_CT_IMP_SM, NULL, ncol = 4, rel_widths = c(0.17,0.33,0.33,0.17))
gSIRF40_RESP40 <- plot_grid(gSIRF40_RESP40_temp1, gSIRF40_RESP40_temp2, ncol = 1)

gSIRF40_RESP40 <- plot_grid(gSIRF40_RESP40, gSIRF40_RESP40_legend, ncol = 1, rel_heights = c(1, 0.05))
print(gSIRF40_RESP40)
ggsave(filename = "gSIRF40_RESP40.png", gSIRF40_RESP40,
       width = 10, height = 5, dpi = 600, units = "in", device='png')
