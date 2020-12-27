library(dplyr)
library(readxl)
library(ggplot2)
library(cowplot)

#### SFEVD - USD ####

SFEVD_USD_df <- read_excel("STATA - FINAL - LEVEL (LF)/FEVDS.xlsx", sheet = "USD")

IRDUSDSPOT_seq <- seq(from = 12, by = 8, length.out = 5)
SFEVD_USD_IRDUSDSPOT <- SFEVD_USD_df[c(IRDUSDSPOT_seq),c(3, 6, 9, 12, 15, 18)]
Steps <- seq(from = 8, to = 40, by = 8)
colnames(SFEVD_USD_IRDUSDSPOT) <- c("IRDUSDSPOT", "VIX", "CT", "USDCHF", "SMUSD", "SM")
SFEVD_USD_IRDUSDSPOT <- cbind(Steps, SFEVD_USD_IRDUSDSPOT)
SFEVD_USD_IRDUSDSPOT <- sapply(SFEVD_USD_IRDUSDSPOT,as.numeric) %>%
  as.data.frame()

VIX_seq <- seq(from = 59, by = 8, length.out = 5)
SFEVD_USD_VIX <- SFEVD_USD_df[c(VIX_seq),c(3, 6, 9, 12, 15, 18)]
Steps <- seq(from = 8, to = 40, by = 8)
colnames(SFEVD_USD_VIX) <- c("IRDUSDSPOT", "VIX", "CT", "USDCHF", "SMUSD", "SM")
SFEVD_USD_VIX <- cbind(Steps, SFEVD_USD_VIX)
SFEVD_USD_VIX <- sapply(SFEVD_USD_VIX,as.numeric) %>%
  as.data.frame()

CT_seq <- seq(from = 106, by = 8, length.out = 5)
SFEVD_USD_CT <- SFEVD_USD_df[c(CT_seq),c(3, 6, 9, 12, 15, 18)]
Steps <- seq(from = 8, to = 40, by = 8)
colnames(SFEVD_USD_CT) <- c("IRDUSDSPOT", "VIX", "CT", "USDCHF", "SMUSD", "SM")
SFEVD_USD_CT <- cbind(Steps, SFEVD_USD_CT)
SFEVD_USD_CT <- sapply(SFEVD_USD_CT,as.numeric) %>%
  as.data.frame()

USDCHF_seq <- seq(from = (138+15), by = 8, length.out = 5)
SFEVD_USD_USDCHF <- SFEVD_USD_df[c(USDCHF_seq),c(3, 6, 9, 12, 15, 18)]
Steps <- seq(from = 8, to = 40, by = 8)
colnames(SFEVD_USD_USDCHF) <- c("IRDUSDSPOT", "VIX", "CT", "USDCHF", "SMUSD", "SM")
SFEVD_USD_USDCHF <- cbind(Steps, SFEVD_USD_USDCHF)
SFEVD_USD_USDCHF <- sapply(SFEVD_USD_USDCHF,as.numeric) %>%
  as.data.frame()

SMUSD_seq <- seq(from = (185+15), by = 8, length.out = 5)
SFEVD_USD_SMUSD <- SFEVD_USD_df[c(SMUSD_seq),c(3, 6, 9, 12, 15, 18)]
Steps <- seq(from = 8, to = 40, by = 8)
colnames(SFEVD_USD_SMUSD) <- c("IRDUSDSPOT", "VIX", "CT", "USDCHF", "SMUSD", "SM")
SFEVD_USD_SMUSD <- cbind(Steps, SFEVD_USD_SMUSD)
SFEVD_USD_SMUSD <- sapply(SFEVD_USD_SMUSD,as.numeric) %>%
  as.data.frame()

SM_seq <- seq(from = (232+15), by = 8, length.out = 5)
SFEVD_USD_SM <- SFEVD_USD_df[c(SM_seq),c(3, 6, 9, 12, 15, 18)]
Steps <- seq(from = 8, to = 40, by = 8)
colnames(SFEVD_USD_SM) <- c("IRDUSDSPOT", "VIX", "CT", "USDCHF", "SMUSD", "SM")
SFEVD_USD_SM <- cbind(Steps, SFEVD_USD_SM)
SFEVD_USD_SM <- sapply(SFEVD_USD_SM,as.numeric) %>%
  as.data.frame()

SFEVD_USD_IMP_IRDUSDSPOT <- cbind(select(SFEVD_USD_IRDUSDSPOT, Steps, IRDUSDSPOT),
                                  select(SFEVD_USD_VIX, IRDUSDSPOT),
                                  select(SFEVD_USD_CT, IRDUSDSPOT),
                                  select(SFEVD_USD_USDCHF, IRDUSDSPOT),
                                  select(SFEVD_USD_SMUSD, IRDUSDSPOT),
                                  select(SFEVD_USD_SM, IRDUSDSPOT))
col_names <- c("Steps", "IRDUSDSPOT", "VIX", "CT", "USDCHF", "SMUSD", "SM")
colnames(SFEVD_USD_IMP_IRDUSDSPOT) <- col_names

#SFEVD_USD_IMP_IRDUSDSPOT$sum <- SFEVD_USD_IMP_IRDUSDSPOT$IRDUSDSPOT+SFEVD_USD_IMP_IRDUSDSPOT$VIX+SFEVD_USD_IMP_IRDUSDSPOT$CT+
#  SFEVD_USD_IMP_IRDUSDSPOT$USDCHF+SFEVD_USD_IMP_IRDUSDSPOT$SMUSD+SFEVD_USD_IMP_IRDUSDSPOT$SM

SFEVD_USD_IMP_VIX <- cbind(select(SFEVD_USD_IRDUSDSPOT, Steps, VIX),
                                  select(SFEVD_USD_VIX, VIX),
                                  select(SFEVD_USD_CT, VIX),
                                  select(SFEVD_USD_USDCHF, VIX),
                                  select(SFEVD_USD_SMUSD, VIX),
                                  select(SFEVD_USD_SM, VIX))
colnames(SFEVD_USD_IMP_VIX) <- col_names

SFEVD_USD_IMP_CT <- cbind(select(SFEVD_USD_IRDUSDSPOT, Steps, CT),
                           select(SFEVD_USD_VIX, CT),
                           select(SFEVD_USD_CT, CT),
                           select(SFEVD_USD_USDCHF, CT),
                           select(SFEVD_USD_SMUSD, CT),
                           select(SFEVD_USD_SM, CT))
colnames(SFEVD_USD_IMP_CT) <- col_names

SFEVD_USD_IMP_USDCHF <- cbind(select(SFEVD_USD_IRDUSDSPOT, Steps, USDCHF),
                          select(SFEVD_USD_VIX, USDCHF),
                          select(SFEVD_USD_CT, USDCHF),
                          select(SFEVD_USD_USDCHF, USDCHF),
                          select(SFEVD_USD_SMUSD, USDCHF),
                          select(SFEVD_USD_SM, USDCHF))
colnames(SFEVD_USD_IMP_USDCHF) <- col_names

SFEVD_USD_IMP_SMUSD <- cbind(select(SFEVD_USD_IRDUSDSPOT, Steps, SMUSD),
                              select(SFEVD_USD_VIX, SMUSD),
                              select(SFEVD_USD_CT, SMUSD),
                              select(SFEVD_USD_USDCHF, SMUSD),
                              select(SFEVD_USD_SMUSD, SMUSD),
                              select(SFEVD_USD_SM, SMUSD))
colnames(SFEVD_USD_IMP_SMUSD) <- col_names

SFEVD_USD_RESP_CT <- cbind(select(SFEVD_USD_CT, IRDUSDSPOT),
                           select(SFEVD_USD_CT, VIX),
                           select(SFEVD_USD_CT, CT),
                           select(SFEVD_USD_CT, USDCHF),
                           select(SFEVD_USD_CT, SMUSD),
                           select(SFEVD_USD_CT, SM))

SFEVD_USD <- cbind(SFEVD_USD_IMP_CT, SFEVD_USD_RESP_CT[-3])

#### SFEVD - EUR ####

SFEVD_EUR_df <- read_excel("STATA - FINAL - LEVEL (LF)/FEVDS.xlsx", sheet = "EUR")

IRDEURSPOT_seq <- seq(from = 12, by = 8, length.out = 5)
SFEVD_EUR_IRDEURSPOT <- SFEVD_EUR_df[c(IRDEURSPOT_seq),c(3, 6, 9, 12, 15, 18)]
Steps <- seq(from = 8, to = 40, by = 8)
colnames(SFEVD_EUR_IRDEURSPOT) <- c("IRDEURSPOT", "VIX", "CT", "EURCHF", "SMEUR", "SM")
SFEVD_EUR_IRDEURSPOT <- cbind(Steps, SFEVD_EUR_IRDEURSPOT)
SFEVD_EUR_IRDEURSPOT <- sapply(SFEVD_EUR_IRDEURSPOT,as.numeric) %>%
  as.data.frame()

VIX_seq <- seq(from = 59, by = 8, length.out = 5)
SFEVD_EUR_VIX <- SFEVD_EUR_df[c(VIX_seq),c(3, 6, 9, 12, 15, 18)]
Steps <- seq(from = 8, to = 40, by = 8)
colnames(SFEVD_EUR_VIX) <- c("IRDEURSPOT", "VIX", "CT", "EURCHF", "SMEUR", "SM")
SFEVD_EUR_VIX <- cbind(Steps, SFEVD_EUR_VIX)
SFEVD_EUR_VIX <- sapply(SFEVD_EUR_VIX,as.numeric) %>%
  as.data.frame()

CT_seq <- seq(from = 106, by = 8, length.out = 5)
SFEVD_EUR_CT <- SFEVD_EUR_df[c(CT_seq),c(3, 6, 9, 12, 15, 18)]
Steps <- seq(from = 8, to = 40, by = 8)
colnames(SFEVD_EUR_CT) <- c("IRDEURSPOT", "VIX", "CT", "EURCHF", "SMEUR", "SM")
SFEVD_EUR_CT <- cbind(Steps, SFEVD_EUR_CT)
SFEVD_EUR_CT <- sapply(SFEVD_EUR_CT,as.numeric) %>%
  as.data.frame()

EURCHF_seq <- seq(from = (138+15), by = 8, length.out = 5)
SFEVD_EUR_EURCHF <- SFEVD_EUR_df[c(EURCHF_seq),c(3, 6, 9, 12, 15, 18)]
Steps <- seq(from = 8, to = 40, by = 8)
colnames(SFEVD_EUR_EURCHF) <- c("IRDEURSPOT", "VIX", "CT", "EURCHF", "SMEUR", "SM")
SFEVD_EUR_EURCHF <- cbind(Steps, SFEVD_EUR_EURCHF)
SFEVD_EUR_EURCHF <- sapply(SFEVD_EUR_EURCHF,as.numeric) %>%
  as.data.frame()

SMEUR_seq <- seq(from = (185+15), by = 8, length.out = 5)
SFEVD_EUR_SMEUR <- SFEVD_EUR_df[c(SMEUR_seq),c(3, 6, 9, 12, 15, 18)]
Steps <- seq(from = 8, to = 40, by = 8)
colnames(SFEVD_EUR_SMEUR) <- c("IRDEURSPOT", "VIX", "CT", "EURCHF", "SMEUR", "SM")
SFEVD_EUR_SMEUR <- cbind(Steps, SFEVD_EUR_SMEUR)
SFEVD_EUR_SMEUR <- sapply(SFEVD_EUR_SMEUR,as.numeric) %>%
  as.data.frame()

SM_seq <- seq(from = (232+15), by = 8, length.out = 5)
SFEVD_EUR_SM <- SFEVD_EUR_df[c(SM_seq),c(3, 6, 9, 12, 15, 18)]
Steps <- seq(from = 8, to = 40, by = 8)
colnames(SFEVD_EUR_SM) <- c("IRDEURSPOT", "VIX", "CT", "EURCHF", "SMEUR", "SM")
SFEVD_EUR_SM <- cbind(Steps, SFEVD_EUR_SM)
SFEVD_EUR_SM <- sapply(SFEVD_EUR_SM,as.numeric) %>%
  as.data.frame()

SFEVD_EUR_IMP_IRDEURSPOT <- cbind(select(SFEVD_EUR_IRDEURSPOT, Steps, IRDEURSPOT),
                                  select(SFEVD_EUR_VIX, IRDEURSPOT),
                                  select(SFEVD_EUR_CT, IRDEURSPOT),
                                  select(SFEVD_EUR_EURCHF, IRDEURSPOT),
                                  select(SFEVD_EUR_SMEUR, IRDEURSPOT),
                                  select(SFEVD_EUR_SM, IRDEURSPOT))
col_names <- c("Steps", "IRDEURSPOT", "VIX", "CT", "EURCHF", "SMEUR", "SM")
colnames(SFEVD_EUR_IMP_IRDEURSPOT) <- col_names

#SFEVD_EUR_IMP_IRDEURSPOT$sum <- SFEVD_EUR_IMP_IRDEURSPOT$IRDEURSPOT+SFEVD_EUR_IMP_IRDEURSPOT$VIX+SFEVD_EUR_IMP_IRDEURSPOT$CT+
#  SFEVD_EUR_IMP_IRDEURSPOT$EURCHF+SFEVD_EUR_IMP_IRDEURSPOT$SMEUR+SFEVD_EUR_IMP_IRDEURSPOT$SM

SFEVD_EUR_IMP_VIX <- cbind(select(SFEVD_EUR_IRDEURSPOT, Steps, VIX),
                           select(SFEVD_EUR_VIX, VIX),
                           select(SFEVD_EUR_CT, VIX),
                           select(SFEVD_EUR_EURCHF, VIX),
                           select(SFEVD_EUR_SMEUR, VIX),
                           select(SFEVD_EUR_SM, VIX))
colnames(SFEVD_EUR_IMP_VIX) <- col_names

SFEVD_EUR_IMP_CT <- cbind(select(SFEVD_EUR_IRDEURSPOT, Steps, CT),
                          select(SFEVD_EUR_VIX, CT),
                          select(SFEVD_EUR_CT, CT),
                          select(SFEVD_EUR_EURCHF, CT),
                          select(SFEVD_EUR_SMEUR, CT),
                          select(SFEVD_EUR_SM, CT))
colnames(SFEVD_EUR_IMP_CT) <- col_names

SFEVD_EUR_IMP_EURCHF <- cbind(select(SFEVD_EUR_IRDEURSPOT, Steps, EURCHF),
                              select(SFEVD_EUR_VIX, EURCHF),
                              select(SFEVD_EUR_CT, EURCHF),
                              select(SFEVD_EUR_EURCHF, EURCHF),
                              select(SFEVD_EUR_SMEUR, EURCHF),
                              select(SFEVD_EUR_SM, EURCHF))
colnames(SFEVD_EUR_IMP_EURCHF) <- col_names

SFEVD_EUR_IMP_SMEUR <- cbind(select(SFEVD_EUR_IRDEURSPOT, Steps, SMEUR),
                             select(SFEVD_EUR_VIX, SMEUR),
                             select(SFEVD_EUR_CT, SMEUR),
                             select(SFEVD_EUR_EURCHF, SMEUR),
                             select(SFEVD_EUR_SMEUR, SMEUR),
                             select(SFEVD_EUR_SM, SMEUR))
colnames(SFEVD_EUR_IMP_SMEUR) <- col_names

SFEVD_EUR_RESP_CT <- cbind(select(SFEVD_EUR_CT, IRDEURSPOT),
                           select(SFEVD_EUR_CT, VIX),
                           select(SFEVD_EUR_CT, CT),
                           select(SFEVD_EUR_CT, EURCHF),
                           select(SFEVD_EUR_CT, SMEUR),
                           select(SFEVD_EUR_CT, SM))

SFEVD_EUR <- cbind(SFEVD_EUR_IMP_CT, SFEVD_EUR_RESP_CT[-3])

#### SFEVD - JPY ####

SFEVD_JPY_df <- read_excel("STATA - FINAL - LEVEL (LF)/FEVDS.xlsx", sheet = "JPY")

IRDJPYSPOT_seq <- seq(from = 12, by = 8, length.out = 5)
SFEVD_JPY_IRDJPYSPOT <- SFEVD_JPY_df[c(IRDJPYSPOT_seq),c(3, 6, 9, 12, 15, 18)]
Steps <- seq(from = 8, to = 40, by = 8)
colnames(SFEVD_JPY_IRDJPYSPOT) <- c("IRDJPYSPOT", "VIX", "CT", "JPYCHF", "SMJPY", "SM")
SFEVD_JPY_IRDJPYSPOT <- cbind(Steps, SFEVD_JPY_IRDJPYSPOT)
SFEVD_JPY_IRDJPYSPOT <- sapply(SFEVD_JPY_IRDJPYSPOT,as.numeric) %>%
  as.data.frame()

VIX_seq <- seq(from = 59, by = 8, length.out = 5)
SFEVD_JPY_VIX <- SFEVD_JPY_df[c(VIX_seq),c(3, 6, 9, 12, 15, 18)]
Steps <- seq(from = 8, to = 40, by = 8)
colnames(SFEVD_JPY_VIX) <- c("IRDJPYSPOT", "VIX", "CT", "JPYCHF", "SMJPY", "SM")
SFEVD_JPY_VIX <- cbind(Steps, SFEVD_JPY_VIX)
SFEVD_JPY_VIX <- sapply(SFEVD_JPY_VIX,as.numeric) %>%
  as.data.frame()

CT_seq <- seq(from = 106, by = 8, length.out = 5)
SFEVD_JPY_CT <- SFEVD_JPY_df[c(CT_seq),c(3, 6, 9, 12, 15, 18)]
Steps <- seq(from = 8, to = 40, by = 8)
colnames(SFEVD_JPY_CT) <- c("IRDJPYSPOT", "VIX", "CT", "JPYCHF", "SMJPY", "SM")
SFEVD_JPY_CT <- cbind(Steps, SFEVD_JPY_CT)
SFEVD_JPY_CT <- sapply(SFEVD_JPY_CT,as.numeric) %>%
  as.data.frame()

JPYCHF_seq <- seq(from = (138+15), by = 8, length.out = 5)
SFEVD_JPY_JPYCHF <- SFEVD_JPY_df[c(JPYCHF_seq),c(3, 6, 9, 12, 15, 18)]
Steps <- seq(from = 8, to = 40, by = 8)
colnames(SFEVD_JPY_JPYCHF) <- c("IRDJPYSPOT", "VIX", "CT", "JPYCHF", "SMJPY", "SM")
SFEVD_JPY_JPYCHF <- cbind(Steps, SFEVD_JPY_JPYCHF)
SFEVD_JPY_JPYCHF <- sapply(SFEVD_JPY_JPYCHF,as.numeric) %>%
  as.data.frame()

SMJPY_seq <- seq(from = (185+15), by = 8, length.out = 5)
SFEVD_JPY_SMJPY <- SFEVD_JPY_df[c(SMJPY_seq),c(3, 6, 9, 12, 15, 18)]
Steps <- seq(from = 8, to = 40, by = 8)
colnames(SFEVD_JPY_SMJPY) <- c("IRDJPYSPOT", "VIX", "CT", "JPYCHF", "SMJPY", "SM")
SFEVD_JPY_SMJPY <- cbind(Steps, SFEVD_JPY_SMJPY)
SFEVD_JPY_SMJPY <- sapply(SFEVD_JPY_SMJPY,as.numeric) %>%
  as.data.frame()

SM_seq <- seq(from = (232+15), by = 8, length.out = 5)
SFEVD_JPY_SM <- SFEVD_JPY_df[c(SM_seq),c(3, 6, 9, 12, 15, 18)]
Steps <- seq(from = 8, to = 40, by = 8)
colnames(SFEVD_JPY_SM) <- c("IRDJPYSPOT", "VIX", "CT", "JPYCHF", "SMJPY", "SM")
SFEVD_JPY_SM <- cbind(Steps, SFEVD_JPY_SM)
SFEVD_JPY_SM <- sapply(SFEVD_JPY_SM,as.numeric) %>%
  as.data.frame()

SFEVD_JPY_IMP_IRDJPYSPOT <- cbind(select(SFEVD_JPY_IRDJPYSPOT, Steps, IRDJPYSPOT),
                                  select(SFEVD_JPY_VIX, IRDJPYSPOT),
                                  select(SFEVD_JPY_CT, IRDJPYSPOT),
                                  select(SFEVD_JPY_JPYCHF, IRDJPYSPOT),
                                  select(SFEVD_JPY_SMJPY, IRDJPYSPOT),
                                  select(SFEVD_JPY_SM, IRDJPYSPOT))
col_names <- c("Steps", "IRDJPYSPOT", "VIX", "CT", "JPYCHF", "SMJPY", "SM")
colnames(SFEVD_JPY_IMP_IRDJPYSPOT) <- col_names

#SFEVD_JPY_IMP_IRDJPYSPOT$sum <- SFEVD_JPY_IMP_IRDJPYSPOT$IRDJPYSPOT+SFEVD_JPY_IMP_IRDJPYSPOT$VIX+SFEVD_JPY_IMP_IRDJPYSPOT$CT+
#  SFEVD_JPY_IMP_IRDJPYSPOT$JPYCHF+SFEVD_JPY_IMP_IRDJPYSPOT$SMJPY+SFEVD_JPY_IMP_IRDJPYSPOT$SM

SFEVD_JPY_IMP_VIX <- cbind(select(SFEVD_JPY_IRDJPYSPOT, Steps, VIX),
                           select(SFEVD_JPY_VIX, VIX),
                           select(SFEVD_JPY_CT, VIX),
                           select(SFEVD_JPY_JPYCHF, VIX),
                           select(SFEVD_JPY_SMJPY, VIX),
                           select(SFEVD_JPY_SM, VIX))
colnames(SFEVD_JPY_IMP_VIX) <- col_names

SFEVD_JPY_IMP_CT <- cbind(select(SFEVD_JPY_IRDJPYSPOT, Steps, CT),
                          select(SFEVD_JPY_VIX, CT),
                          select(SFEVD_JPY_CT, CT),
                          select(SFEVD_JPY_JPYCHF, CT),
                          select(SFEVD_JPY_SMJPY, CT),
                          select(SFEVD_JPY_SM, CT))
colnames(SFEVD_JPY_IMP_CT) <- col_names

SFEVD_JPY_IMP_JPYCHF <- cbind(select(SFEVD_JPY_IRDJPYSPOT, Steps, JPYCHF),
                              select(SFEVD_JPY_VIX, JPYCHF),
                              select(SFEVD_JPY_CT, JPYCHF),
                              select(SFEVD_JPY_JPYCHF, JPYCHF),
                              select(SFEVD_JPY_SMJPY, JPYCHF),
                              select(SFEVD_JPY_SM, JPYCHF))
colnames(SFEVD_JPY_IMP_JPYCHF) <- col_names

SFEVD_JPY_IMP_SMJPY <- cbind(select(SFEVD_JPY_IRDJPYSPOT, Steps, SMJPY),
                             select(SFEVD_JPY_VIX, SMJPY),
                             select(SFEVD_JPY_CT, SMJPY),
                             select(SFEVD_JPY_JPYCHF, SMJPY),
                             select(SFEVD_JPY_SMJPY, SMJPY),
                             select(SFEVD_JPY_SM, SMJPY))
colnames(SFEVD_JPY_IMP_SMJPY) <- col_names

SFEVD_JPY_RESP_CT <- cbind(select(SFEVD_JPY_CT, IRDJPYSPOT),
                           select(SFEVD_JPY_CT, VIX),
                           select(SFEVD_JPY_CT, CT),
                           select(SFEVD_JPY_CT, JPYCHF),
                           select(SFEVD_JPY_CT, SMJPY),
                           select(SFEVD_JPY_CT, SM))

SFEVD_JPY <- cbind(SFEVD_JPY_IMP_CT, SFEVD_JPY_RESP_CT[-3])

#### SFEVD - GBP ####

SFEVD_GBP_df <- read_excel("STATA - FINAL - LEVEL (LF)/FEVDS.xlsx", sheet = "GBP")

IRDGBPSPOT_seq <- seq(from = 12, by = 8, length.out = 5)
SFEVD_GBP_IRDGBPSPOT <- SFEVD_GBP_df[c(IRDGBPSPOT_seq),c(3, 6, 9, 12, 15, 18)]
Steps <- seq(from = 8, to = 40, by = 8)
colnames(SFEVD_GBP_IRDGBPSPOT) <- c("IRDGBPSPOT", "VIX", "CT", "GBPCHF", "SMGBP", "SM")
SFEVD_GBP_IRDGBPSPOT <- cbind(Steps, SFEVD_GBP_IRDGBPSPOT)
SFEVD_GBP_IRDGBPSPOT <- sapply(SFEVD_GBP_IRDGBPSPOT,as.numeric) %>%
  as.data.frame()

VIX_seq <- seq(from = 59, by = 8, length.out = 5)
SFEVD_GBP_VIX <- SFEVD_GBP_df[c(VIX_seq),c(3, 6, 9, 12, 15, 18)]
Steps <- seq(from = 8, to = 40, by = 8)
colnames(SFEVD_GBP_VIX) <- c("IRDGBPSPOT", "VIX", "CT", "GBPCHF", "SMGBP", "SM")
SFEVD_GBP_VIX <- cbind(Steps, SFEVD_GBP_VIX)
SFEVD_GBP_VIX <- sapply(SFEVD_GBP_VIX,as.numeric) %>%
  as.data.frame()

CT_seq <- seq(from = 106, by = 8, length.out = 5)
SFEVD_GBP_CT <- SFEVD_GBP_df[c(CT_seq),c(3, 6, 9, 12, 15, 18)]
Steps <- seq(from = 8, to = 40, by = 8)
colnames(SFEVD_GBP_CT) <- c("IRDGBPSPOT", "VIX", "CT", "GBPCHF", "SMGBP", "SM")
SFEVD_GBP_CT <- cbind(Steps, SFEVD_GBP_CT)
SFEVD_GBP_CT <- sapply(SFEVD_GBP_CT,as.numeric) %>%
  as.data.frame()

GBPCHF_seq <- seq(from = (138+15), by = 8, length.out = 5)
SFEVD_GBP_GBPCHF <- SFEVD_GBP_df[c(GBPCHF_seq),c(3, 6, 9, 12, 15, 18)]
Steps <- seq(from = 8, to = 40, by = 8)
colnames(SFEVD_GBP_GBPCHF) <- c("IRDGBPSPOT", "VIX", "CT", "GBPCHF", "SMGBP", "SM")
SFEVD_GBP_GBPCHF <- cbind(Steps, SFEVD_GBP_GBPCHF)
SFEVD_GBP_GBPCHF <- sapply(SFEVD_GBP_GBPCHF,as.numeric) %>%
  as.data.frame()

SMGBP_seq <- seq(from = (185+15), by = 8, length.out = 5)
SFEVD_GBP_SMGBP <- SFEVD_GBP_df[c(SMGBP_seq),c(3, 6, 9, 12, 15, 18)]
Steps <- seq(from = 8, to = 40, by = 8)
colnames(SFEVD_GBP_SMGBP) <- c("IRDGBPSPOT", "VIX", "CT", "GBPCHF", "SMGBP", "SM")
SFEVD_GBP_SMGBP <- cbind(Steps, SFEVD_GBP_SMGBP)
SFEVD_GBP_SMGBP <- sapply(SFEVD_GBP_SMGBP,as.numeric) %>%
  as.data.frame()

SM_seq <- seq(from = (232+15), by = 8, length.out = 5)
SFEVD_GBP_SM <- SFEVD_GBP_df[c(SM_seq),c(3, 6, 9, 12, 15, 18)]
Steps <- seq(from = 8, to = 40, by = 8)
colnames(SFEVD_GBP_SM) <- c("IRDGBPSPOT", "VIX", "CT", "GBPCHF", "SMGBP", "SM")
SFEVD_GBP_SM <- cbind(Steps, SFEVD_GBP_SM)
SFEVD_GBP_SM <- sapply(SFEVD_GBP_SM,as.numeric) %>%
  as.data.frame()

SFEVD_GBP_IMP_IRDGBPSPOT <- cbind(select(SFEVD_GBP_IRDGBPSPOT, Steps, IRDGBPSPOT),
                                  select(SFEVD_GBP_VIX, IRDGBPSPOT),
                                  select(SFEVD_GBP_CT, IRDGBPSPOT),
                                  select(SFEVD_GBP_GBPCHF, IRDGBPSPOT),
                                  select(SFEVD_GBP_SMGBP, IRDGBPSPOT),
                                  select(SFEVD_GBP_SM, IRDGBPSPOT))
col_names <- c("Steps", "IRDGBPSPOT", "VIX", "CT", "GBPCHF", "SMGBP", "SM")
colnames(SFEVD_GBP_IMP_IRDGBPSPOT) <- col_names

#SFEVD_GBP_IMP_IRDGBPSPOT$sum <- SFEVD_GBP_IMP_IRDGBPSPOT$IRDGBPSPOT+SFEVD_GBP_IMP_IRDGBPSPOT$VIX+SFEVD_GBP_IMP_IRDGBPSPOT$CT+
#  SFEVD_GBP_IMP_IRDGBPSPOT$GBPCHF+SFEVD_GBP_IMP_IRDGBPSPOT$SMGBP+SFEVD_GBP_IMP_IRDGBPSPOT$SM

SFEVD_GBP_IMP_VIX <- cbind(select(SFEVD_GBP_IRDGBPSPOT, Steps, VIX),
                           select(SFEVD_GBP_VIX, VIX),
                           select(SFEVD_GBP_CT, VIX),
                           select(SFEVD_GBP_GBPCHF, VIX),
                           select(SFEVD_GBP_SMGBP, VIX),
                           select(SFEVD_GBP_SM, VIX))
colnames(SFEVD_GBP_IMP_VIX) <- col_names

SFEVD_GBP_IMP_CT <- cbind(select(SFEVD_GBP_IRDGBPSPOT, Steps, CT),
                          select(SFEVD_GBP_VIX, CT),
                          select(SFEVD_GBP_CT, CT),
                          select(SFEVD_GBP_GBPCHF, CT),
                          select(SFEVD_GBP_SMGBP, CT),
                          select(SFEVD_GBP_SM, CT))
colnames(SFEVD_GBP_IMP_CT) <- col_names

SFEVD_GBP_IMP_GBPCHF <- cbind(select(SFEVD_GBP_IRDGBPSPOT, Steps, GBPCHF),
                              select(SFEVD_GBP_VIX, GBPCHF),
                              select(SFEVD_GBP_CT, GBPCHF),
                              select(SFEVD_GBP_GBPCHF, GBPCHF),
                              select(SFEVD_GBP_SMGBP, GBPCHF),
                              select(SFEVD_GBP_SM, GBPCHF))
colnames(SFEVD_GBP_IMP_GBPCHF) <- col_names

SFEVD_GBP_IMP_SMGBP <- cbind(select(SFEVD_GBP_IRDGBPSPOT, Steps, SMGBP),
                             select(SFEVD_GBP_VIX, SMGBP),
                             select(SFEVD_GBP_CT, SMGBP),
                             select(SFEVD_GBP_GBPCHF, SMGBP),
                             select(SFEVD_GBP_SMGBP, SMGBP),
                             select(SFEVD_GBP_SM, SMGBP))
colnames(SFEVD_GBP_IMP_SMGBP) <- col_names

SFEVD_GBP_RESP_CT <- cbind(select(SFEVD_GBP_CT, IRDGBPSPOT),
                           select(SFEVD_GBP_CT, VIX),
                           select(SFEVD_GBP_CT, CT),
                           select(SFEVD_GBP_CT, GBPCHF),
                           select(SFEVD_GBP_CT, SMGBP),
                           select(SFEVD_GBP_CT, SM))

SFEVD_GBP <- cbind(SFEVD_GBP_IMP_CT, SFEVD_GBP_RESP_CT[-3])

# ALL TOGETHER ####

colnames <- c("Steps", "$IRD_{i}$", "$VIX$", "$CT_{i}$", "$ER_{i}$", "$FSM_{i}$", "$SM$",
              "$IRD_{i}$", "$VIX$", "$ER_{i}$", "$FSM_{i}$", "$SM$")

dflist <- list(SFEVD_USD = SFEVD_USD, SFEVD_EUR = SFEVD_EUR, SFEVD_JPY = SFEVD_JPY, SFEVD_GBP = SFEVD_GBP)

list2env(lapply(dflist, setNames, colnames), .GlobalEnv)

SFEVD_ALL <- rbind(SFEVD_USD, SFEVD_EUR, SFEVD_JPY, SFEVD_GBP)

SFEVD_ALL[] <- lapply(SFEVD_ALL, function(x) if(is.numeric(x)) round(x * 100, 2) else x)

SFEVD_ALL$Steps <- Steps

dput(SFEVD_ALL)
