# DIFFERENT ORDERING (NEW ORDER - NO)

library(dplyr)
library(readxl)
library(ggplot2)
library(cowplot)
library(extrafont)
loadfonts(device = "win")

#### COIRF_NO - USD ####

COIRF_NO_USD <- read_excel("STATA/NEW ER (LOG)/ROBUST 2/IRFS - ROB 2.xlsx", sheet = "COIRF - USD - ROB2")

COIRF_NO_USD_IMP_IRDUSDSPOT <- COIRF_NO_USD[3:44,1:25]
COIRF_NO_USD_IMP_IRDUSDSPOT <- COIRF_NO_USD_IMP_IRDUSDSPOT[-1,-c(1,2,6,10,14,18,22)]
Steps <- seq(from = 0, to = 40)
colnames(COIRF_NO_USD_IMP_IRDUSDSPOT) <- c("IRDUSDSPOT", "Lower_1_USD", "Upper_1_USD", "LVIX_USD", "Lower_2_USD", "Upper_2_USD", "LCTR_USD", "Lower_3_USD", "Upper_3_USD",
                                        "LUSDCHF", "Lower_4_USD", "Upper_4_USD", "LSMUSD_USD", "Lower_5_USD", "Upper_5_USD", "LSM_USD", "Lower_6_USD", "Upper_6_USD")
COIRF_NO_USD_IMP_IRDUSDSPOT <- cbind(Steps, COIRF_NO_USD_IMP_IRDUSDSPOT)
COIRF_NO_USD_IMP_IRDUSDSPOT <- sapply(COIRF_NO_USD_IMP_IRDUSDSPOT,as.numeric) %>%
  as.data.frame()

COIRF_NO_USD_IMP_LVIX <- COIRF_NO_USD[50:91,1:25]
COIRF_NO_USD_IMP_LVIX <- COIRF_NO_USD_IMP_LVIX[-1,-c(1,2,6,10,14,18,22)]
colnames(COIRF_NO_USD_IMP_LVIX) <- c("IRDUSDSPOT", "Lower_1_USD", "Upper_1_USD", "LVIX_USD", "Lower_2_USD", "Upper_2_USD", "LCTR_USD", "Lower_3_USD", "Upper_3_USD",
                                  "LUSDCHF", "Lower_4_USD", "Upper_4_USD", "LSMUSD_USD", "Lower_5_USD", "Upper_5_USD", "LSM_USD", "Lower_6_USD", "Upper_6_USD")
COIRF_NO_USD_IMP_LVIX <- cbind(Steps, COIRF_NO_USD_IMP_LVIX)
COIRF_NO_USD_IMP_LVIX <- sapply(COIRF_NO_USD_IMP_LVIX,as.numeric) %>%
  as.data.frame()

COIRF_NO_USD_IMP_LCTR <- COIRF_NO_USD[97:138,1:25]
COIRF_NO_USD_IMP_LCTR <- COIRF_NO_USD_IMP_LCTR[-1,-c(1,2,6,10,14,18,22)]
colnames(COIRF_NO_USD_IMP_LCTR) <- c("IRDUSDSPOT", "Lower_1_USD", "Upper_1_USD", "LVIX_USD", "Lower_2_USD", "Upper_2_USD", "LCTR_USD", "Lower_3_USD", "Upper_3_USD",
                                  "LUSDCHF", "Lower_4_USD", "Upper_4_USD", "LSMUSD_USD", "Lower_5_USD", "Upper_5_USD", "LSM_USD", "Lower_6_USD", "Upper_6_USD")
COIRF_NO_USD_IMP_LCTR <- cbind(Steps, COIRF_NO_USD_IMP_LCTR)
COIRF_NO_USD_IMP_LCTR <- sapply(COIRF_NO_USD_IMP_LCTR,as.numeric) %>%
  as.data.frame()

COIRF_NO_USD_IMP_LUSDCHF <- COIRF_NO_USD[144:185,1:25]
COIRF_NO_USD_IMP_LUSDCHF <- COIRF_NO_USD_IMP_LUSDCHF[-1,-c(1,2,6,10,14,18,22)]
colnames(COIRF_NO_USD_IMP_LUSDCHF) <- c("IRDUSDSPOT", "Lower_1_USD", "Upper_1_USD", "LVIX_USD", "Lower_2_USD", "Upper_2_USD", "LCTR_USD", "Lower_3_USD", "Upper_3_USD",
                                     "LUSDCHF", "Lower_4_USD", "Upper_4_USD", "LSMUSD_USD", "Lower_5_USD", "Upper_5_USD", "LSM_USD", "Lower_6_USD", "Upper_6_USD")
COIRF_NO_USD_IMP_LUSDCHF <- cbind(Steps, COIRF_NO_USD_IMP_LUSDCHF)
COIRF_NO_USD_IMP_LUSDCHF <- sapply(COIRF_NO_USD_IMP_LUSDCHF,as.numeric) %>%
  as.data.frame()

COIRF_NO_USD_IMP_LSMUSD <- COIRF_NO_USD[191:232,1:25]
COIRF_NO_USD_IMP_LSMUSD <- COIRF_NO_USD_IMP_LSMUSD[-1,-c(1,2,6,10,14,18,22)]
colnames(COIRF_NO_USD_IMP_LSMUSD) <- c("IRDUSDSPOT", "Lower_1_USD", "Upper_1_USD", "LVIX_USD", "Lower_2_USD", "Upper_2_USD", "LCTR_USD", "Lower_3_USD", "Upper_3_USD",
                                    "LUSDCHF", "Lower_4_USD", "Upper_4_USD", "LSMUSD_USD", "Lower_5_USD", "Upper_5_USD", "LSM_USD", "Lower_6_USD", "Upper_6_USD")
COIRF_NO_USD_IMP_LSMUSD <- cbind(Steps, COIRF_NO_USD_IMP_LSMUSD)
COIRF_NO_USD_IMP_LSMUSD <- sapply(COIRF_NO_USD_IMP_LSMUSD,as.numeric) %>%
  as.data.frame()

COIRF_NO_USD_IMP_LSM <- COIRF_NO_USD[238:279,1:25]
COIRF_NO_USD_IMP_LSM <- COIRF_NO_USD_IMP_LSM[-1,-c(1,2,6,10,14,18,22)]
colnames(COIRF_NO_USD_IMP_LSM) <- c("IRDUSDSPOT", "Lower_1_USD", "Upper_1_USD", "LVIX_USD", "Lower_2_USD", "Upper_2_USD", "LCTR_USD", "Lower_3_USD", "Upper_3_USD",
                                 "LUSDCHF", "Lower_4_USD", "Upper_4_USD", "LSMUSD_USD", "Lower_5_USD", "Upper_5_USD", "LSM_USD", "Lower_6_USD", "Upper_6_USD")
COIRF_NO_USD_IMP_LSM <- cbind(Steps, COIRF_NO_USD_IMP_LSM)
COIRF_NO_USD_IMP_LSM <- sapply(COIRF_NO_USD_IMP_LSM,as.numeric) %>%
  as.data.frame()

#### COIRF_NO - EUR ####

COIRF_NO_EUR <- read_excel("STATA/NEW ER (LOG)/ROBUST 2/IRFS - ROB 2.xlsx", sheet = "COIRF - EUR - ROB2")

COIRF_NO_EUR_IMP_IRDEURSPOT <- COIRF_NO_EUR[3:44,1:25]
COIRF_NO_EUR_IMP_IRDEURSPOT <- COIRF_NO_EUR_IMP_IRDEURSPOT[-1,-c(1,2,6,10,14,18,22)]
Steps <- seq(from = 0, to = 40)
colnames(COIRF_NO_EUR_IMP_IRDEURSPOT) <- c("IRDEURSPOT", "Lower_1_EUR", "Upper_1_EUR", "LVIX_EUR", "Lower_2_EUR", "Upper_2_EUR", "LCTR_EUR", "Lower_3_EUR", "Upper_3_EUR",
                                        "LEURCHF", "Lower_4_EUR", "Upper_4_EUR", "LSMEUR_EUR", "Lower_5_EUR", "Upper_5_EUR", "LSM_EUR", "Lower_6_EUR", "Upper_6_EUR")
COIRF_NO_EUR_IMP_IRDEURSPOT <- cbind(Steps, COIRF_NO_EUR_IMP_IRDEURSPOT)
COIRF_NO_EUR_IMP_IRDEURSPOT <- sapply(COIRF_NO_EUR_IMP_IRDEURSPOT,as.numeric) %>%
  as.data.frame()

COIRF_NO_EUR_IMP_LVIX <- COIRF_NO_EUR[50:91,1:25]
COIRF_NO_EUR_IMP_LVIX <- COIRF_NO_EUR_IMP_LVIX[-1,-c(1,2,6,10,14,18,22)]
colnames(COIRF_NO_EUR_IMP_LVIX) <- c("IRDEURSPOT", "Lower_1_EUR", "Upper_1_EUR", "LVIX_EUR", "Lower_2_EUR", "Upper_2_EUR", "LCTR_EUR", "Lower_3_EUR", "Upper_3_EUR",
                                  "LEURCHF", "Lower_4_EUR", "Upper_4_EUR", "LSMEUR_EUR", "Lower_5_EUR", "Upper_5_EUR", "LSM_EUR", "Lower_6_EUR", "Upper_6_EUR")
COIRF_NO_EUR_IMP_LVIX <- cbind(Steps, COIRF_NO_EUR_IMP_LVIX)
COIRF_NO_EUR_IMP_LVIX <- sapply(COIRF_NO_EUR_IMP_LVIX,as.numeric) %>%
  as.data.frame()

COIRF_NO_EUR_IMP_LCTR <- COIRF_NO_EUR[97:138,1:25]
COIRF_NO_EUR_IMP_LCTR <- COIRF_NO_EUR_IMP_LCTR[-1,-c(1,2,6,10,14,18,22)]
colnames(COIRF_NO_EUR_IMP_LCTR) <- c("IRDEURSPOT", "Lower_1_EUR", "Upper_1_EUR", "LVIX_EUR", "Lower_2_EUR", "Upper_2_EUR", "LCTR_EUR", "Lower_3_EUR", "Upper_3_EUR",
                                  "LEURCHF", "Lower_4_EUR", "Upper_4_EUR", "LSMEUR_EUR", "Lower_5_EUR", "Upper_5_EUR", "LSM_EUR", "Lower_6_EUR", "Upper_6_EUR")
COIRF_NO_EUR_IMP_LCTR <- cbind(Steps, COIRF_NO_EUR_IMP_LCTR)
COIRF_NO_EUR_IMP_LCTR <- sapply(COIRF_NO_EUR_IMP_LCTR,as.numeric) %>%
  as.data.frame()

COIRF_NO_EUR_IMP_LEURCHF <- COIRF_NO_EUR[144:185,1:25]
COIRF_NO_EUR_IMP_LEURCHF <- COIRF_NO_EUR_IMP_LEURCHF[-1,-c(1,2,6,10,14,18,22)]
colnames(COIRF_NO_EUR_IMP_LEURCHF) <- c("IRDEURSPOT", "Lower_1_EUR", "Upper_1_EUR", "LVIX_EUR", "Lower_2_EUR", "Upper_2_EUR", "LCTR_EUR", "Lower_3_EUR", "Upper_3_EUR",
                                     "LEURCHF", "Lower_4_EUR", "Upper_4_EUR", "LSMEUR_EUR", "Lower_5_EUR", "Upper_5_EUR", "LSM_EUR", "Lower_6_EUR", "Upper_6_EUR")
COIRF_NO_EUR_IMP_LEURCHF <- cbind(Steps, COIRF_NO_EUR_IMP_LEURCHF)
COIRF_NO_EUR_IMP_LEURCHF <- sapply(COIRF_NO_EUR_IMP_LEURCHF,as.numeric) %>%
  as.data.frame()

COIRF_NO_EUR_IMP_LSMEUR <- COIRF_NO_EUR[191:232,1:25]
COIRF_NO_EUR_IMP_LSMEUR <- COIRF_NO_EUR_IMP_LSMEUR[-1,-c(1,2,6,10,14,18,22)]
colnames(COIRF_NO_EUR_IMP_LSMEUR) <- c("IRDEURSPOT", "Lower_1_EUR", "Upper_1_EUR", "LVIX_EUR", "Lower_2_EUR", "Upper_2_EUR", "LCTR_EUR", "Lower_3_EUR", "Upper_3_EUR",
                                    "LEURCHF", "Lower_4_EUR", "Upper_4_EUR", "LSMEUR_EUR", "Lower_5_EUR", "Upper_5_EUR", "LSM_EUR", "Lower_6_EUR", "Upper_6_EUR")
COIRF_NO_EUR_IMP_LSMEUR <- cbind(Steps, COIRF_NO_EUR_IMP_LSMEUR)
COIRF_NO_EUR_IMP_LSMEUR <- sapply(COIRF_NO_EUR_IMP_LSMEUR,as.numeric) %>%
  as.data.frame()

COIRF_NO_EUR_IMP_LSM <- COIRF_NO_EUR[238:279,1:25]
COIRF_NO_EUR_IMP_LSM <- COIRF_NO_EUR_IMP_LSM[-1,-c(1,2,6,10,14,18,22)]
colnames(COIRF_NO_EUR_IMP_LSM) <- c("IRDEURSPOT", "Lower_1_EUR", "Upper_1_EUR", "LVIX_EUR", "Lower_2_EUR", "Upper_2_EUR", "LCTR_EUR", "Lower_3_EUR", "Upper_3_EUR",
                                 "LEURCHF", "Lower_4_EUR", "Upper_4_EUR", "LSMEUR_EUR", "Lower_5_EUR", "Upper_5_EUR", "LSM_EUR", "Lower_6_EUR", "Upper_6_EUR")
COIRF_NO_EUR_IMP_LSM <- cbind(Steps, COIRF_NO_EUR_IMP_LSM)
COIRF_NO_EUR_IMP_LSM <- sapply(COIRF_NO_EUR_IMP_LSM,as.numeric) %>%
  as.data.frame()

#### COIRF_NO - JPY ####

COIRF_NO_JPY <- read_excel("STATA/NEW ER (LOG)/ROBUST 2/IRFS - ROB 2.xlsx", sheet = "COIRF - JPY - ROB2")

COIRF_NO_JPY_IMP_IRDJPYSPOT <- COIRF_NO_JPY[3:44,1:25]
COIRF_NO_JPY_IMP_IRDJPYSPOT <- COIRF_NO_JPY_IMP_IRDJPYSPOT[-1,-c(1,2,6,10,14,18,22)]
Steps <- seq(from = 0, to = 40)
colnames(COIRF_NO_JPY_IMP_IRDJPYSPOT) <- c("IRDJPYSPOT", "Lower_1_JPY", "Upper_1_JPY", "LVIX_JPY", "Lower_2_JPY", "Upper_2_JPY", "LCTR_JPY", "Lower_3_JPY", "Upper_3_JPY",
                                        "LJPYCHF", "Lower_4_JPY", "Upper_4_JPY", "LSMJPY_JPY", "Lower_5_JPY", "Upper_5_JPY", "LSM_JPY", "Lower_6_JPY", "Upper_6_JPY")
COIRF_NO_JPY_IMP_IRDJPYSPOT <- cbind(Steps, COIRF_NO_JPY_IMP_IRDJPYSPOT)
COIRF_NO_JPY_IMP_IRDJPYSPOT <- sapply(COIRF_NO_JPY_IMP_IRDJPYSPOT,as.numeric) %>%
  as.data.frame()

COIRF_NO_JPY_IMP_LVIX <- COIRF_NO_JPY[50:91,1:25]
COIRF_NO_JPY_IMP_LVIX <- COIRF_NO_JPY_IMP_LVIX[-1,-c(1,2,6,10,14,18,22)]
colnames(COIRF_NO_JPY_IMP_LVIX) <- c("IRDJPYSPOT", "Lower_1_JPY", "Upper_1_JPY", "LVIX_JPY", "Lower_2_JPY", "Upper_2_JPY", "LCTR_JPY", "Lower_3_JPY", "Upper_3_JPY",
                                  "LJPYCHF", "Lower_4_JPY", "Upper_4_JPY", "LSMJPY_JPY", "Lower_5_JPY", "Upper_5_JPY", "LSM_JPY", "Lower_6_JPY", "Upper_6_JPY")
COIRF_NO_JPY_IMP_LVIX <- cbind(Steps, COIRF_NO_JPY_IMP_LVIX)
COIRF_NO_JPY_IMP_LVIX <- sapply(COIRF_NO_JPY_IMP_LVIX,as.numeric) %>%
  as.data.frame()

COIRF_NO_JPY_IMP_LCTR <- COIRF_NO_JPY[97:138,1:25]
COIRF_NO_JPY_IMP_LCTR <- COIRF_NO_JPY_IMP_LCTR[-1,-c(1,2,6,10,14,18,22)]
colnames(COIRF_NO_JPY_IMP_LCTR) <- c("IRDJPYSPOT", "Lower_1_JPY", "Upper_1_JPY", "LVIX_JPY", "Lower_2_JPY", "Upper_2_JPY", "LCTR_JPY", "Lower_3_JPY", "Upper_3_JPY",
                                  "LJPYCHF", "Lower_4_JPY", "Upper_4_JPY", "LSMJPY_JPY", "Lower_5_JPY", "Upper_5_JPY", "LSM_JPY", "Lower_6_JPY", "Upper_6_JPY")
COIRF_NO_JPY_IMP_LCTR <- cbind(Steps, COIRF_NO_JPY_IMP_LCTR)
COIRF_NO_JPY_IMP_LCTR <- sapply(COIRF_NO_JPY_IMP_LCTR,as.numeric) %>%
  as.data.frame()

COIRF_NO_JPY_IMP_LJPYCHF <- COIRF_NO_JPY[144:185,1:25]
COIRF_NO_JPY_IMP_LJPYCHF <- COIRF_NO_JPY_IMP_LJPYCHF[-1,-c(1,2,6,10,14,18,22)]
colnames(COIRF_NO_JPY_IMP_LJPYCHF) <- c("IRDJPYSPOT", "Lower_1_JPY", "Upper_1_JPY", "LVIX_JPY", "Lower_2_JPY", "Upper_2_JPY", "LCTR_JPY", "Lower_3_JPY", "Upper_3_JPY",
                                     "LJPYCHF", "Lower_4_JPY", "Upper_4_JPY", "LSMJPY_JPY", "Lower_5_JPY", "Upper_5_JPY", "LSM_JPY", "Lower_6_JPY", "Upper_6_JPY")
COIRF_NO_JPY_IMP_LJPYCHF <- cbind(Steps, COIRF_NO_JPY_IMP_LJPYCHF)
COIRF_NO_JPY_IMP_LJPYCHF <- sapply(COIRF_NO_JPY_IMP_LJPYCHF,as.numeric) %>%
  as.data.frame()

COIRF_NO_JPY_IMP_LSMJPY <- COIRF_NO_JPY[191:232,1:25]
COIRF_NO_JPY_IMP_LSMJPY <- COIRF_NO_JPY_IMP_LSMJPY[-1,-c(1,2,6,10,14,18,22)]
colnames(COIRF_NO_JPY_IMP_LSMJPY) <- c("IRDJPYSPOT", "Lower_1_JPY", "Upper_1_JPY", "LVIX_JPY", "Lower_2_JPY", "Upper_2_JPY", "LCTR_JPY", "Lower_3_JPY", "Upper_3_JPY",
                                    "LJPYCHF", "Lower_4_JPY", "Upper_4_JPY", "LSMJPY_JPY", "Lower_5_JPY", "Upper_5_JPY", "LSM_JPY", "Lower_6_JPY", "Upper_6_JPY")
COIRF_NO_JPY_IMP_LSMJPY <- cbind(Steps, COIRF_NO_JPY_IMP_LSMJPY)
COIRF_NO_JPY_IMP_LSMJPY <- sapply(COIRF_NO_JPY_IMP_LSMJPY,as.numeric) %>%
  as.data.frame()

COIRF_NO_JPY_IMP_LSM <- COIRF_NO_JPY[238:279,1:25]
COIRF_NO_JPY_IMP_LSM <- COIRF_NO_JPY_IMP_LSM[-1,-c(1,2,6,10,14,18,22)]
colnames(COIRF_NO_JPY_IMP_LSM) <- c("IRDJPYSPOT", "Lower_1_JPY", "Upper_1_JPY", "LVIX_JPY", "Lower_2_JPY", "Upper_2_JPY", "LCTR_JPY", "Lower_3_JPY", "Upper_3_JPY",
                                 "LJPYCHF", "Lower_4_JPY", "Upper_4_JPY", "LSMJPY_JPY", "Lower_5_JPY", "Upper_5_JPY", "LSM_JPY", "Lower_6_JPY", "Upper_6_JPY")
COIRF_NO_JPY_IMP_LSM <- cbind(Steps, COIRF_NO_JPY_IMP_LSM)
COIRF_NO_JPY_IMP_LSM <- sapply(COIRF_NO_JPY_IMP_LSM,as.numeric) %>%
  as.data.frame()

#### COIRF_NO - GBP ####

COIRF_NO_GBP <- read_excel("STATA/NEW ER (LOG)/ROBUST 2/IRFS - ROB 2.xlsx", sheet = "COIRF - GBP - ROB2")

COIRF_NO_GBP_IMP_IRDGBPSPOT <- COIRF_NO_GBP[3:44,1:25]
COIRF_NO_GBP_IMP_IRDGBPSPOT <- COIRF_NO_GBP_IMP_IRDGBPSPOT[-1,-c(1,2,6,10,14,18,22)]
Steps <- seq(from = 0, to = 40)
colnames(COIRF_NO_GBP_IMP_IRDGBPSPOT) <- c("IRDGBPSPOT", "Lower_1_GBP", "Upper_1_GBP", "LVIX_GBP", "Lower_2_GBP", "Upper_2_GBP", "LCTR_GBP", "Lower_3_GBP", "Upper_3_GBP",
                                        "LGBPCHF", "Lower_4_GBP", "Upper_4_GBP", "LSMGBP_GBP", "Lower_5_GBP", "Upper_5_GBP", "LSM_GBP", "Lower_6_GBP", "Upper_6_GBP")
COIRF_NO_GBP_IMP_IRDGBPSPOT <- cbind(Steps, COIRF_NO_GBP_IMP_IRDGBPSPOT)
COIRF_NO_GBP_IMP_IRDGBPSPOT <- sapply(COIRF_NO_GBP_IMP_IRDGBPSPOT,as.numeric) %>%
  as.data.frame()

COIRF_NO_GBP_IMP_LVIX <- COIRF_NO_GBP[50:91,1:25]
COIRF_NO_GBP_IMP_LVIX <- COIRF_NO_GBP_IMP_LVIX[-1,-c(1,2,6,10,14,18,22)]
colnames(COIRF_NO_GBP_IMP_LVIX) <- c("IRDGBPSPOT", "Lower_1_GBP", "Upper_1_GBP", "LVIX_GBP", "Lower_2_GBP", "Upper_2_GBP", "LCTR_GBP", "Lower_3_GBP", "Upper_3_GBP",
                                  "LGBPCHF", "Lower_4_GBP", "Upper_4_GBP", "LSMGBP_GBP", "Lower_5_GBP", "Upper_5_GBP", "LSM_GBP", "Lower_6_GBP", "Upper_6_GBP")
COIRF_NO_GBP_IMP_LVIX <- cbind(Steps, COIRF_NO_GBP_IMP_LVIX)
COIRF_NO_GBP_IMP_LVIX <- sapply(COIRF_NO_GBP_IMP_LVIX,as.numeric) %>%
  as.data.frame()

COIRF_NO_GBP_IMP_LCTR <- COIRF_NO_GBP[97:138,1:25]
COIRF_NO_GBP_IMP_LCTR <- COIRF_NO_GBP_IMP_LCTR[-1,-c(1,2,6,10,14,18,22)]
colnames(COIRF_NO_GBP_IMP_LCTR) <- c("IRDGBPSPOT", "Lower_1_GBP", "Upper_1_GBP", "LVIX_GBP", "Lower_2_GBP", "Upper_2_GBP", "LCTR_GBP", "Lower_3_GBP", "Upper_3_GBP",
                                  "LGBPCHF", "Lower_4_GBP", "Upper_4_GBP", "LSMGBP_GBP", "Lower_5_GBP", "Upper_5_GBP", "LSM_GBP", "Lower_6_GBP", "Upper_6_GBP")
COIRF_NO_GBP_IMP_LCTR <- cbind(Steps, COIRF_NO_GBP_IMP_LCTR)
COIRF_NO_GBP_IMP_LCTR <- sapply(COIRF_NO_GBP_IMP_LCTR,as.numeric) %>%
  as.data.frame()

COIRF_NO_GBP_IMP_LGBPCHF <- COIRF_NO_GBP[144:185,1:25]
COIRF_NO_GBP_IMP_LGBPCHF <- COIRF_NO_GBP_IMP_LGBPCHF[-1,-c(1,2,6,10,14,18,22)]
colnames(COIRF_NO_GBP_IMP_LGBPCHF) <- c("IRDGBPSPOT", "Lower_1_GBP", "Upper_1_GBP", "LVIX_GBP", "Lower_2_GBP", "Upper_2_GBP", "LCTR_GBP", "Lower_3_GBP", "Upper_3_GBP",
                                     "LGBPCHF", "Lower_4_GBP", "Upper_4_GBP", "LSMGBP_GBP", "Lower_5_GBP", "Upper_5_GBP", "LSM_GBP", "Lower_6_GBP", "Upper_6_GBP")
COIRF_NO_GBP_IMP_LGBPCHF <- cbind(Steps, COIRF_NO_GBP_IMP_LGBPCHF)
COIRF_NO_GBP_IMP_LGBPCHF <- sapply(COIRF_NO_GBP_IMP_LGBPCHF,as.numeric) %>%
  as.data.frame()

COIRF_NO_GBP_IMP_LSMGBP <- COIRF_NO_GBP[191:232,1:25]
COIRF_NO_GBP_IMP_LSMGBP <- COIRF_NO_GBP_IMP_LSMGBP[-1,-c(1,2,6,10,14,18,22)]
colnames(COIRF_NO_GBP_IMP_LSMGBP) <- c("IRDGBPSPOT", "Lower_1_GBP", "Upper_1_GBP", "LVIX_GBP", "Lower_2_GBP", "Upper_2_GBP", "LCTR_GBP", "Lower_3_GBP", "Upper_3_GBP",
                                    "LGBPCHF", "Lower_4_GBP", "Upper_4_GBP", "LSMGBP_GBP", "Lower_5_GBP", "Upper_5_GBP", "LSM_GBP", "Lower_6_GBP", "Upper_6_GBP")
COIRF_NO_GBP_IMP_LSMGBP <- cbind(Steps, COIRF_NO_GBP_IMP_LSMGBP)
COIRF_NO_GBP_IMP_LSMGBP <- sapply(COIRF_NO_GBP_IMP_LSMGBP,as.numeric) %>%
  as.data.frame()

COIRF_NO_GBP_IMP_LSM <- COIRF_NO_GBP[238:279,1:25]
COIRF_NO_GBP_IMP_LSM <- COIRF_NO_GBP_IMP_LSM[-1,-c(1,2,6,10,14,18,22)]
colnames(COIRF_NO_GBP_IMP_LSM) <- c("IRDGBPSPOT", "Lower_1_GBP", "Upper_1_GBP", "LVIX_GBP", "Lower_2_GBP", "Upper_2_GBP", "LCTR_GBP", "Lower_3_GBP", "Upper_3_GBP",
                                 "LGBPCHF", "Lower_4_GBP", "Upper_4_GBP", "LSMGBP_GBP", "Lower_5_GBP", "Upper_5_GBP", "LSM_GBP", "Lower_6_GBP", "Upper_6_GBP")
COIRF_NO_GBP_IMP_LSM <- cbind(Steps, COIRF_NO_GBP_IMP_LSM)
COIRF_NO_GBP_IMP_LSM <- sapply(COIRF_NO_GBP_IMP_LSM,as.numeric) %>%
  as.data.frame()

#### SIRF_NO - USD ####

SIRF_NO_USD <- read_excel("STATA/NEW ER (LOG)/ROBUST 2/IRFS - ROB 2.xlsx", sheet = "SIRF - GBP - ROB2")

SIRF_NO_USD_IMP_IRDUSDSPOT <- SIRF_NO_USD[3:44,1:25]
SIRF_NO_USD_IMP_IRDUSDSPOT <- SIRF_NO_USD_IMP_IRDUSDSPOT[-1,-c(1,2,6,10,14,18,22)]
Steps <- seq(from = 0, to = 40)
colnames(SIRF_NO_USD_IMP_IRDUSDSPOT) <- c("IRDUSDSPOT", "Lower_1_USD", "Upper_1_USD", "LVIX_USD", "Lower_2_USD", "Upper_2_USD", "LCTR_USD", "Lower_3_USD", "Upper_3_USD",
                                       "LUSDCHF", "Lower_4_USD", "Upper_4_USD", "LSMUSD_USD", "Lower_5_USD", "Upper_5_USD", "LSM_USD", "Lower_6_USD", "Upper_6_USD")
SIRF_NO_USD_IMP_IRDUSDSPOT <- cbind(Steps, SIRF_NO_USD_IMP_IRDUSDSPOT)
SIRF_NO_USD_IMP_IRDUSDSPOT <- sapply(SIRF_NO_USD_IMP_IRDUSDSPOT,as.numeric) %>%
  as.data.frame()

SIRF_NO_USD_IMP_LVIX <- SIRF_NO_USD[50:91,1:25]
SIRF_NO_USD_IMP_LVIX <- SIRF_NO_USD_IMP_LVIX[-1,-c(1,2,6,10,14,18,22)]
colnames(SIRF_NO_USD_IMP_LVIX) <- c("IRDUSDSPOT", "Lower_1_USD", "Upper_1_USD", "LVIX_USD", "Lower_2_USD", "Upper_2_USD", "LCTR_USD", "Lower_3_USD", "Upper_3_USD",
                                 "LUSDCHF", "Lower_4_USD", "Upper_4_USD", "LSMUSD_USD", "Lower_5_USD", "Upper_5_USD", "LSM_USD", "Lower_6_USD", "Upper_6_USD")
SIRF_NO_USD_IMP_LVIX <- cbind(Steps, SIRF_NO_USD_IMP_LVIX)
SIRF_NO_USD_IMP_LVIX <- sapply(SIRF_NO_USD_IMP_LVIX,as.numeric) %>%
  as.data.frame()

SIRF_NO_USD_IMP_LCTR <- SIRF_NO_USD[97:138,1:25]
SIRF_NO_USD_IMP_LCTR <- SIRF_NO_USD_IMP_LCTR[-1,-c(1,2,6,10,14,18,22)]
colnames(SIRF_NO_USD_IMP_LCTR) <- c("IRDUSDSPOT", "Lower_1_USD", "Upper_1_USD", "LVIX_USD", "Lower_2_USD", "Upper_2_USD", "LCTR_USD", "Lower_3_USD", "Upper_3_USD",
                                 "LUSDCHF", "Lower_4_USD", "Upper_4_USD", "LSMUSD_USD", "Lower_5_USD", "Upper_5_USD", "LSM_USD", "Lower_6_USD", "Upper_6_USD")
SIRF_NO_USD_IMP_LCTR <- cbind(Steps, SIRF_NO_USD_IMP_LCTR)
SIRF_NO_USD_IMP_LCTR <- sapply(SIRF_NO_USD_IMP_LCTR,as.numeric) %>%
  as.data.frame()

SIRF_NO_USD_IMP_LUSDCHF <- SIRF_NO_USD[144:185,1:25]
SIRF_NO_USD_IMP_LUSDCHF <- SIRF_NO_USD_IMP_LUSDCHF[-1,-c(1,2,6,10,14,18,22)]
colnames(SIRF_NO_USD_IMP_LUSDCHF) <- c("IRDUSDSPOT", "Lower_1_USD", "Upper_1_USD", "LVIX_USD", "Lower_2_USD", "Upper_2_USD", "LCTR_USD", "Lower_3_USD", "Upper_3_USD",
                                    "LUSDCHF", "Lower_4_USD", "Upper_4_USD", "LSMUSD_USD", "Lower_5_USD", "Upper_5_USD", "LSM_USD", "Lower_6_USD", "Upper_6_USD")
SIRF_NO_USD_IMP_LUSDCHF <- cbind(Steps, SIRF_NO_USD_IMP_LUSDCHF)
SIRF_NO_USD_IMP_LUSDCHF <- sapply(SIRF_NO_USD_IMP_LUSDCHF,as.numeric) %>%
  as.data.frame()

SIRF_NO_USD_IMP_LSMUSD <- SIRF_NO_USD[191:232,1:25]
SIRF_NO_USD_IMP_LSMUSD <- SIRF_NO_USD_IMP_LSMUSD[-1,-c(1,2,6,10,14,18,22)]
colnames(SIRF_NO_USD_IMP_LSMUSD) <- c("IRDUSDSPOT", "Lower_1_USD", "Upper_1_USD", "LVIX_USD", "Lower_2_USD", "Upper_2_USD", "LCTR_USD", "Lower_3_USD", "Upper_3_USD",
                                   "LUSDCHF", "Lower_4_USD", "Upper_4_USD", "LSMUSD_USD", "Lower_5_USD", "Upper_5_USD", "LSM_USD", "Lower_6_USD", "Upper_6_USD")
SIRF_NO_USD_IMP_LSMUSD <- cbind(Steps, SIRF_NO_USD_IMP_LSMUSD)
SIRF_NO_USD_IMP_LSMUSD <- sapply(SIRF_NO_USD_IMP_LSMUSD,as.numeric) %>%
  as.data.frame()

SIRF_NO_USD_IMP_LSM <- SIRF_NO_USD[238:279,1:25]
SIRF_NO_USD_IMP_LSM <- SIRF_NO_USD_IMP_LSM[-1,-c(1,2,6,10,14,18,22)]
colnames(SIRF_NO_USD_IMP_LSM) <- c("IRDUSDSPOT", "Lower_1_USD", "Upper_1_USD", "LVIX_USD", "Lower_2_USD", "Upper_2_USD", "LCTR_USD", "Lower_3_USD", "Upper_3_USD",
                                "LUSDCHF", "Lower_4_USD", "Upper_4_USD", "LSMUSD_USD", "Lower_5_USD", "Upper_5_USD", "LSM_USD", "Lower_6_USD", "Upper_6_USD")
SIRF_NO_USD_IMP_LSM <- cbind(Steps, SIRF_NO_USD_IMP_LSM)
SIRF_NO_USD_IMP_LSM <- sapply(SIRF_NO_USD_IMP_LSM,as.numeric) %>%
  as.data.frame()

#### SIRF_NO - EUR ####

SIRF_NO_EUR <- read_excel("STATA/NEW ER (LOG)/ROBUST 2/IRFS - ROB 2.xlsx", sheet = "SIRF - EUR - ROB2")

SIRF_NO_EUR_IMP_IRDEURSPOT <- SIRF_NO_EUR[3:44,1:25]
SIRF_NO_EUR_IMP_IRDEURSPOT <- SIRF_NO_EUR_IMP_IRDEURSPOT[-1,-c(1,2,6,10,14,18,22)]
Steps <- seq(from = 0, to = 40)
colnames(SIRF_NO_EUR_IMP_IRDEURSPOT) <- c("IRDEURSPOT", "Lower_1_EUR", "Upper_1_EUR", "LVIX_EUR", "Lower_2_EUR", "Upper_2_EUR", "LCTR_EUR", "Lower_3_EUR", "Upper_3_EUR",
                                       "LEURCHF", "Lower_4_EUR", "Upper_4_EUR", "LSMEUR_EUR", "Lower_5_EUR", "Upper_5_EUR", "LSM_EUR", "Lower_6_EUR", "Upper_6_EUR")
SIRF_NO_EUR_IMP_IRDEURSPOT <- cbind(Steps, SIRF_NO_EUR_IMP_IRDEURSPOT)
SIRF_NO_EUR_IMP_IRDEURSPOT <- sapply(SIRF_NO_EUR_IMP_IRDEURSPOT,as.numeric) %>%
  as.data.frame()

SIRF_NO_EUR_IMP_LVIX <- SIRF_NO_EUR[50:91,1:25]
SIRF_NO_EUR_IMP_LVIX <- SIRF_NO_EUR_IMP_LVIX[-1,-c(1,2,6,10,14,18,22)]
colnames(SIRF_NO_EUR_IMP_LVIX) <- c("IRDEURSPOT", "Lower_1_EUR", "Upper_1_EUR", "LVIX_EUR", "Lower_2_EUR", "Upper_2_EUR", "LCTR_EUR", "Lower_3_EUR", "Upper_3_EUR",
                                 "LEURCHF", "Lower_4_EUR", "Upper_4_EUR", "LSMEUR_EUR", "Lower_5_EUR", "Upper_5_EUR", "LSM_EUR", "Lower_6_EUR", "Upper_6_EUR")
SIRF_NO_EUR_IMP_LVIX <- cbind(Steps, SIRF_NO_EUR_IMP_LVIX)
SIRF_NO_EUR_IMP_LVIX <- sapply(SIRF_NO_EUR_IMP_LVIX,as.numeric) %>%
  as.data.frame()

SIRF_NO_EUR_IMP_LCTR <- SIRF_NO_EUR[97:138,1:25]
SIRF_NO_EUR_IMP_LCTR <- SIRF_NO_EUR_IMP_LCTR[-1,-c(1,2,6,10,14,18,22)]
colnames(SIRF_NO_EUR_IMP_LCTR) <- c("IRDEURSPOT", "Lower_1_EUR", "Upper_1_EUR", "LVIX_EUR", "Lower_2_EUR", "Upper_2_EUR", "LCTR_EUR", "Lower_3_EUR", "Upper_3_EUR",
                                 "LEURCHF", "Lower_4_EUR", "Upper_4_EUR", "LSMEUR_EUR", "Lower_5_EUR", "Upper_5_EUR", "LSM_EUR", "Lower_6_EUR", "Upper_6_EUR")
SIRF_NO_EUR_IMP_LCTR <- cbind(Steps, SIRF_NO_EUR_IMP_LCTR)
SIRF_NO_EUR_IMP_LCTR <- sapply(SIRF_NO_EUR_IMP_LCTR,as.numeric) %>%
  as.data.frame()

SIRF_NO_EUR_IMP_LEURCHF <- SIRF_NO_EUR[144:185,1:25]
SIRF_NO_EUR_IMP_LEURCHF <- SIRF_NO_EUR_IMP_LEURCHF[-1,-c(1,2,6,10,14,18,22)]
colnames(SIRF_NO_EUR_IMP_LEURCHF) <- c("IRDEURSPOT", "Lower_1_EUR", "Upper_1_EUR", "LVIX_EUR", "Lower_2_EUR", "Upper_2_EUR", "LCTR_EUR", "Lower_3_EUR", "Upper_3_EUR",
                                    "LEURCHF", "Lower_4_EUR", "Upper_4_EUR", "LSMEUR_EUR", "Lower_5_EUR", "Upper_5_EUR", "LSM_EUR", "Lower_6_EUR", "Upper_6_EUR")
SIRF_NO_EUR_IMP_LEURCHF <- cbind(Steps, SIRF_NO_EUR_IMP_LEURCHF)
SIRF_NO_EUR_IMP_LEURCHF <- sapply(SIRF_NO_EUR_IMP_LEURCHF,as.numeric) %>%
  as.data.frame()

SIRF_NO_EUR_IMP_LSMEUR <- SIRF_NO_EUR[191:232,1:25]
SIRF_NO_EUR_IMP_LSMEUR <- SIRF_NO_EUR_IMP_LSMEUR[-1,-c(1,2,6,10,14,18,22)]
colnames(SIRF_NO_EUR_IMP_LSMEUR) <- c("IRDEURSPOT", "Lower_1_EUR", "Upper_1_EUR", "LVIX_EUR", "Lower_2_EUR", "Upper_2_EUR", "LCTR_EUR", "Lower_3_EUR", "Upper_3_EUR",
                                   "LEURCHF", "Lower_4_EUR", "Upper_4_EUR", "LSMEUR_EUR", "Lower_5_EUR", "Upper_5_EUR", "LSM_EUR", "Lower_6_EUR", "Upper_6_EUR")
SIRF_NO_EUR_IMP_LSMEUR <- cbind(Steps, SIRF_NO_EUR_IMP_LSMEUR)
SIRF_NO_EUR_IMP_LSMEUR <- sapply(SIRF_NO_EUR_IMP_LSMEUR,as.numeric) %>%
  as.data.frame()

SIRF_NO_EUR_IMP_LSM <- SIRF_NO_EUR[238:279,1:25]
SIRF_NO_EUR_IMP_LSM <- SIRF_NO_EUR_IMP_LSM[-1,-c(1,2,6,10,14,18,22)]
colnames(SIRF_NO_EUR_IMP_LSM) <- c("IRDEURSPOT", "Lower_1_EUR", "Upper_1_EUR", "LVIX_EUR", "Lower_2_EUR", "Upper_2_EUR", "LCTR_EUR", "Lower_3_EUR", "Upper_3_EUR",
                                "LEURCHF", "Lower_4_EUR", "Upper_4_EUR", "LSMEUR_EUR", "Lower_5_EUR", "Upper_5_EUR", "LSM_EUR", "Lower_6_EUR", "Upper_6_EUR")
SIRF_NO_EUR_IMP_LSM <- cbind(Steps, SIRF_NO_EUR_IMP_LSM)
SIRF_NO_EUR_IMP_LSM <- sapply(SIRF_NO_EUR_IMP_LSM,as.numeric) %>%
  as.data.frame()

#### SIRF_NO - JPY ####

SIRF_NO_JPY <- read_excel("STATA/NEW ER (LOG)/ROBUST 2/IRFS - ROB 2.xlsx", sheet = "SIRF - JPY - ROB2")

SIRF_NO_JPY_IMP_IRDJPYSPOT <- SIRF_NO_JPY[3:44,1:25]
SIRF_NO_JPY_IMP_IRDJPYSPOT <- SIRF_NO_JPY_IMP_IRDJPYSPOT[-1,-c(1,2,6,10,14,18,22)]
Steps <- seq(from = 0, to = 40)
colnames(SIRF_NO_JPY_IMP_IRDJPYSPOT) <- c("IRDJPYSPOT", "Lower_1_JPY", "Upper_1_JPY", "LVIX_JPY", "Lower_2_JPY", "Upper_2_JPY", "LCTR_JPY", "Lower_3_JPY", "Upper_3_JPY",
                                       "LJPYCHF", "Lower_4_JPY", "Upper_4_JPY", "LSMJPY_JPY", "Lower_5_JPY", "Upper_5_JPY", "LSM_JPY", "Lower_6_JPY", "Upper_6_JPY")
SIRF_NO_JPY_IMP_IRDJPYSPOT <- cbind(Steps, SIRF_NO_JPY_IMP_IRDJPYSPOT)
SIRF_NO_JPY_IMP_IRDJPYSPOT <- sapply(SIRF_NO_JPY_IMP_IRDJPYSPOT,as.numeric) %>%
  as.data.frame()

SIRF_NO_JPY_IMP_LVIX <- SIRF_NO_JPY[50:91,1:25]
SIRF_NO_JPY_IMP_LVIX <- SIRF_NO_JPY_IMP_LVIX[-1,-c(1,2,6,10,14,18,22)]
colnames(SIRF_NO_JPY_IMP_LVIX) <- c("IRDJPYSPOT", "Lower_1_JPY", "Upper_1_JPY", "LVIX_JPY", "Lower_2_JPY", "Upper_2_JPY", "LCTR_JPY", "Lower_3_JPY", "Upper_3_JPY",
                                 "LJPYCHF", "Lower_4_JPY", "Upper_4_JPY", "LSMJPY_JPY", "Lower_5_JPY", "Upper_5_JPY", "LSM_JPY", "Lower_6_JPY", "Upper_6_JPY")
SIRF_NO_JPY_IMP_LVIX <- cbind(Steps, SIRF_NO_JPY_IMP_LVIX)
SIRF_NO_JPY_IMP_LVIX <- sapply(SIRF_NO_JPY_IMP_LVIX,as.numeric) %>%
  as.data.frame()

SIRF_NO_JPY_IMP_LCTR <- SIRF_NO_JPY[97:138,1:25]
SIRF_NO_JPY_IMP_LCTR <- SIRF_NO_JPY_IMP_LCTR[-1,-c(1,2,6,10,14,18,22)]
colnames(SIRF_NO_JPY_IMP_LCTR) <- c("IRDJPYSPOT", "Lower_1_JPY", "Upper_1_JPY", "LVIX_JPY", "Lower_2_JPY", "Upper_2_JPY", "LCTR_JPY", "Lower_3_JPY", "Upper_3_JPY",
                                 "LJPYCHF", "Lower_4_JPY", "Upper_4_JPY", "LSMJPY_JPY", "Lower_5_JPY", "Upper_5_JPY", "LSM_JPY", "Lower_6_JPY", "Upper_6_JPY")
SIRF_NO_JPY_IMP_LCTR <- cbind(Steps, SIRF_NO_JPY_IMP_LCTR)
SIRF_NO_JPY_IMP_LCTR <- sapply(SIRF_NO_JPY_IMP_LCTR,as.numeric) %>%
  as.data.frame()

SIRF_NO_JPY_IMP_LJPYCHF <- SIRF_NO_JPY[144:185,1:25]
SIRF_NO_JPY_IMP_LJPYCHF <- SIRF_NO_JPY_IMP_LJPYCHF[-1,-c(1,2,6,10,14,18,22)]
colnames(SIRF_NO_JPY_IMP_LJPYCHF) <- c("IRDJPYSPOT", "Lower_1_JPY", "Upper_1_JPY", "LVIX_JPY", "Lower_2_JPY", "Upper_2_JPY", "LCTR_JPY", "Lower_3_JPY", "Upper_3_JPY",
                                    "LJPYCHF", "Lower_4_JPY", "Upper_4_JPY", "LSMJPY_JPY", "Lower_5_JPY", "Upper_5_JPY", "LSM_JPY", "Lower_6_JPY", "Upper_6_JPY")
SIRF_NO_JPY_IMP_LJPYCHF <- cbind(Steps, SIRF_NO_JPY_IMP_LJPYCHF)
SIRF_NO_JPY_IMP_LJPYCHF <- sapply(SIRF_NO_JPY_IMP_LJPYCHF,as.numeric) %>%
  as.data.frame()

SIRF_NO_JPY_IMP_LSMJPY <- SIRF_NO_JPY[191:232,1:25]
SIRF_NO_JPY_IMP_LSMJPY <- SIRF_NO_JPY_IMP_LSMJPY[-1,-c(1,2,6,10,14,18,22)]
colnames(SIRF_NO_JPY_IMP_LSMJPY) <- c("IRDJPYSPOT", "Lower_1_JPY", "Upper_1_JPY", "LVIX_JPY", "Lower_2_JPY", "Upper_2_JPY", "LCTR_JPY", "Lower_3_JPY", "Upper_3_JPY",
                                   "LJPYCHF", "Lower_4_JPY", "Upper_4_JPY", "LSMJPY_JPY", "Lower_5_JPY", "Upper_5_JPY", "LSM_JPY", "Lower_6_JPY", "Upper_6_JPY")
SIRF_NO_JPY_IMP_LSMJPY <- cbind(Steps, SIRF_NO_JPY_IMP_LSMJPY)
SIRF_NO_JPY_IMP_LSMJPY <- sapply(SIRF_NO_JPY_IMP_LSMJPY,as.numeric) %>%
  as.data.frame()

SIRF_NO_JPY_IMP_LSM <- SIRF_NO_JPY[238:279,1:25]
SIRF_NO_JPY_IMP_LSM <- SIRF_NO_JPY_IMP_LSM[-1,-c(1,2,6,10,14,18,22)]
colnames(SIRF_NO_JPY_IMP_LSM) <- c("IRDJPYSPOT", "Lower_1_JPY", "Upper_1_JPY", "LVIX_JPY", "Lower_2_JPY", "Upper_2_JPY", "LCTR_JPY", "Lower_3_JPY", "Upper_3_JPY",
                                "LJPYCHF", "Lower_4_JPY", "Upper_4_JPY", "LSMJPY_JPY", "Lower_5_JPY", "Upper_5_JPY", "LSM_JPY", "Lower_6_JPY", "Upper_6_JPY")
SIRF_NO_JPY_IMP_LSM <- cbind(Steps, SIRF_NO_JPY_IMP_LSM)
SIRF_NO_JPY_IMP_LSM <- sapply(SIRF_NO_JPY_IMP_LSM,as.numeric) %>%
  as.data.frame()

#### SIRF_NO - GBP ####

SIRF_NO_GBP <- read_excel("STATA/NEW ER (LOG)/ROBUST 2/IRFS - ROB 2.xlsx", sheet = "SIRF - GBP - ROB2")

SIRF_NO_GBP_IMP_IRDGBPSPOT <- SIRF_NO_GBP[3:44,1:25]
SIRF_NO_GBP_IMP_IRDGBPSPOT <- SIRF_NO_GBP_IMP_IRDGBPSPOT[-1,-c(1,2,6,10,14,18,22)]
Steps <- seq(from = 0, to = 40)
colnames(SIRF_NO_GBP_IMP_IRDGBPSPOT) <- c("IRDGBPSPOT", "Lower_1_GBP", "Upper_1_GBP", "LVIX_GBP", "Lower_2_GBP", "Upper_2_GBP", "LCTR_GBP", "Lower_3_GBP", "Upper_3_GBP",
                                       "LGBPCHF", "Lower_4_GBP", "Upper_4_GBP", "LSMGBP_GBP", "Lower_5_GBP", "Upper_5_GBP", "LSM_GBP", "Lower_6_GBP", "Upper_6_GBP")
SIRF_NO_GBP_IMP_IRDGBPSPOT <- cbind(Steps, SIRF_NO_GBP_IMP_IRDGBPSPOT)
SIRF_NO_GBP_IMP_IRDGBPSPOT <- sapply(SIRF_NO_GBP_IMP_IRDGBPSPOT,as.numeric) %>%
  as.data.frame()

SIRF_NO_GBP_IMP_LVIX <- SIRF_NO_GBP[50:91,1:25]
SIRF_NO_GBP_IMP_LVIX <- SIRF_NO_GBP_IMP_LVIX[-1,-c(1,2,6,10,14,18,22)]
colnames(SIRF_NO_GBP_IMP_LVIX) <- c("IRDGBPSPOT", "Lower_1_GBP", "Upper_1_GBP", "LVIX_GBP", "Lower_2_GBP", "Upper_2_GBP", "LCTR_GBP", "Lower_3_GBP", "Upper_3_GBP",
                                 "LGBPCHF", "Lower_4_GBP", "Upper_4_GBP", "LSMGBP_GBP", "Lower_5_GBP", "Upper_5_GBP", "LSM_GBP", "Lower_6_GBP", "Upper_6_GBP")
SIRF_NO_GBP_IMP_LVIX <- cbind(Steps, SIRF_NO_GBP_IMP_LVIX)
SIRF_NO_GBP_IMP_LVIX <- sapply(SIRF_NO_GBP_IMP_LVIX,as.numeric) %>%
  as.data.frame()

SIRF_NO_GBP_IMP_LCTR <- SIRF_NO_GBP[97:138,1:25]
SIRF_NO_GBP_IMP_LCTR <- SIRF_NO_GBP_IMP_LCTR[-1,-c(1,2,6,10,14,18,22)]
colnames(SIRF_NO_GBP_IMP_LCTR) <- c("IRDGBPSPOT", "Lower_1_GBP", "Upper_1_GBP", "LVIX_GBP", "Lower_2_GBP", "Upper_2_GBP", "LCTR_GBP", "Lower_3_GBP", "Upper_3_GBP",
                                 "LGBPCHF", "Lower_4_GBP", "Upper_4_GBP", "LSMGBP_GBP", "Lower_5_GBP", "Upper_5_GBP", "LSM_GBP", "Lower_6_GBP", "Upper_6_GBP")
SIRF_NO_GBP_IMP_LCTR <- cbind(Steps, SIRF_NO_GBP_IMP_LCTR)
SIRF_NO_GBP_IMP_LCTR <- sapply(SIRF_NO_GBP_IMP_LCTR,as.numeric) %>%
  as.data.frame()

SIRF_NO_GBP_IMP_LGBPCHF <- SIRF_NO_GBP[144:185,1:25]
SIRF_NO_GBP_IMP_LGBPCHF <- SIRF_NO_GBP_IMP_LGBPCHF[-1,-c(1,2,6,10,14,18,22)]
colnames(SIRF_NO_GBP_IMP_LGBPCHF) <- c("IRDGBPSPOT", "Lower_1_GBP", "Upper_1_GBP", "LVIX_GBP", "Lower_2_GBP", "Upper_2_GBP", "LCTR_GBP", "Lower_3_GBP", "Upper_3_GBP",
                                    "LGBPCHF", "Lower_4_GBP", "Upper_4_GBP", "LSMGBP_GBP", "Lower_5_GBP", "Upper_5_GBP", "LSM_GBP", "Lower_6_GBP", "Upper_6_GBP")
SIRF_NO_GBP_IMP_LGBPCHF <- cbind(Steps, SIRF_NO_GBP_IMP_LGBPCHF)
SIRF_NO_GBP_IMP_LGBPCHF <- sapply(SIRF_NO_GBP_IMP_LGBPCHF,as.numeric) %>%
  as.data.frame()

SIRF_NO_GBP_IMP_LSMGBP <- SIRF_NO_GBP[191:232,1:25]
SIRF_NO_GBP_IMP_LSMGBP <- SIRF_NO_GBP_IMP_LSMGBP[-1,-c(1,2,6,10,14,18,22)]
colnames(SIRF_NO_GBP_IMP_LSMGBP) <- c("IRDGBPSPOT", "Lower_1_GBP", "Upper_1_GBP", "LVIX_GBP", "Lower_2_GBP", "Upper_2_GBP", "LCTR_GBP", "Lower_3_GBP", "Upper_3_GBP",
                                   "LGBPCHF", "Lower_4_GBP", "Upper_4_GBP", "LSMGBP_GBP", "Lower_5_GBP", "Upper_5_GBP", "LSM_GBP", "Lower_6_GBP", "Upper_6_GBP")
SIRF_NO_GBP_IMP_LSMGBP <- cbind(Steps, SIRF_NO_GBP_IMP_LSMGBP)
SIRF_NO_GBP_IMP_LSMGBP <- sapply(SIRF_NO_GBP_IMP_LSMGBP,as.numeric) %>%
  as.data.frame()

SIRF_NO_GBP_IMP_LSM <- SIRF_NO_GBP[238:279,1:25]
SIRF_NO_GBP_IMP_LSM <- SIRF_NO_GBP_IMP_LSM[-1,-c(1,2,6,10,14,18,22)]
colnames(SIRF_NO_GBP_IMP_LSM) <- c("IRDGBPSPOT", "Lower_1_GBP", "Upper_1_GBP", "LVIX_GBP", "Lower_2_GBP", "Upper_2_GBP", "LCTR_GBP", "Lower_3_GBP", "Upper_3_GBP",
                                "LGBPCHF", "Lower_4_GBP", "Upper_4_GBP", "LSMGBP_GBP", "Lower_5_GBP", "Upper_5_GBP", "LSM_GBP", "Lower_6_GBP", "Upper_6_GBP")
SIRF_NO_GBP_IMP_LSM <- cbind(Steps, SIRF_NO_GBP_IMP_LSM)
SIRF_NO_GBP_IMP_LSM <- sapply(SIRF_NO_GBP_IMP_LSM,as.numeric) %>%
  as.data.frame()

### PLOTS ####
### COIRF_NO ####
## IMPULSE LCTR ####
# RESPONSE INTEREST RATE DIFFERENTIAL ####

g_COIRF_NO_IMP_LCTR_RESP_IRD <- cbind(select(COIRF_USD_IMP_LCTR, Steps, Upper_1_USD, IRDUSDSPOT, Lower_1_USD),
                                      select(COIRF_EUR_IMP_LCTR, Upper_1_EUR, IRDEURSPOT, Lower_1_EUR),
                                      select(COIRF_JPY_IMP_LCTR, Upper_1_JPY, IRDJPYSPOT, Lower_1_JPY),
                                      select(COIRF_GBP_IMP_LCTR, Upper_1_GBP, IRDGBPSPOT, Lower_1_GBP),
                                      select(COIRF_NO_USD_IMP_LCTR, Upper_1_USD, IRDUSDSPOT, Lower_1_USD),
                                      select(COIRF_NO_EUR_IMP_LCTR, Upper_1_EUR, IRDEURSPOT, Lower_1_EUR),
                                      select(COIRF_NO_JPY_IMP_LCTR, Upper_1_JPY, IRDJPYSPOT, Lower_1_JPY),
                                      select(COIRF_NO_GBP_IMP_LCTR, Upper_1_GBP, IRDGBPSPOT, Lower_1_GBP))

colnames(g_COIRF_NO_IMP_LCTR_RESP_IRD)[15] <- "IRDUSDSPOT_NO"
colnames(g_COIRF_NO_IMP_LCTR_RESP_IRD)[18] <- "IRDEURSPOT_NO"
colnames(g_COIRF_NO_IMP_LCTR_RESP_IRD)[21] <- "IRDJPYSPOT_NO"
colnames(g_COIRF_NO_IMP_LCTR_RESP_IRD)[24] <- "IRDGBPSPOT_NO"
colnames(g_COIRF_NO_IMP_LCTR_RESP_IRD)[14] <- "Upper_1_USD_NO"
colnames(g_COIRF_NO_IMP_LCTR_RESP_IRD)[16] <- "Lower_1_USD_NO"
colnames(g_COIRF_NO_IMP_LCTR_RESP_IRD)[17] <- "Upper_1_EUR_NO"
colnames(g_COIRF_NO_IMP_LCTR_RESP_IRD)[19] <- "Lower_1_EUR_NO"
colnames(g_COIRF_NO_IMP_LCTR_RESP_IRD)[20] <- "Upper_1_JPY_NO"
colnames(g_COIRF_NO_IMP_LCTR_RESP_IRD)[22] <- "Lower_1_JPY_NO"
colnames(g_COIRF_NO_IMP_LCTR_RESP_IRD)[23] <- "Upper_1_GBP_NO"
colnames(g_COIRF_NO_IMP_LCTR_RESP_IRD)[25] <- "Lower_1_GBP_NO"

g1_COIRF_NO_IMP_LCTR_RESP_IRD <-
  ggplot(g_COIRF_NO_IMP_LCTR_RESP_IRD, aes(x = Steps)) + 
  geom_line(aes(y = Upper_1_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = IRDUSDSPOT, color = "red"), size = 1) +
  geom_line(aes(y = Lower_1_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_1_EUR, color = "red"), linetype = "dashed") +
  geom_line(aes(y = IRDEURSPOT, color = "red"), size = 1) +
  geom_line(aes(y = Lower_1_EUR, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_1_JPY, color = "red"), linetype = "dashed") +
  geom_line(aes(y = IRDJPYSPOT, color = "red"), size = 1) +
  geom_line(aes(y = Lower_1_JPY, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_1_GBP, color = "red"), linetype = "dashed") +
  geom_line(aes(y = IRDGBPSPOT, color = "red"), size = 1) +
  geom_line(aes(y = Lower_1_GBP, color = "red"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_1_USD, ymax = Upper_1_USD), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_1_EUR, ymax = Upper_1_EUR), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_1_JPY, ymax = Upper_1_JPY), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_1_GBP, ymax = Upper_1_GBP), fill = "red", alpha = 1/30) +
  geom_line(aes(y = Upper_1_USD_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = IRDUSDSPOT_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_1_USD_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_1_EUR_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = IRDEURSPOT_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_1_EUR_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_1_JPY_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = IRDJPYSPOT_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_1_JPY_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_1_GBP_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = IRDGBPSPOT_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_1_GBP_NO, color = "black"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_1_USD_NO, ymax = Upper_1_USD_NO), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_1_EUR_NO, ymax = Upper_1_EUR_NO), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_1_JPY_NO, ymax = Upper_1_JPY_NO), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_1_GBP_NO, ymax = Upper_1_GBP_NO), fill = "black", alpha = 1/30) +
  scale_colour_manual("", values = c("red", "red", "red", "red", "red", "red",
                                     "red", "red", "red", "red", "red", "red",
                                     "black", "black", "black", "black", "black", "black",
                                     "black", "black", "black", "black", "black", "black"),
                      breaks = c("red", "red", "red", "red", "red", "red",
                                 "red", "red", "red", "red", "red", "red",
                                 "black", "black", "black", "black", "black", "black",
                                 "black", "black", "black", "black", "black", "black"),
                      labels = c("USD", "USD", "USD", "EUR", "EUR", "EUR",
                                 "JPY", "JPY", "JPY", "GBP", "GBP", "GBP",
                                 "USD", "USD", "USD", "EUR", "EUR", "EUR",
                                 "JPY", "JPY", "JPY", "GBP", "GBP", "GBP")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10", size = 11),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 11)) + 
  ggtitle(expression(paste("Interest rate differential (", italic("IRD"[i]), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# RESPONSE LVIX ####

g_COIRF_NO_IMP_LCTR_RESP_LVIX <- cbind(select(COIRF_USD_IMP_LCTR, Steps, Upper_2_USD, LVIX_USD, Lower_2_USD), 
                                       select(COIRF_EUR_IMP_LCTR, Upper_2_EUR, LVIX_EUR, Lower_2_EUR),
                                       select(COIRF_JPY_IMP_LCTR, Upper_2_JPY, LVIX_JPY, Lower_2_JPY),
                                       select(COIRF_GBP_IMP_LCTR, Upper_2_GBP, LVIX_GBP, Lower_2_GBP),
                                       select(COIRF_NO_USD_IMP_LCTR, Upper_2_USD, LVIX_USD, Lower_2_USD),
                                       select(COIRF_NO_EUR_IMP_LCTR, Upper_2_EUR, LVIX_EUR, Lower_2_EUR),
                                       select(COIRF_NO_JPY_IMP_LCTR, Upper_2_JPY, LVIX_JPY, Lower_2_JPY),
                                       select(COIRF_NO_GBP_IMP_LCTR, Upper_2_GBP, LVIX_GBP, Lower_2_GBP))

colnames(g_COIRF_NO_IMP_LCTR_RESP_LVIX)[15] <- "LVIX_USD_NO"
colnames(g_COIRF_NO_IMP_LCTR_RESP_LVIX)[18] <- "LVIX_EUR_NO"
colnames(g_COIRF_NO_IMP_LCTR_RESP_LVIX)[21] <- "LVIX_JPY_NO"
colnames(g_COIRF_NO_IMP_LCTR_RESP_LVIX)[24] <- "LVIX_GBP_NO"
colnames(g_COIRF_NO_IMP_LCTR_RESP_LVIX)[14] <- "Upper_2_USD_NO"
colnames(g_COIRF_NO_IMP_LCTR_RESP_LVIX)[16] <- "Lower_2_USD_NO"
colnames(g_COIRF_NO_IMP_LCTR_RESP_LVIX)[17] <- "Upper_2_EUR_NO"
colnames(g_COIRF_NO_IMP_LCTR_RESP_LVIX)[19] <- "Lower_2_EUR_NO"
colnames(g_COIRF_NO_IMP_LCTR_RESP_LVIX)[20] <- "Upper_2_JPY_NO"
colnames(g_COIRF_NO_IMP_LCTR_RESP_LVIX)[22] <- "Lower_2_JPY_NO"
colnames(g_COIRF_NO_IMP_LCTR_RESP_LVIX)[23] <- "Upper_2_GBP_NO"
colnames(g_COIRF_NO_IMP_LCTR_RESP_LVIX)[25] <- "Lower_2_GBP_NO"

g1_COIRF_NO_IMP_LCTR_RESP_LVIX <-
  ggplot(g_COIRF_NO_IMP_LCTR_RESP_LVIX, aes(x = Steps)) + 
  geom_line(aes(y = Upper_2_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LVIX_USD, color = "red"), size = 1) +
  geom_line(aes(y = Lower_2_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_2_EUR, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LVIX_EUR, color = "red"), size = 1) +
  geom_line(aes(y = Lower_2_EUR, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_2_JPY, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LVIX_JPY, color = "red"), size = 1) +
  geom_line(aes(y = Lower_2_JPY, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_2_GBP, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LVIX_GBP, color = "red"), size = 1) +
  geom_line(aes(y = Lower_2_GBP, color = "red"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_2_USD, ymax = Upper_2_USD), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_2_EUR, ymax = Upper_2_EUR), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_2_JPY, ymax = Upper_2_JPY), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_2_GBP, ymax = Upper_2_GBP), fill = "red", alpha = 1/30) +
  geom_line(aes(y = Upper_2_USD_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LVIX_USD_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_2_USD_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_2_EUR_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LVIX_EUR_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_2_EUR_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_2_JPY_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LVIX_JPY_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_2_JPY_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_2_GBP_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LVIX_GBP_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_2_GBP_NO, color = "black"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_2_USD_NO, ymax = Upper_2_USD_NO), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_2_EUR_NO, ymax = Upper_2_EUR_NO), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_2_JPY_NO, ymax = Upper_2_JPY_NO), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_2_GBP_NO, ymax = Upper_2_GBP_NO), fill = "black", alpha = 1/30) +
  scale_colour_manual("", values = c("red", "red", "red", "red", "red", "red",
                                     "red", "red", "red", "red", "red", "red",
                                     "black", "black", "black", "black", "black", "black",
                                     "black", "black", "black", "black", "black", "black"),
                      breaks = c("red", "red", "red", "red", "red", "red",
                                 "red", "red", "red", "red", "red", "red",
                                 "black", "black", "black", "black", "black", "black",
                                 "black", "black", "black", "black", "black", "black"),
                      labels = c("USD", "USD", "USD", "EUR", "EUR", "EUR",
                                 "JPY", "JPY", "JPY", "GBP", "GBP", "GBP",
                                 "USD", "USD", "USD", "EUR", "EUR", "EUR",
                                 "JPY", "JPY", "JPY", "GBP", "GBP", "GBP")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10", size = 11),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 11)) + 
  ggtitle(expression(paste("Market sentiment (", italic("VIX"), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# RESPONSE LER ####

g_COIRF_NO_IMP_LCTR_RESP_LER <- cbind(select(COIRF_USD_IMP_LCTR, Steps, Upper_4_USD, LUSDCHF, Lower_4_USD),
                                      select(COIRF_EUR_IMP_LCTR, Upper_4_EUR, LEURCHF, Lower_4_EUR),
                                      select(COIRF_JPY_IMP_LCTR, Upper_4_JPY, LJPYCHF, Lower_4_JPY),
                                      select(COIRF_GBP_IMP_LCTR, Upper_4_GBP, LGBPCHF, Lower_4_GBP),
                                      select(COIRF_NO_USD_IMP_LCTR, Upper_4_USD, LUSDCHF, Lower_4_USD),
                                      select(COIRF_NO_EUR_IMP_LCTR, Upper_4_EUR, LEURCHF, Lower_4_EUR),
                                      select(COIRF_NO_JPY_IMP_LCTR, Upper_4_JPY, LJPYCHF, Lower_4_JPY),
                                      select(COIRF_NO_GBP_IMP_LCTR, Upper_4_GBP, LGBPCHF, Lower_4_GBP))

colnames(g_COIRF_NO_IMP_LCTR_RESP_LER)[15] <- "LUSDCHF_NO"
colnames(g_COIRF_NO_IMP_LCTR_RESP_LER)[18] <- "LEURCHF_NO"
colnames(g_COIRF_NO_IMP_LCTR_RESP_LER)[21] <- "LJPYCHF_NO"
colnames(g_COIRF_NO_IMP_LCTR_RESP_LER)[24] <- "LGBPCHF_NO"
colnames(g_COIRF_NO_IMP_LCTR_RESP_LER)[14] <- "Upper_4_USD_NO"
colnames(g_COIRF_NO_IMP_LCTR_RESP_LER)[16] <- "Lower_4_USD_NO"
colnames(g_COIRF_NO_IMP_LCTR_RESP_LER)[17] <- "Upper_4_EUR_NO"
colnames(g_COIRF_NO_IMP_LCTR_RESP_LER)[19] <- "Lower_4_EUR_NO"
colnames(g_COIRF_NO_IMP_LCTR_RESP_LER)[20] <- "Upper_4_JPY_NO"
colnames(g_COIRF_NO_IMP_LCTR_RESP_LER)[22] <- "Lower_4_JPY_NO"
colnames(g_COIRF_NO_IMP_LCTR_RESP_LER)[23] <- "Upper_4_GBP_NO"
colnames(g_COIRF_NO_IMP_LCTR_RESP_LER)[25] <- "Lower_4_GBP_NO"

g1_COIRF_NO_IMP_LCTR_RESP_LER <-
  ggplot(g_COIRF_NO_IMP_LCTR_RESP_LER, aes(x = Steps)) + 
  geom_line(aes(y = Upper_4_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LUSDCHF, color = "red"), size = 1) +
  geom_line(aes(y = Lower_4_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_4_EUR, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LEURCHF, color = "red"), size = 1) +
  geom_line(aes(y = Lower_4_EUR, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_4_JPY, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LJPYCHF, color = "red"), size = 1) +
  geom_line(aes(y = Lower_4_JPY, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_4_GBP, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LGBPCHF, color = "red"), size = 1) +
  geom_line(aes(y = Lower_4_GBP, color = "red"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_4_USD, ymax = Upper_4_USD), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_4_EUR, ymax = Upper_4_EUR), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_4_JPY, ymax = Upper_4_JPY), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_4_GBP, ymax = Upper_4_GBP), fill = "red", alpha = 1/30) +
  geom_line(aes(y = Upper_4_USD_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LUSDCHF_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_4_USD_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_4_EUR_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LEURCHF_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_4_EUR_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_4_JPY_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LJPYCHF_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_4_JPY_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_4_GBP_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LGBPCHF_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_4_GBP_NO, color = "black"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_4_USD_NO, ymax = Upper_4_USD_NO), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_4_EUR_NO, ymax = Upper_4_EUR_NO), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_4_JPY_NO, ymax = Upper_4_JPY_NO), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_4_GBP_NO, ymax = Upper_4_GBP_NO), fill = "black", alpha = 1/30) +
  scale_colour_manual("", values = c("red", "red", "red", "red", "red", "red",
                                     "red", "red", "red", "red", "red", "red",
                                     "black", "black", "black", "black", "black", "black",
                                     "black", "black", "black", "black", "black", "black"),
                      breaks = c("red", "red", "red", "red", "red", "red",
                                 "red", "red", "red", "red", "red", "red",
                                 "black", "black", "black", "black", "black", "black",
                                 "black", "black", "black", "black", "black", "black"),
                      labels = c("USD", "USD", "USD", "EUR", "EUR", "EUR",
                                 "JPY", "JPY", "JPY", "GBP", "GBP", "GBP",
                                 "USD", "USD", "USD", "EUR", "EUR", "EUR",
                                 "JPY", "JPY", "JPY", "GBP", "GBP", "GBP")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10", size = 11),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 11)) + 
  ggtitle(expression(paste("Exchange rate (", italic("ER"[i]), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# RESPONSE LFSM ####

g_COIRF_NO_IMP_LCTR_RESP_LFSM <- cbind(select(COIRF_USD_IMP_LCTR, Steps, Upper_5_USD, LSMUSD_USD, Lower_5_USD),
                                       select(COIRF_EUR_IMP_LCTR, Upper_5_EUR, LSMEUR_EUR, Lower_5_EUR),
                                       select(COIRF_JPY_IMP_LCTR, Upper_5_JPY, LSMJPY_JPY, Lower_5_JPY),
                                       select(COIRF_GBP_IMP_LCTR, Upper_5_GBP, LSMGBP_GBP, Lower_5_GBP),
                                       select(COIRF_NO_USD_IMP_LCTR, Upper_5_USD, LSMUSD_USD, Lower_5_USD),
                                       select(COIRF_NO_EUR_IMP_LCTR, Upper_5_EUR, LSMEUR_EUR, Lower_5_EUR),
                                       select(COIRF_NO_JPY_IMP_LCTR, Upper_5_JPY, LSMJPY_JPY, Lower_5_JPY),
                                       select(COIRF_NO_GBP_IMP_LCTR, Upper_5_GBP, LSMGBP_GBP, Lower_5_GBP))

colnames(g_COIRF_NO_IMP_LCTR_RESP_LFSM)[15] <- "LSMUSD_USD_NO"
colnames(g_COIRF_NO_IMP_LCTR_RESP_LFSM)[18] <- "LSMEUR_EUR_NO"
colnames(g_COIRF_NO_IMP_LCTR_RESP_LFSM)[21] <- "LSMJPY_JPY_NO"
colnames(g_COIRF_NO_IMP_LCTR_RESP_LFSM)[24] <- "LSMGBP_GBP_NO"
colnames(g_COIRF_NO_IMP_LCTR_RESP_LFSM)[14] <- "Upper_5_USD_NO"
colnames(g_COIRF_NO_IMP_LCTR_RESP_LFSM)[16] <- "Lower_5_USD_NO"
colnames(g_COIRF_NO_IMP_LCTR_RESP_LFSM)[17] <- "Upper_5_EUR_NO"
colnames(g_COIRF_NO_IMP_LCTR_RESP_LFSM)[19] <- "Lower_5_EUR_NO"
colnames(g_COIRF_NO_IMP_LCTR_RESP_LFSM)[20] <- "Upper_5_JPY_NO"
colnames(g_COIRF_NO_IMP_LCTR_RESP_LFSM)[22] <- "Lower_5_JPY_NO"
colnames(g_COIRF_NO_IMP_LCTR_RESP_LFSM)[23] <- "Upper_5_GBP_NO"
colnames(g_COIRF_NO_IMP_LCTR_RESP_LFSM)[25] <- "Lower_5_GBP_NO"

g1_COIRF_NO_IMP_LCTR_RESP_LFSM <-
  ggplot(g_COIRF_NO_IMP_LCTR_RESP_LFSM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_5_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LSMUSD_USD, color = "red"), size = 1) +
  geom_line(aes(y = Lower_5_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_5_EUR, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LSMEUR_EUR, color = "red"), size = 1) +
  geom_line(aes(y = Lower_5_EUR, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_5_JPY, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LSMJPY_JPY, color = "red"), size = 1) +
  geom_line(aes(y = Lower_5_JPY, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_5_GBP, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LSMGBP_GBP, color = "red"), size = 1) +
  geom_line(aes(y = Lower_5_GBP, color = "red"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_5_USD, ymax = Upper_5_USD), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_5_EUR, ymax = Upper_5_EUR), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_5_JPY, ymax = Upper_5_JPY), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_5_GBP, ymax = Upper_5_GBP), fill = "red", alpha = 1/30) +
  geom_line(aes(y = Upper_5_USD_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSMUSD_USD_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_5_USD_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_5_EUR_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSMEUR_EUR_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_5_EUR_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_5_JPY_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSMJPY_JPY_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_5_JPY_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_5_GBP_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSMGBP_GBP_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_5_GBP_NO, color = "black"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_5_USD_NO, ymax = Upper_5_USD_NO), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_5_EUR_NO, ymax = Upper_5_EUR_NO), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_5_JPY_NO, ymax = Upper_5_JPY_NO), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_5_GBP_NO, ymax = Upper_5_GBP_NO), fill = "black", alpha = 1/30) +
  scale_colour_manual("", values = c("red", "red", "red", "red", "red", "red",
                                     "red", "red", "red", "red", "red", "red",
                                     "black", "black", "black", "black", "black", "black",
                                     "black", "black", "black", "black", "black", "black"),
                      breaks = c("red", "red", "red", "red", "red", "red",
                                 "red", "red", "red", "red", "red", "red",
                                 "black", "black", "black", "black", "black", "black",
                                 "black", "black", "black", "black", "black", "black"),
                      labels = c("USD", "USD", "USD", "EUR", "EUR", "EUR",
                                 "JPY", "JPY", "JPY", "GBP", "GBP", "GBP",
                                 "USD", "USD", "USD", "EUR", "EUR", "EUR",
                                 "JPY", "JPY", "JPY", "GBP", "GBP", "GBP")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10", size = 11),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 11)) + 
  ggtitle(expression(paste("Foreign stock market (", italic("FSM"[i]), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# RESPONSE LSM ####

g_COIRF_NO_IMP_LCTR_RESP_LSM <- cbind(select(COIRF_USD_IMP_LCTR, Steps, Upper_6_USD, LSM_USD, Lower_6_USD), 
                                      select(COIRF_EUR_IMP_LCTR, Upper_6_EUR, LSM_EUR, Lower_6_EUR),
                                      select(COIRF_JPY_IMP_LCTR, Upper_6_JPY, LSM_JPY, Lower_6_JPY),
                                      select(COIRF_GBP_IMP_LCTR, Upper_6_GBP, LSM_GBP, Lower_6_GBP),
                                      select(COIRF_NO_USD_IMP_LCTR, Upper_6_USD, LSM_USD, Lower_6_USD),
                                      select(COIRF_NO_EUR_IMP_LCTR, Upper_6_EUR, LSM_EUR, Lower_6_EUR),
                                      select(COIRF_NO_JPY_IMP_LCTR, Upper_6_JPY, LSM_JPY, Lower_6_JPY),
                                      select(COIRF_NO_GBP_IMP_LCTR, Upper_6_GBP, LSM_GBP, Lower_6_GBP))

colnames(g_COIRF_NO_IMP_LCTR_RESP_LSM)[15] <- "LSM_USD_NO"
colnames(g_COIRF_NO_IMP_LCTR_RESP_LSM)[18] <- "LSM_EUR_NO"
colnames(g_COIRF_NO_IMP_LCTR_RESP_LSM)[21] <- "LSM_JPY_NO"
colnames(g_COIRF_NO_IMP_LCTR_RESP_LSM)[24] <- "LSM_GBP_NO"
colnames(g_COIRF_NO_IMP_LCTR_RESP_LSM)[14] <- "Upper_6_USD_NO"
colnames(g_COIRF_NO_IMP_LCTR_RESP_LSM)[16] <- "Lower_6_USD_NO"
colnames(g_COIRF_NO_IMP_LCTR_RESP_LSM)[17] <- "Upper_6_EUR_NO"
colnames(g_COIRF_NO_IMP_LCTR_RESP_LSM)[19] <- "Lower_6_EUR_NO"
colnames(g_COIRF_NO_IMP_LCTR_RESP_LSM)[20] <- "Upper_6_JPY_NO"
colnames(g_COIRF_NO_IMP_LCTR_RESP_LSM)[22] <- "Lower_6_JPY_NO"
colnames(g_COIRF_NO_IMP_LCTR_RESP_LSM)[23] <- "Upper_6_GBP_NO"
colnames(g_COIRF_NO_IMP_LCTR_RESP_LSM)[25] <- "Lower_6_GBP_NO"

g1_COIRF_NO_IMP_LCTR_RESP_LSM <-
  ggplot(g_COIRF_NO_IMP_LCTR_RESP_LSM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_6_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LSM_USD, color = "red"), size = 1) +
  geom_line(aes(y = Lower_6_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_6_EUR, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LSM_EUR, color = "red"), size = 1) +
  geom_line(aes(y = Lower_6_EUR, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_6_JPY, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LSM_JPY, color = "red"), size = 1) +
  geom_line(aes(y = Lower_6_JPY, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_6_GBP, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LSM_GBP, color = "red"), size = 1) +
  geom_line(aes(y = Lower_6_GBP, color = "red"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_6_USD, ymax = Upper_6_USD), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_6_EUR, ymax = Upper_6_EUR), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_6_JPY, ymax = Upper_6_JPY), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_6_GBP, ymax = Upper_6_GBP), fill = "red", alpha = 1/30) +
  geom_line(aes(y = Upper_6_USD_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSM_USD_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_6_USD_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_6_EUR_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSM_EUR_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_6_EUR_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_6_JPY_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSM_JPY_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_6_JPY_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_6_GBP_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSM_GBP_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_6_GBP_NO, color = "black"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_6_USD_NO, ymax = Upper_6_USD_NO), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_6_EUR_NO, ymax = Upper_6_EUR_NO), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_6_JPY_NO, ymax = Upper_6_JPY_NO), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_6_GBP_NO, ymax = Upper_6_GBP_NO), fill = "black", alpha = 1/30) +
  scale_colour_manual("", values = c("red", "red", "red", "red", "red", "red",
                                     "red", "red", "red", "red", "red", "red",
                                     "black", "black", "black", "black", "black", "black",
                                     "black", "black", "black", "black", "black", "black"),
                      breaks = c("red", "red", "red", "red", "red", "red",
                                 "red", "red", "red", "red", "red", "red",
                                 "black", "black", "black", "black", "black", "black",
                                 "black", "black", "black", "black", "black", "black"),
                      labels = c("USD", "USD", "USD", "EUR", "EUR", "EUR",
                                 "JPY", "JPY", "JPY", "GBP", "GBP", "GBP",
                                 "USD", "USD", "USD", "EUR", "EUR", "EUR",
                                 "JPY", "JPY", "JPY", "GBP", "GBP", "GBP")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10", size = 11),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 11)) + 
  ggtitle(expression(paste("Swiss stock market (", italic("SM"), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# EXTRACT LEGEND ####

gCOIRF_NO40_legend <- 
  ggplot(g_COIRF_NO_IMP_LCTR_RESP_LSM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_6_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LSM_USD, color = "black"), size = 1) +
  scale_colour_manual("", values = c("red", "black"),
                      breaks = c("red", "black"),
                      labels = c("Original ordering", "New ordering")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  theme(text = element_text(family = "LM Roman 10", size = 11),
        legend.position = "bottom", legend.direction = "horizontal",
        legend.background = element_blank(),
        legend.margin = margin(t = 0, unit='cm'),
        panel.grid.minor = element_blank(),
        axis.title = element_blank(),
        legend.text = element_text(size = 10),
        plot.title = element_text(hjust = 0.5, size = 11)) + 
  ggtitle(expression(paste("Swiss stock market (", italic("SM"), ")")))

gCOIRF_NO40_legend <- get_legend(gCOIRF_NO40_legend)

# MERGE PLOTS ####

gCOIRF_NO40_temp1 <- plot_grid(g1_COIRF_NO_IMP_LCTR_RESP_IRD, g1_COIRF_NO_IMP_LCTR_RESP_LVIX, g1_COIRF_NO_IMP_LCTR_RESP_LER, ncol = 3, align = "hv")
gCOIRF_NO40_temp2 <- plot_grid(NULL, g1_COIRF_NO_IMP_LCTR_RESP_LFSM, g1_COIRF_NO_IMP_LCTR_RESP_LSM, NULL, ncol = 4, rel_widths = c(0.17,0.33,0.33,0.17))
gCOIRF_NO40 <- plot_grid(gCOIRF_NO40_temp1, gCOIRF_NO40_temp2, ncol = 1)
gCOIRF_NO40 <- plot_grid(gCOIRF_NO40, gCOIRF_NO40_legend, ncol = 1, rel_heights = c(1, 0.05))
print(gCOIRF_NO40)
ggsave(filename = "gCOIRF_NO40.png", gCOIRF_NO40,
       width = 10, height = 5, dpi = 600, units = "in", device='png')

## RESPONSE LCTR ####
# IMPULSE INTEREST RATE DIFFERENTIAL ####

g_COIRF_NO_RESP_LCTR_IMP_IRD <- cbind(select(COIRF_USD_IMP_IRDUSDSPOT, Steps, Upper_3_USD, LCTR_USD, Lower_3_USD),
                                      select(COIRF_EUR_IMP_IRDEURSPOT, Upper_3_EUR, LCTR_EUR, Lower_3_EUR),
                                      select(COIRF_JPY_IMP_IRDJPYSPOT, Upper_3_JPY, LCTR_JPY, Lower_3_JPY),
                                      select(COIRF_GBP_IMP_IRDGBPSPOT, Upper_3_GBP, LCTR_GBP, Lower_3_GBP),
                                      select(COIRF_NO_USD_IMP_IRDUSDSPOT, Upper_3_USD, LCTR_USD, Lower_3_USD),
                                      select(COIRF_NO_EUR_IMP_IRDEURSPOT, Upper_3_EUR, LCTR_EUR, Lower_3_EUR),
                                      select(COIRF_NO_JPY_IMP_IRDJPYSPOT, Upper_3_JPY, LCTR_JPY, Lower_3_JPY),
                                      select(COIRF_NO_GBP_IMP_IRDGBPSPOT, Upper_3_GBP, LCTR_GBP, Lower_3_GBP))

colnames(g_COIRF_NO_RESP_LCTR_IMP_IRD)[15] <- "LCTR_USD_NO"
colnames(g_COIRF_NO_RESP_LCTR_IMP_IRD)[18] <- "LCTR_EUR_NO"
colnames(g_COIRF_NO_RESP_LCTR_IMP_IRD)[21] <- "LCTR_JPY_NO"
colnames(g_COIRF_NO_RESP_LCTR_IMP_IRD)[24] <- "LCTR_GBP_NO"
colnames(g_COIRF_NO_RESP_LCTR_IMP_IRD)[14] <- "Upper_3_USD_NO"
colnames(g_COIRF_NO_RESP_LCTR_IMP_IRD)[16] <- "Lower_3_USD_NO"
colnames(g_COIRF_NO_RESP_LCTR_IMP_IRD)[17] <- "Upper_3_EUR_NO"
colnames(g_COIRF_NO_RESP_LCTR_IMP_IRD)[19] <- "Lower_3_EUR_NO"
colnames(g_COIRF_NO_RESP_LCTR_IMP_IRD)[20] <- "Upper_3_JPY_NO"
colnames(g_COIRF_NO_RESP_LCTR_IMP_IRD)[22] <- "Lower_3_JPY_NO"
colnames(g_COIRF_NO_RESP_LCTR_IMP_IRD)[23] <- "Upper_3_GBP_NO"
colnames(g_COIRF_NO_RESP_LCTR_IMP_IRD)[25] <- "Lower_3_GBP_NO"

g1_COIRF_NO_RESP_LCTR_IMP_IRD <-
  ggplot(g_COIRF_NO_RESP_LCTR_IMP_IRD, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LCTR_USD, color = "red"), size = 1) +
  geom_line(aes(y = Lower_3_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_EUR, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LCTR_EUR, color = "red"), size = 1) +
  geom_line(aes(y = Lower_3_EUR, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_JPY, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LCTR_JPY, color = "red"), size = 1) +
  geom_line(aes(y = Lower_3_JPY, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_GBP, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LCTR_GBP, color = "red"), size = 1) +
  geom_line(aes(y = Lower_3_GBP, color = "red"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_USD, ymax = Upper_3_USD), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_EUR, ymax = Upper_3_EUR), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_JPY, ymax = Upper_3_JPY), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_GBP, ymax = Upper_3_GBP), fill = "red", alpha = 1/30) +
  geom_line(aes(y = Upper_3_USD_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LCTR_USD_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_USD_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_EUR_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LCTR_EUR_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_EUR_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_JPY_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LCTR_JPY_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_JPY_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_GBP_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LCTR_GBP_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_GBP_NO, color = "black"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_USD_NO, ymax = Upper_3_USD_NO), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_EUR_NO, ymax = Upper_3_EUR_NO), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_JPY_NO, ymax = Upper_3_JPY_NO), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_GBP_NO, ymax = Upper_3_GBP_NO), fill = "black", alpha = 1/30) +
  scale_colour_manual("", values = c("red", "red", "red", "red", "red", "red",
                                     "red", "red", "red", "red", "red", "red",
                                     "black", "black", "black", "black", "black", "black",
                                     "black", "black", "black", "black", "black", "black"),
                      breaks = c("red", "red", "red", "red", "red", "red",
                                 "red", "red", "red", "red", "red", "red",
                                 "black", "black", "black", "black", "black", "black",
                                 "black", "black", "black", "black", "black", "black"),
                      labels = c("USD", "USD", "USD", "EUR", "EUR", "EUR",
                                 "JPY", "JPY", "JPY", "GBP", "GBP", "GBP",
                                 "USD", "USD", "USD", "EUR", "EUR", "EUR",
                                 "JPY", "JPY", "JPY", "GBP", "GBP", "GBP")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10", size = 11),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 11)) + 
  ggtitle(expression(paste("Interest rate differential (", italic("IRD"[i]), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# IMPULSE LVIX ####

g_COIRF_NO_RESP_LCTR_IMP_LVIX <- cbind(select(COIRF_USD_IMP_LVIX, Steps, Upper_3_USD, LCTR_USD, Lower_3_USD), 
                                       select(COIRF_EUR_IMP_LVIX, Upper_3_EUR, LCTR_EUR, Lower_3_EUR),
                                       select(COIRF_JPY_IMP_LVIX, Upper_3_JPY, LCTR_JPY, Lower_3_JPY),
                                       select(COIRF_GBP_IMP_LVIX, Upper_3_GBP, LCTR_GBP, Lower_3_GBP),
                                       select(COIRF_NO_USD_IMP_LVIX, Upper_3_USD, LCTR_USD, Lower_3_USD),
                                       select(COIRF_NO_EUR_IMP_LVIX, Upper_3_EUR, LCTR_EUR, Lower_3_EUR),
                                       select(COIRF_NO_JPY_IMP_LVIX, Upper_3_JPY, LCTR_JPY, Lower_3_JPY),
                                       select(COIRF_NO_GBP_IMP_LVIX, Upper_3_GBP, LCTR_GBP, Lower_3_GBP))

colnames(g_COIRF_NO_RESP_LCTR_IMP_LVIX)[15] <- "LCTR_USD_NO"
colnames(g_COIRF_NO_RESP_LCTR_IMP_LVIX)[18] <- "LCTR_EUR_NO"
colnames(g_COIRF_NO_RESP_LCTR_IMP_LVIX)[21] <- "LCTR_JPY_NO"
colnames(g_COIRF_NO_RESP_LCTR_IMP_LVIX)[24] <- "LCTR_GBP_NO"
colnames(g_COIRF_NO_RESP_LCTR_IMP_LVIX)[14] <- "Upper_3_USD_NO"
colnames(g_COIRF_NO_RESP_LCTR_IMP_LVIX)[16] <- "Lower_3_USD_NO"
colnames(g_COIRF_NO_RESP_LCTR_IMP_LVIX)[17] <- "Upper_3_EUR_NO"
colnames(g_COIRF_NO_RESP_LCTR_IMP_LVIX)[19] <- "Lower_3_EUR_NO"
colnames(g_COIRF_NO_RESP_LCTR_IMP_LVIX)[20] <- "Upper_3_JPY_NO"
colnames(g_COIRF_NO_RESP_LCTR_IMP_LVIX)[22] <- "Lower_3_JPY_NO"
colnames(g_COIRF_NO_RESP_LCTR_IMP_LVIX)[23] <- "Upper_3_GBP_NO"
colnames(g_COIRF_NO_RESP_LCTR_IMP_LVIX)[25] <- "Lower_3_GBP_NO"

g1_COIRF_NO_RESP_LCTR_IMP_LVIX <-
  ggplot(g_COIRF_NO_RESP_LCTR_IMP_LVIX, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LCTR_USD, color = "red"), size = 1) +
  geom_line(aes(y = Lower_3_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_EUR, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LCTR_EUR, color = "red"), size = 1) +
  geom_line(aes(y = Lower_3_EUR, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_JPY, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LCTR_JPY, color = "red"), size = 1) +
  geom_line(aes(y = Lower_3_JPY, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_GBP, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LCTR_GBP, color = "red"), size = 1) +
  geom_line(aes(y = Lower_3_GBP, color = "red"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_USD, ymax = Upper_3_USD), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_EUR, ymax = Upper_3_EUR), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_JPY, ymax = Upper_3_JPY), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_GBP, ymax = Upper_3_GBP), fill = "red", alpha = 1/30) +
  geom_line(aes(y = Upper_3_USD_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LCTR_USD_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_USD_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_EUR_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LCTR_EUR_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_EUR_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_JPY_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LCTR_JPY_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_JPY_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_GBP_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LCTR_GBP_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_GBP_NO, color = "black"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_USD_NO, ymax = Upper_3_USD_NO), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_EUR_NO, ymax = Upper_3_EUR_NO), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_JPY_NO, ymax = Upper_3_JPY_NO), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_GBP_NO, ymax = Upper_3_GBP_NO), fill = "black", alpha = 1/30) +
  scale_colour_manual("", values = c("red", "red", "red", "red", "red", "red",
                                     "red", "red", "red", "red", "red", "red",
                                     "black", "black", "black", "black", "black", "black",
                                     "black", "black", "black", "black", "black", "black"),
                      breaks = c("red", "red", "red", "red", "red", "red",
                                 "red", "red", "red", "red", "red", "red",
                                 "black", "black", "black", "black", "black", "black",
                                 "black", "black", "black", "black", "black", "black"),
                      labels = c("USD", "USD", "USD", "EUR", "EUR", "EUR",
                                 "JPY", "JPY", "JPY", "GBP", "GBP", "GBP",
                                 "USD", "USD", "USD", "EUR", "EUR", "EUR",
                                 "JPY", "JPY", "JPY", "GBP", "GBP", "GBP")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10", size = 11),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 11)) + 
  ggtitle(expression(paste("Market sentiment (", italic("VIX"), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# IMPULSE LER ####

g_COIRF_NO_RESP_LCTR_IMP_LER <- cbind(select(COIRF_USD_IMP_LUSDCHF, Steps, Upper_3_USD, LCTR_USD, Lower_3_USD),
                                      select(COIRF_EUR_IMP_LEURCHF, Upper_3_EUR, LCTR_EUR, Lower_3_EUR),
                                      select(COIRF_JPY_IMP_LJPYCHF, Upper_3_JPY, LCTR_JPY, Lower_3_JPY),
                                      select(COIRF_GBP_IMP_LGBPCHF, Upper_3_GBP, LCTR_GBP, Lower_3_GBP),
                                      select(COIRF_NO_USD_IMP_LUSDCHF, Upper_3_USD, LCTR_USD, Lower_3_USD),
                                      select(COIRF_NO_EUR_IMP_LEURCHF, Upper_3_EUR, LCTR_EUR, Lower_3_EUR),
                                      select(COIRF_NO_JPY_IMP_LJPYCHF, Upper_3_JPY, LCTR_JPY, Lower_3_JPY),
                                      select(COIRF_NO_GBP_IMP_LGBPCHF, Upper_3_GBP, LCTR_GBP, Lower_3_GBP))

colnames(g_COIRF_NO_RESP_LCTR_IMP_LER)[15] <- "LCTR_USD_NO"
colnames(g_COIRF_NO_RESP_LCTR_IMP_LER)[18] <- "LCTR_EUR_NO"
colnames(g_COIRF_NO_RESP_LCTR_IMP_LER)[21] <- "LCTR_JPY_NO"
colnames(g_COIRF_NO_RESP_LCTR_IMP_LER)[24] <- "LCTR_GBP_NO"
colnames(g_COIRF_NO_RESP_LCTR_IMP_LER)[14] <- "Upper_3_USD_NO"
colnames(g_COIRF_NO_RESP_LCTR_IMP_LER)[16] <- "Lower_3_USD_NO"
colnames(g_COIRF_NO_RESP_LCTR_IMP_LER)[17] <- "Upper_3_EUR_NO"
colnames(g_COIRF_NO_RESP_LCTR_IMP_LER)[19] <- "Lower_3_EUR_NO"
colnames(g_COIRF_NO_RESP_LCTR_IMP_LER)[20] <- "Upper_3_JPY_NO"
colnames(g_COIRF_NO_RESP_LCTR_IMP_LER)[22] <- "Lower_3_JPY_NO"
colnames(g_COIRF_NO_RESP_LCTR_IMP_LER)[23] <- "Upper_3_GBP_NO"
colnames(g_COIRF_NO_RESP_LCTR_IMP_LER)[25] <- "Lower_3_GBP_NO"

g1_COIRF_NO_RESP_LCTR_IMP_LER <-
  ggplot(g_COIRF_NO_RESP_LCTR_IMP_LER, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LCTR_USD, color = "red"), size = 1) +
  geom_line(aes(y = Lower_3_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_EUR, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LCTR_EUR, color = "red"), size = 1) +
  geom_line(aes(y = Lower_3_EUR, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_JPY, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LCTR_JPY, color = "red"), size = 1) +
  geom_line(aes(y = Lower_3_JPY, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_GBP, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LCTR_GBP, color = "red"), size = 1) +
  geom_line(aes(y = Lower_3_GBP, color = "red"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_USD, ymax = Upper_3_USD), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_EUR, ymax = Upper_3_EUR), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_JPY, ymax = Upper_3_JPY), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_GBP, ymax = Upper_3_GBP), fill = "red", alpha = 1/30) +
  geom_line(aes(y = Upper_3_USD_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LCTR_USD_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_USD_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_EUR_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LCTR_EUR_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_EUR_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_JPY_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LCTR_JPY_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_JPY_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_GBP_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LCTR_GBP_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_GBP_NO, color = "black"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_USD_NO, ymax = Upper_3_USD_NO), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_EUR_NO, ymax = Upper_3_EUR_NO), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_JPY_NO, ymax = Upper_3_JPY_NO), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_GBP_NO, ymax = Upper_3_GBP_NO), fill = "black", alpha = 1/30) +
  scale_colour_manual("", values = c("red", "red", "red", "red", "red", "red",
                                     "red", "red", "red", "red", "red", "red",
                                     "black", "black", "black", "black", "black", "black",
                                     "black", "black", "black", "black", "black", "black"),
                      breaks = c("red", "red", "red", "red", "red", "red",
                                 "red", "red", "red", "red", "red", "red",
                                 "black", "black", "black", "black", "black", "black",
                                 "black", "black", "black", "black", "black", "black"),
                      labels = c("USD", "USD", "USD", "EUR", "EUR", "EUR",
                                 "JPY", "JPY", "JPY", "GBP", "GBP", "GBP",
                                 "USD", "USD", "USD", "EUR", "EUR", "EUR",
                                 "JPY", "JPY", "JPY", "GBP", "GBP", "GBP")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10", size = 11),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 11)) + 
  ggtitle(expression(paste("Exchange rate (", italic("ER"[i]), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# IMPULSE LFSM ####

g_COIRF_NO_RESP_LCTR_IMP_LFSM <- cbind(select(COIRF_USD_IMP_LSMUSD, Steps, Upper_3_USD, LCTR_USD, Lower_3_USD),
                                       select(COIRF_EUR_IMP_LSMEUR, Upper_3_EUR, LCTR_EUR, Lower_3_EUR),
                                       select(COIRF_JPY_IMP_LSMJPY, Upper_3_JPY, LCTR_JPY, Lower_3_JPY),
                                       select(COIRF_GBP_IMP_LSMGBP, Upper_3_GBP, LCTR_GBP, Lower_3_GBP),
                                       select(COIRF_NO_USD_IMP_LSMUSD, Upper_3_USD, LCTR_USD, Lower_3_USD),
                                       select(COIRF_NO_EUR_IMP_LSMEUR, Upper_3_EUR, LCTR_EUR, Lower_3_EUR),
                                       select(COIRF_NO_JPY_IMP_LSMJPY, Upper_3_JPY, LCTR_JPY, Lower_3_JPY),
                                       select(COIRF_NO_GBP_IMP_LSMGBP, Upper_3_GBP, LCTR_GBP, Lower_3_GBP))

colnames(g_COIRF_NO_RESP_LCTR_IMP_LFSM)[15] <- "LCTR_USD_NO"
colnames(g_COIRF_NO_RESP_LCTR_IMP_LFSM)[18] <- "LCTR_EUR_NO"
colnames(g_COIRF_NO_RESP_LCTR_IMP_LFSM)[21] <- "LCTR_JPY_NO"
colnames(g_COIRF_NO_RESP_LCTR_IMP_LFSM)[24] <- "LCTR_GBP_NO"
colnames(g_COIRF_NO_RESP_LCTR_IMP_LFSM)[14] <- "Upper_3_USD_NO"
colnames(g_COIRF_NO_RESP_LCTR_IMP_LFSM)[16] <- "Lower_3_USD_NO"
colnames(g_COIRF_NO_RESP_LCTR_IMP_LFSM)[17] <- "Upper_3_EUR_NO"
colnames(g_COIRF_NO_RESP_LCTR_IMP_LFSM)[19] <- "Lower_3_EUR_NO"
colnames(g_COIRF_NO_RESP_LCTR_IMP_LFSM)[20] <- "Upper_3_JPY_NO"
colnames(g_COIRF_NO_RESP_LCTR_IMP_LFSM)[22] <- "Lower_3_JPY_NO"
colnames(g_COIRF_NO_RESP_LCTR_IMP_LFSM)[23] <- "Upper_3_GBP_NO"
colnames(g_COIRF_NO_RESP_LCTR_IMP_LFSM)[25] <- "Lower_3_GBP_NO"

g1_COIRF_NO_RESP_LCTR_IMP_LFSM <-
  ggplot(g_COIRF_NO_RESP_LCTR_IMP_LFSM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LCTR_USD, color = "red"), size = 1) +
  geom_line(aes(y = Lower_3_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_EUR, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LCTR_EUR, color = "red"), size = 1) +
  geom_line(aes(y = Lower_3_EUR, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_JPY, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LCTR_JPY, color = "red"), size = 1) +
  geom_line(aes(y = Lower_3_JPY, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_GBP, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LCTR_GBP, color = "red"), size = 1) +
  geom_line(aes(y = Lower_3_GBP, color = "red"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_USD, ymax = Upper_3_USD), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_EUR, ymax = Upper_3_EUR), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_JPY, ymax = Upper_3_JPY), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_GBP, ymax = Upper_3_GBP), fill = "red", alpha = 1/30) +
  geom_line(aes(y = Upper_3_USD_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LCTR_USD_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_USD_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_EUR_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LCTR_EUR_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_EUR_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_JPY_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LCTR_JPY_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_JPY_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_GBP_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LCTR_GBP_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_GBP_NO, color = "black"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_USD_NO, ymax = Upper_3_USD_NO), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_EUR_NO, ymax = Upper_3_EUR_NO), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_JPY_NO, ymax = Upper_3_JPY_NO), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_GBP_NO, ymax = Upper_3_GBP_NO), fill = "black", alpha = 1/30) +
  scale_colour_manual("", values = c("red", "red", "red", "red", "red", "red",
                                     "red", "red", "red", "red", "red", "red",
                                     "black", "black", "black", "black", "black", "black",
                                     "black", "black", "black", "black", "black", "black"),
                      breaks = c("red", "red", "red", "red", "red", "red",
                                 "red", "red", "red", "red", "red", "red",
                                 "black", "black", "black", "black", "black", "black",
                                 "black", "black", "black", "black", "black", "black"),
                      labels = c("USD", "USD", "USD", "EUR", "EUR", "EUR",
                                 "JPY", "JPY", "JPY", "GBP", "GBP", "GBP",
                                 "USD", "USD", "USD", "EUR", "EUR", "EUR",
                                 "JPY", "JPY", "JPY", "GBP", "GBP", "GBP")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10", size = 11),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 11)) + 
  ggtitle(expression(paste("Foreign stock market (", italic("FSM"[i]), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# IMPULSE LSM ####

g_COIRF_NO_RESP_LCTR_IMP_LSM <- cbind(select(COIRF_USD_IMP_LSM, Steps, Upper_3_USD, LCTR_USD, Lower_3_USD), 
                                      select(COIRF_EUR_IMP_LSM, Upper_3_EUR, LCTR_EUR, Lower_3_EUR),
                                      select(COIRF_JPY_IMP_LSM, Upper_3_JPY, LCTR_JPY, Lower_3_JPY),
                                      select(COIRF_GBP_IMP_LSM, Upper_3_GBP, LCTR_GBP, Lower_3_GBP),
                                      select(COIRF_NO_USD_IMP_LSM, Upper_3_USD, LCTR_USD, Lower_3_USD),
                                      select(COIRF_NO_EUR_IMP_LSM, Upper_3_EUR, LCTR_EUR, Lower_3_EUR),
                                      select(COIRF_NO_JPY_IMP_LSM, Upper_3_JPY, LCTR_JPY, Lower_3_JPY),
                                      select(COIRF_NO_GBP_IMP_LSM, Upper_3_GBP, LCTR_GBP, Lower_3_GBP))

colnames(g_COIRF_NO_RESP_LCTR_IMP_LSM)[15] <- "LCTR_USD_NO"
colnames(g_COIRF_NO_RESP_LCTR_IMP_LSM)[18] <- "LCTR_EUR_NO"
colnames(g_COIRF_NO_RESP_LCTR_IMP_LSM)[21] <- "LCTR_JPY_NO"
colnames(g_COIRF_NO_RESP_LCTR_IMP_LSM)[24] <- "LCTR_GBP_NO"
colnames(g_COIRF_NO_RESP_LCTR_IMP_LSM)[14] <- "Upper_3_USD_NO"
colnames(g_COIRF_NO_RESP_LCTR_IMP_LSM)[16] <- "Lower_3_USD_NO"
colnames(g_COIRF_NO_RESP_LCTR_IMP_LSM)[17] <- "Upper_3_EUR_NO"
colnames(g_COIRF_NO_RESP_LCTR_IMP_LSM)[19] <- "Lower_3_EUR_NO"
colnames(g_COIRF_NO_RESP_LCTR_IMP_LSM)[20] <- "Upper_3_JPY_NO"
colnames(g_COIRF_NO_RESP_LCTR_IMP_LSM)[22] <- "Lower_3_JPY_NO"
colnames(g_COIRF_NO_RESP_LCTR_IMP_LSM)[23] <- "Upper_3_GBP_NO"
colnames(g_COIRF_NO_RESP_LCTR_IMP_LSM)[25] <- "Lower_3_GBP_NO"

g1_COIRF_NO_RESP_LCTR_IMP_LSM <-
  ggplot(g_COIRF_NO_RESP_LCTR_IMP_LSM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LCTR_USD, color = "red"), size = 1) +
  geom_line(aes(y = Lower_3_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_EUR, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LCTR_EUR, color = "red"), size = 1) +
  geom_line(aes(y = Lower_3_EUR, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_JPY, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LCTR_JPY, color = "red"), size = 1) +
  geom_line(aes(y = Lower_3_JPY, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_GBP, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LCTR_GBP, color = "red"), size = 1) +
  geom_line(aes(y = Lower_3_GBP, color = "red"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_USD, ymax = Upper_3_USD), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_EUR, ymax = Upper_3_EUR), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_JPY, ymax = Upper_3_JPY), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_GBP, ymax = Upper_3_GBP), fill = "red", alpha = 1/30) +
  geom_line(aes(y = Upper_3_USD_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LCTR_USD_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_USD_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_EUR_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LCTR_EUR_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_EUR_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_JPY_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LCTR_JPY_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_JPY_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_GBP_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LCTR_GBP_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_GBP_NO, color = "black"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_USD_NO, ymax = Upper_3_USD_NO), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_EUR_NO, ymax = Upper_3_EUR_NO), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_JPY_NO, ymax = Upper_3_JPY_NO), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_GBP_NO, ymax = Upper_3_GBP_NO), fill = "black", alpha = 1/30) +
  scale_colour_manual("", values = c("red", "red", "red", "red", "red", "red",
                                     "red", "red", "red", "red", "red", "red",
                                     "black", "black", "black", "black", "black", "black",
                                     "black", "black", "black", "black", "black", "black"),
                      breaks = c("red", "red", "red", "red", "red", "red",
                                 "red", "red", "red", "red", "red", "red",
                                 "black", "black", "black", "black", "black", "black",
                                 "black", "black", "black", "black", "black", "black"),
                      labels = c("USD", "USD", "USD", "EUR", "EUR", "EUR",
                                 "JPY", "JPY", "JPY", "GBP", "GBP", "GBP",
                                 "USD", "USD", "USD", "EUR", "EUR", "EUR",
                                 "JPY", "JPY", "JPY", "GBP", "GBP", "GBP")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10", size = 11),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 11)) + 
  ggtitle(expression(paste("Swiss stock market (", italic("SM"), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# MERGE PLOTS ####

gCOIRF_NO40_RESP40_temp1 <- plot_grid(g1_COIRF_NO_RESP_LCTR_IMP_IRD, g1_COIRF_NO_RESP_LCTR_IMP_LVIX, g1_COIRF_NO_RESP_LCTR_IMP_LER, ncol = 3, align = "hv")
gCOIRF_NO40_RESP40_temp2 <- plot_grid(NULL, g1_COIRF_NO_RESP_LCTR_IMP_LFSM, g1_COIRF_NO_RESP_LCTR_IMP_LSM, NULL, ncol = 4, rel_widths = c(0.17,0.33,0.33,0.17))
gCOIRF_NO40_RESP40 <- plot_grid(gCOIRF_NO40_RESP40_temp1, gCOIRF_NO40_RESP40_temp2, ncol = 1)
gCOIRF_NO40_RESP40 <- plot_grid(gCOIRF_NO40_RESP40, gCOIRF_NO40_legend, ncol = 1, rel_heights = c(1, 0.05))
print(gCOIRF_NO40_RESP40)
ggsave(filename = "gCOIRF_NO40_RESP40.png", gCOIRF_NO40_RESP40,
       width = 10, height = 5, dpi = 600, units = "in", device='png')

### SIRF_NO ####
## IMPULSE LCTR ####
# RESPONSE INTEREST RATE DIFFERENTIAL ####

g_SIRF_NO_IMP_LCTR_RESP_IRD <- cbind(select(SIRF_USD_IMP_LCTR, Steps, Upper_1_USD, IRDUSDSPOT, Lower_1_USD),
                                      select(SIRF_EUR_IMP_LCTR, Upper_1_EUR, IRDEURSPOT, Lower_1_EUR),
                                      select(SIRF_JPY_IMP_LCTR, Upper_1_JPY, IRDJPYSPOT, Lower_1_JPY),
                                      select(SIRF_GBP_IMP_LCTR, Upper_1_GBP, IRDGBPSPOT, Lower_1_GBP),
                                      select(SIRF_NO_USD_IMP_LCTR, Upper_1_USD, IRDUSDSPOT, Lower_1_USD),
                                      select(SIRF_NO_EUR_IMP_LCTR, Upper_1_EUR, IRDEURSPOT, Lower_1_EUR),
                                      select(SIRF_NO_JPY_IMP_LCTR, Upper_1_JPY, IRDJPYSPOT, Lower_1_JPY),
                                      select(SIRF_NO_GBP_IMP_LCTR, Upper_1_GBP, IRDGBPSPOT, Lower_1_GBP))

colnames(g_SIRF_NO_IMP_LCTR_RESP_IRD)[15] <- "IRDUSDSPOT_NO"
colnames(g_SIRF_NO_IMP_LCTR_RESP_IRD)[18] <- "IRDEURSPOT_NO"
colnames(g_SIRF_NO_IMP_LCTR_RESP_IRD)[21] <- "IRDJPYSPOT_NO"
colnames(g_SIRF_NO_IMP_LCTR_RESP_IRD)[24] <- "IRDGBPSPOT_NO"
colnames(g_SIRF_NO_IMP_LCTR_RESP_IRD)[14] <- "Upper_1_USD_NO"
colnames(g_SIRF_NO_IMP_LCTR_RESP_IRD)[16] <- "Lower_1_USD_NO"
colnames(g_SIRF_NO_IMP_LCTR_RESP_IRD)[17] <- "Upper_1_EUR_NO"
colnames(g_SIRF_NO_IMP_LCTR_RESP_IRD)[19] <- "Lower_1_EUR_NO"
colnames(g_SIRF_NO_IMP_LCTR_RESP_IRD)[20] <- "Upper_1_JPY_NO"
colnames(g_SIRF_NO_IMP_LCTR_RESP_IRD)[22] <- "Lower_1_JPY_NO"
colnames(g_SIRF_NO_IMP_LCTR_RESP_IRD)[23] <- "Upper_1_GBP_NO"
colnames(g_SIRF_NO_IMP_LCTR_RESP_IRD)[25] <- "Lower_1_GBP_NO"

g1_SIRF_NO_IMP_LCTR_RESP_IRD <-
  ggplot(g_SIRF_NO_IMP_LCTR_RESP_IRD, aes(x = Steps)) + 
  geom_line(aes(y = Upper_1_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = IRDUSDSPOT, color = "red"), size = 1) +
  geom_line(aes(y = Lower_1_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_1_EUR, color = "red"), linetype = "dashed") +
  geom_line(aes(y = IRDEURSPOT, color = "red"), size = 1) +
  geom_line(aes(y = Lower_1_EUR, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_1_JPY, color = "red"), linetype = "dashed") +
  geom_line(aes(y = IRDJPYSPOT, color = "red"), size = 1) +
  geom_line(aes(y = Lower_1_JPY, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_1_GBP, color = "red"), linetype = "dashed") +
  geom_line(aes(y = IRDGBPSPOT, color = "red"), size = 1) +
  geom_line(aes(y = Lower_1_GBP, color = "red"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_1_USD, ymax = Upper_1_USD), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_1_EUR, ymax = Upper_1_EUR), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_1_JPY, ymax = Upper_1_JPY), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_1_GBP, ymax = Upper_1_GBP), fill = "red", alpha = 1/30) +
  geom_line(aes(y = Upper_1_USD_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = IRDUSDSPOT_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_1_USD_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_1_EUR_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = IRDEURSPOT_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_1_EUR_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_1_JPY_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = IRDJPYSPOT_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_1_JPY_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_1_GBP_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = IRDGBPSPOT_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_1_GBP_NO, color = "black"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_1_USD_NO, ymax = Upper_1_USD_NO), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_1_EUR_NO, ymax = Upper_1_EUR_NO), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_1_JPY_NO, ymax = Upper_1_JPY_NO), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_1_GBP_NO, ymax = Upper_1_GBP_NO), fill = "black", alpha = 1/30) +
  scale_colour_manual("", values = c("red", "red", "red", "red", "red", "red",
                                     "red", "red", "red", "red", "red", "red",
                                     "black", "black", "black", "black", "black", "black",
                                     "black", "black", "black", "black", "black", "black"),
                      breaks = c("red", "red", "red", "red", "red", "red",
                                 "red", "red", "red", "red", "red", "red",
                                 "black", "black", "black", "black", "black", "black",
                                 "black", "black", "black", "black", "black", "black"),
                      labels = c("USD", "USD", "USD", "EUR", "EUR", "EUR",
                                 "JPY", "JPY", "JPY", "GBP", "GBP", "GBP",
                                 "USD", "USD", "USD", "EUR", "EUR", "EUR",
                                 "JPY", "JPY", "JPY", "GBP", "GBP", "GBP")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10", size = 11),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 11)) + 
  ggtitle(expression(paste("Interest rate differential (", italic("IRD"[i]), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# RESPONSE LVIX ####

g_SIRF_NO_IMP_LCTR_RESP_LVIX <- cbind(select(SIRF_USD_IMP_LCTR, Steps, Upper_2_USD, LVIX_USD, Lower_2_USD), 
                                       select(SIRF_EUR_IMP_LCTR, Upper_2_EUR, LVIX_EUR, Lower_2_EUR),
                                       select(SIRF_JPY_IMP_LCTR, Upper_2_JPY, LVIX_JPY, Lower_2_JPY),
                                       select(SIRF_GBP_IMP_LCTR, Upper_2_GBP, LVIX_GBP, Lower_2_GBP),
                                       select(SIRF_NO_USD_IMP_LCTR, Upper_2_USD, LVIX_USD, Lower_2_USD),
                                       select(SIRF_NO_EUR_IMP_LCTR, Upper_2_EUR, LVIX_EUR, Lower_2_EUR),
                                       select(SIRF_NO_JPY_IMP_LCTR, Upper_2_JPY, LVIX_JPY, Lower_2_JPY),
                                       select(SIRF_NO_GBP_IMP_LCTR, Upper_2_GBP, LVIX_GBP, Lower_2_GBP))

colnames(g_SIRF_NO_IMP_LCTR_RESP_LVIX)[15] <- "LVIX_USD_NO"
colnames(g_SIRF_NO_IMP_LCTR_RESP_LVIX)[18] <- "LVIX_EUR_NO"
colnames(g_SIRF_NO_IMP_LCTR_RESP_LVIX)[21] <- "LVIX_JPY_NO"
colnames(g_SIRF_NO_IMP_LCTR_RESP_LVIX)[24] <- "LVIX_GBP_NO"
colnames(g_SIRF_NO_IMP_LCTR_RESP_LVIX)[14] <- "Upper_2_USD_NO"
colnames(g_SIRF_NO_IMP_LCTR_RESP_LVIX)[16] <- "Lower_2_USD_NO"
colnames(g_SIRF_NO_IMP_LCTR_RESP_LVIX)[17] <- "Upper_2_EUR_NO"
colnames(g_SIRF_NO_IMP_LCTR_RESP_LVIX)[19] <- "Lower_2_EUR_NO"
colnames(g_SIRF_NO_IMP_LCTR_RESP_LVIX)[20] <- "Upper_2_JPY_NO"
colnames(g_SIRF_NO_IMP_LCTR_RESP_LVIX)[22] <- "Lower_2_JPY_NO"
colnames(g_SIRF_NO_IMP_LCTR_RESP_LVIX)[23] <- "Upper_2_GBP_NO"
colnames(g_SIRF_NO_IMP_LCTR_RESP_LVIX)[25] <- "Lower_2_GBP_NO"

g1_SIRF_NO_IMP_LCTR_RESP_LVIX <-
  ggplot(g_SIRF_NO_IMP_LCTR_RESP_LVIX, aes(x = Steps)) + 
  geom_line(aes(y = Upper_2_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LVIX_USD, color = "red"), size = 1) +
  geom_line(aes(y = Lower_2_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_2_EUR, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LVIX_EUR, color = "red"), size = 1) +
  geom_line(aes(y = Lower_2_EUR, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_2_JPY, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LVIX_JPY, color = "red"), size = 1) +
  geom_line(aes(y = Lower_2_JPY, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_2_GBP, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LVIX_GBP, color = "red"), size = 1) +
  geom_line(aes(y = Lower_2_GBP, color = "red"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_2_USD, ymax = Upper_2_USD), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_2_EUR, ymax = Upper_2_EUR), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_2_JPY, ymax = Upper_2_JPY), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_2_GBP, ymax = Upper_2_GBP), fill = "red", alpha = 1/30) +
  geom_line(aes(y = Upper_2_USD_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LVIX_USD_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_2_USD_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_2_EUR_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LVIX_EUR_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_2_EUR_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_2_JPY_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LVIX_JPY_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_2_JPY_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_2_GBP_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LVIX_GBP_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_2_GBP_NO, color = "black"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_2_USD_NO, ymax = Upper_2_USD_NO), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_2_EUR_NO, ymax = Upper_2_EUR_NO), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_2_JPY_NO, ymax = Upper_2_JPY_NO), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_2_GBP_NO, ymax = Upper_2_GBP_NO), fill = "black", alpha = 1/30) +
  scale_colour_manual("", values = c("red", "red", "red", "red", "red", "red",
                                     "red", "red", "red", "red", "red", "red",
                                     "black", "black", "black", "black", "black", "black",
                                     "black", "black", "black", "black", "black", "black"),
                      breaks = c("red", "red", "red", "red", "red", "red",
                                 "red", "red", "red", "red", "red", "red",
                                 "black", "black", "black", "black", "black", "black",
                                 "black", "black", "black", "black", "black", "black"),
                      labels = c("USD", "USD", "USD", "EUR", "EUR", "EUR",
                                 "JPY", "JPY", "JPY", "GBP", "GBP", "GBP",
                                 "USD", "USD", "USD", "EUR", "EUR", "EUR",
                                 "JPY", "JPY", "JPY", "GBP", "GBP", "GBP")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10", size = 11),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 11)) + 
  ggtitle(expression(paste("Market sentiment (", italic("VIX"), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# RESPONSE LER ####

g_SIRF_NO_IMP_LCTR_RESP_LER <- cbind(select(SIRF_USD_IMP_LCTR, Steps, Upper_4_USD, LUSDCHF, Lower_4_USD),
                                      select(SIRF_EUR_IMP_LCTR, Upper_4_EUR, LEURCHF, Lower_4_EUR),
                                      select(SIRF_JPY_IMP_LCTR, Upper_4_JPY, LJPYCHF, Lower_4_JPY),
                                      select(SIRF_GBP_IMP_LCTR, Upper_4_GBP, LGBPCHF, Lower_4_GBP),
                                      select(SIRF_NO_USD_IMP_LCTR, Upper_4_USD, LUSDCHF, Lower_4_USD),
                                      select(SIRF_NO_EUR_IMP_LCTR, Upper_4_EUR, LEURCHF, Lower_4_EUR),
                                      select(SIRF_NO_JPY_IMP_LCTR, Upper_4_JPY, LJPYCHF, Lower_4_JPY),
                                      select(SIRF_NO_GBP_IMP_LCTR, Upper_4_GBP, LGBPCHF, Lower_4_GBP))

colnames(g_SIRF_NO_IMP_LCTR_RESP_LER)[15] <- "LUSDCHF_NO"
colnames(g_SIRF_NO_IMP_LCTR_RESP_LER)[18] <- "LEURCHF_NO"
colnames(g_SIRF_NO_IMP_LCTR_RESP_LER)[21] <- "LJPYCHF_NO"
colnames(g_SIRF_NO_IMP_LCTR_RESP_LER)[24] <- "LGBPCHF_NO"
colnames(g_SIRF_NO_IMP_LCTR_RESP_LER)[14] <- "Upper_4_USD_NO"
colnames(g_SIRF_NO_IMP_LCTR_RESP_LER)[16] <- "Lower_4_USD_NO"
colnames(g_SIRF_NO_IMP_LCTR_RESP_LER)[17] <- "Upper_4_EUR_NO"
colnames(g_SIRF_NO_IMP_LCTR_RESP_LER)[19] <- "Lower_4_EUR_NO"
colnames(g_SIRF_NO_IMP_LCTR_RESP_LER)[20] <- "Upper_4_JPY_NO"
colnames(g_SIRF_NO_IMP_LCTR_RESP_LER)[22] <- "Lower_4_JPY_NO"
colnames(g_SIRF_NO_IMP_LCTR_RESP_LER)[23] <- "Upper_4_GBP_NO"
colnames(g_SIRF_NO_IMP_LCTR_RESP_LER)[25] <- "Lower_4_GBP_NO"

g1_SIRF_NO_IMP_LCTR_RESP_LER <-
  ggplot(g_SIRF_NO_IMP_LCTR_RESP_LER, aes(x = Steps)) + 
  geom_line(aes(y = Upper_4_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LUSDCHF, color = "red"), size = 1) +
  geom_line(aes(y = Lower_4_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_4_EUR, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LEURCHF, color = "red"), size = 1) +
  geom_line(aes(y = Lower_4_EUR, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_4_JPY, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LJPYCHF, color = "red"), size = 1) +
  geom_line(aes(y = Lower_4_JPY, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_4_GBP, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LGBPCHF, color = "red"), size = 1) +
  geom_line(aes(y = Lower_4_GBP, color = "red"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_4_USD, ymax = Upper_4_USD), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_4_EUR, ymax = Upper_4_EUR), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_4_JPY, ymax = Upper_4_JPY), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_4_GBP, ymax = Upper_4_GBP), fill = "red", alpha = 1/30) +
  geom_line(aes(y = Upper_4_USD_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LUSDCHF_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_4_USD_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_4_EUR_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LEURCHF_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_4_EUR_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_4_JPY_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LJPYCHF_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_4_JPY_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_4_GBP_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LGBPCHF_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_4_GBP_NO, color = "black"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_4_USD_NO, ymax = Upper_4_USD_NO), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_4_EUR_NO, ymax = Upper_4_EUR_NO), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_4_JPY_NO, ymax = Upper_4_JPY_NO), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_4_GBP_NO, ymax = Upper_4_GBP_NO), fill = "black", alpha = 1/30) +
  scale_colour_manual("", values = c("red", "red", "red", "red", "red", "red",
                                     "red", "red", "red", "red", "red", "red",
                                     "black", "black", "black", "black", "black", "black",
                                     "black", "black", "black", "black", "black", "black"),
                      breaks = c("red", "red", "red", "red", "red", "red",
                                 "red", "red", "red", "red", "red", "red",
                                 "black", "black", "black", "black", "black", "black",
                                 "black", "black", "black", "black", "black", "black"),
                      labels = c("USD", "USD", "USD", "EUR", "EUR", "EUR",
                                 "JPY", "JPY", "JPY", "GBP", "GBP", "GBP",
                                 "USD", "USD", "USD", "EUR", "EUR", "EUR",
                                 "JPY", "JPY", "JPY", "GBP", "GBP", "GBP")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10", size = 11),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 11)) + 
  ggtitle(expression(paste("Exchange rate (", italic("ER"[i]), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# RESPONSE LFSM ####

g_SIRF_NO_IMP_LCTR_RESP_LFSM <- cbind(select(SIRF_USD_IMP_LCTR, Steps, Upper_5_USD, LSMUSD_USD, Lower_5_USD),
                                       select(SIRF_EUR_IMP_LCTR, Upper_5_EUR, LSMEUR_EUR, Lower_5_EUR),
                                       select(SIRF_JPY_IMP_LCTR, Upper_5_JPY, LSMJPY_JPY, Lower_5_JPY),
                                       select(SIRF_GBP_IMP_LCTR, Upper_5_GBP, LSMGBP_GBP, Lower_5_GBP),
                                       select(SIRF_NO_USD_IMP_LCTR, Upper_5_USD, LSMUSD_USD, Lower_5_USD),
                                       select(SIRF_NO_EUR_IMP_LCTR, Upper_5_EUR, LSMEUR_EUR, Lower_5_EUR),
                                       select(SIRF_NO_JPY_IMP_LCTR, Upper_5_JPY, LSMJPY_JPY, Lower_5_JPY),
                                       select(SIRF_NO_GBP_IMP_LCTR, Upper_5_GBP, LSMGBP_GBP, Lower_5_GBP))

colnames(g_SIRF_NO_IMP_LCTR_RESP_LFSM)[15] <- "LSMUSD_USD_NO"
colnames(g_SIRF_NO_IMP_LCTR_RESP_LFSM)[18] <- "LSMEUR_EUR_NO"
colnames(g_SIRF_NO_IMP_LCTR_RESP_LFSM)[21] <- "LSMJPY_JPY_NO"
colnames(g_SIRF_NO_IMP_LCTR_RESP_LFSM)[24] <- "LSMGBP_GBP_NO"
colnames(g_SIRF_NO_IMP_LCTR_RESP_LFSM)[14] <- "Upper_5_USD_NO"
colnames(g_SIRF_NO_IMP_LCTR_RESP_LFSM)[16] <- "Lower_5_USD_NO"
colnames(g_SIRF_NO_IMP_LCTR_RESP_LFSM)[17] <- "Upper_5_EUR_NO"
colnames(g_SIRF_NO_IMP_LCTR_RESP_LFSM)[19] <- "Lower_5_EUR_NO"
colnames(g_SIRF_NO_IMP_LCTR_RESP_LFSM)[20] <- "Upper_5_JPY_NO"
colnames(g_SIRF_NO_IMP_LCTR_RESP_LFSM)[22] <- "Lower_5_JPY_NO"
colnames(g_SIRF_NO_IMP_LCTR_RESP_LFSM)[23] <- "Upper_5_GBP_NO"
colnames(g_SIRF_NO_IMP_LCTR_RESP_LFSM)[25] <- "Lower_5_GBP_NO"

g1_SIRF_NO_IMP_LCTR_RESP_LFSM <-
  ggplot(g_SIRF_NO_IMP_LCTR_RESP_LFSM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_5_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LSMUSD_USD, color = "red"), size = 1) +
  geom_line(aes(y = Lower_5_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_5_EUR, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LSMEUR_EUR, color = "red"), size = 1) +
  geom_line(aes(y = Lower_5_EUR, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_5_JPY, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LSMJPY_JPY, color = "red"), size = 1) +
  geom_line(aes(y = Lower_5_JPY, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_5_GBP, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LSMGBP_GBP, color = "red"), size = 1) +
  geom_line(aes(y = Lower_5_GBP, color = "red"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_5_USD, ymax = Upper_5_USD), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_5_EUR, ymax = Upper_5_EUR), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_5_JPY, ymax = Upper_5_JPY), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_5_GBP, ymax = Upper_5_GBP), fill = "red", alpha = 1/30) +
  geom_line(aes(y = Upper_5_USD_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSMUSD_USD_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_5_USD_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_5_EUR_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSMEUR_EUR_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_5_EUR_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_5_JPY_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSMJPY_JPY_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_5_JPY_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_5_GBP_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSMGBP_GBP_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_5_GBP_NO, color = "black"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_5_USD_NO, ymax = Upper_5_USD_NO), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_5_EUR_NO, ymax = Upper_5_EUR_NO), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_5_JPY_NO, ymax = Upper_5_JPY_NO), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_5_GBP_NO, ymax = Upper_5_GBP_NO), fill = "black", alpha = 1/30) +
  scale_colour_manual("", values = c("red", "red", "red", "red", "red", "red",
                                     "red", "red", "red", "red", "red", "red",
                                     "black", "black", "black", "black", "black", "black",
                                     "black", "black", "black", "black", "black", "black"),
                      breaks = c("red", "red", "red", "red", "red", "red",
                                 "red", "red", "red", "red", "red", "red",
                                 "black", "black", "black", "black", "black", "black",
                                 "black", "black", "black", "black", "black", "black"),
                      labels = c("USD", "USD", "USD", "EUR", "EUR", "EUR",
                                 "JPY", "JPY", "JPY", "GBP", "GBP", "GBP",
                                 "USD", "USD", "USD", "EUR", "EUR", "EUR",
                                 "JPY", "JPY", "JPY", "GBP", "GBP", "GBP")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10", size = 11),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 11)) + 
  ggtitle(expression(paste("Foreign stock market (", italic("FSM"[i]), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# RESPONSE LSM ####

g_SIRF_NO_IMP_LCTR_RESP_LSM <- cbind(select(SIRF_USD_IMP_LCTR, Steps, Upper_6_USD, LSM_USD, Lower_6_USD), 
                                      select(SIRF_EUR_IMP_LCTR, Upper_6_EUR, LSM_EUR, Lower_6_EUR),
                                      select(SIRF_JPY_IMP_LCTR, Upper_6_JPY, LSM_JPY, Lower_6_JPY),
                                      select(SIRF_GBP_IMP_LCTR, Upper_6_GBP, LSM_GBP, Lower_6_GBP),
                                      select(SIRF_NO_USD_IMP_LCTR, Upper_6_USD, LSM_USD, Lower_6_USD),
                                      select(SIRF_NO_EUR_IMP_LCTR, Upper_6_EUR, LSM_EUR, Lower_6_EUR),
                                      select(SIRF_NO_JPY_IMP_LCTR, Upper_6_JPY, LSM_JPY, Lower_6_JPY),
                                      select(SIRF_NO_GBP_IMP_LCTR, Upper_6_GBP, LSM_GBP, Lower_6_GBP))

colnames(g_SIRF_NO_IMP_LCTR_RESP_LSM)[15] <- "LSM_USD_NO"
colnames(g_SIRF_NO_IMP_LCTR_RESP_LSM)[18] <- "LSM_EUR_NO"
colnames(g_SIRF_NO_IMP_LCTR_RESP_LSM)[21] <- "LSM_JPY_NO"
colnames(g_SIRF_NO_IMP_LCTR_RESP_LSM)[24] <- "LSM_GBP_NO"
colnames(g_SIRF_NO_IMP_LCTR_RESP_LSM)[14] <- "Upper_6_USD_NO"
colnames(g_SIRF_NO_IMP_LCTR_RESP_LSM)[16] <- "Lower_6_USD_NO"
colnames(g_SIRF_NO_IMP_LCTR_RESP_LSM)[17] <- "Upper_6_EUR_NO"
colnames(g_SIRF_NO_IMP_LCTR_RESP_LSM)[19] <- "Lower_6_EUR_NO"
colnames(g_SIRF_NO_IMP_LCTR_RESP_LSM)[20] <- "Upper_6_JPY_NO"
colnames(g_SIRF_NO_IMP_LCTR_RESP_LSM)[22] <- "Lower_6_JPY_NO"
colnames(g_SIRF_NO_IMP_LCTR_RESP_LSM)[23] <- "Upper_6_GBP_NO"
colnames(g_SIRF_NO_IMP_LCTR_RESP_LSM)[25] <- "Lower_6_GBP_NO"

g1_SIRF_NO_IMP_LCTR_RESP_LSM <-
  ggplot(g_SIRF_NO_IMP_LCTR_RESP_LSM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_6_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LSM_USD, color = "red"), size = 1) +
  geom_line(aes(y = Lower_6_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_6_EUR, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LSM_EUR, color = "red"), size = 1) +
  geom_line(aes(y = Lower_6_EUR, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_6_JPY, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LSM_JPY, color = "red"), size = 1) +
  geom_line(aes(y = Lower_6_JPY, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_6_GBP, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LSM_GBP, color = "red"), size = 1) +
  geom_line(aes(y = Lower_6_GBP, color = "red"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_6_USD, ymax = Upper_6_USD), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_6_EUR, ymax = Upper_6_EUR), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_6_JPY, ymax = Upper_6_JPY), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_6_GBP, ymax = Upper_6_GBP), fill = "red", alpha = 1/30) +
  geom_line(aes(y = Upper_6_USD_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSM_USD_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_6_USD_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_6_EUR_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSM_EUR_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_6_EUR_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_6_JPY_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSM_JPY_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_6_JPY_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_6_GBP_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSM_GBP_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_6_GBP_NO, color = "black"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_6_USD_NO, ymax = Upper_6_USD_NO), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_6_EUR_NO, ymax = Upper_6_EUR_NO), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_6_JPY_NO, ymax = Upper_6_JPY_NO), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_6_GBP_NO, ymax = Upper_6_GBP_NO), fill = "black", alpha = 1/30) +
  scale_colour_manual("", values = c("red", "red", "red", "red", "red", "red",
                                     "red", "red", "red", "red", "red", "red",
                                     "black", "black", "black", "black", "black", "black",
                                     "black", "black", "black", "black", "black", "black"),
                      breaks = c("red", "red", "red", "red", "red", "red",
                                 "red", "red", "red", "red", "red", "red",
                                 "black", "black", "black", "black", "black", "black",
                                 "black", "black", "black", "black", "black", "black"),
                      labels = c("USD", "USD", "USD", "EUR", "EUR", "EUR",
                                 "JPY", "JPY", "JPY", "GBP", "GBP", "GBP",
                                 "USD", "USD", "USD", "EUR", "EUR", "EUR",
                                 "JPY", "JPY", "JPY", "GBP", "GBP", "GBP")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10", size = 11),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 11)) + 
  ggtitle(expression(paste("Swiss stock market (", italic("SM"), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# EXTRACT LEGEND ####

gSIRF_NO40_legend <- 
  ggplot(g_SIRF_NO_IMP_LCTR_RESP_LSM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_6_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LSM_USD, color = "black"), size = 1) +
  scale_colour_manual("", values = c("red", "black"),
                      breaks = c("red", "black"),
                      labels = c("Original ordering", "New ordering")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  theme(text = element_text(family = "LM Roman 10", size = 11),
        legend.position = "bottom", legend.direction = "horizontal",
        legend.background = element_blank(),
        legend.margin = margin(t = 0, unit='cm'),
        panel.grid.minor = element_blank(),
        axis.title = element_blank(),
        legend.text = element_text(size = 10),
        plot.title = element_text(hjust = 0.5, size = 11)) + 
  ggtitle(expression(paste("Swiss stock market (", italic("SM"), ")")))

gSIRF_NO40_legend <- get_legend(gSIRF_NO40_legend)

# MERGE PLOTS ####

gSIRF_NO40_temp1 <- plot_grid(g1_SIRF_NO_IMP_LCTR_RESP_IRD, g1_SIRF_NO_IMP_LCTR_RESP_LVIX, g1_SIRF_NO_IMP_LCTR_RESP_LER, ncol = 3, align = "hv")
gSIRF_NO40_temp2 <- plot_grid(NULL, g1_SIRF_NO_IMP_LCTR_RESP_LFSM, g1_SIRF_NO_IMP_LCTR_RESP_LSM, NULL, ncol = 4, rel_widths = c(0.17,0.33,0.33,0.17))
gSIRF_NO40 <- plot_grid(gSIRF_NO40_temp1, gSIRF_NO40_temp2, ncol = 1)
gSIRF_NO40 <- plot_grid(gSIRF_NO40, gSIRF_NO40_legend, ncol = 1, rel_heights = c(1, 0.05))
print(gSIRF_NO40)
ggsave(filename = "gSIRF_NO40.png", gSIRF_NO40,
       width = 10, height = 5, dpi = 600, units = "in", device='png')

## RESPONSE LCTR ####
# IMPULSE INTEREST RATE DIFFERENTIAL ####

g_SIRF_NO_RESP_LCTR_IMP_IRD <- cbind(select(SIRF_USD_IMP_IRDUSDSPOT, Steps, Upper_3_USD, LCTR_USD, Lower_3_USD),
                                      select(SIRF_EUR_IMP_IRDEURSPOT, Upper_3_EUR, LCTR_EUR, Lower_3_EUR),
                                      select(SIRF_JPY_IMP_IRDJPYSPOT, Upper_3_JPY, LCTR_JPY, Lower_3_JPY),
                                      select(SIRF_GBP_IMP_IRDGBPSPOT, Upper_3_GBP, LCTR_GBP, Lower_3_GBP),
                                      select(SIRF_NO_USD_IMP_IRDUSDSPOT, Upper_3_USD, LCTR_USD, Lower_3_USD),
                                      select(SIRF_NO_EUR_IMP_IRDEURSPOT, Upper_3_EUR, LCTR_EUR, Lower_3_EUR),
                                      select(SIRF_NO_JPY_IMP_IRDJPYSPOT, Upper_3_JPY, LCTR_JPY, Lower_3_JPY),
                                      select(SIRF_NO_GBP_IMP_IRDGBPSPOT, Upper_3_GBP, LCTR_GBP, Lower_3_GBP))

colnames(g_SIRF_NO_RESP_LCTR_IMP_IRD)[15] <- "LCTR_USD_NO"
colnames(g_SIRF_NO_RESP_LCTR_IMP_IRD)[18] <- "LCTR_EUR_NO"
colnames(g_SIRF_NO_RESP_LCTR_IMP_IRD)[21] <- "LCTR_JPY_NO"
colnames(g_SIRF_NO_RESP_LCTR_IMP_IRD)[24] <- "LCTR_GBP_NO"
colnames(g_SIRF_NO_RESP_LCTR_IMP_IRD)[14] <- "Upper_3_USD_NO"
colnames(g_SIRF_NO_RESP_LCTR_IMP_IRD)[16] <- "Lower_3_USD_NO"
colnames(g_SIRF_NO_RESP_LCTR_IMP_IRD)[17] <- "Upper_3_EUR_NO"
colnames(g_SIRF_NO_RESP_LCTR_IMP_IRD)[19] <- "Lower_3_EUR_NO"
colnames(g_SIRF_NO_RESP_LCTR_IMP_IRD)[20] <- "Upper_3_JPY_NO"
colnames(g_SIRF_NO_RESP_LCTR_IMP_IRD)[22] <- "Lower_3_JPY_NO"
colnames(g_SIRF_NO_RESP_LCTR_IMP_IRD)[23] <- "Upper_3_GBP_NO"
colnames(g_SIRF_NO_RESP_LCTR_IMP_IRD)[25] <- "Lower_3_GBP_NO"

g1_SIRF_NO_RESP_LCTR_IMP_IRD <-
  ggplot(g_SIRF_NO_RESP_LCTR_IMP_IRD, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LCTR_USD, color = "red"), size = 1) +
  geom_line(aes(y = Lower_3_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_EUR, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LCTR_EUR, color = "red"), size = 1) +
  geom_line(aes(y = Lower_3_EUR, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_JPY, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LCTR_JPY, color = "red"), size = 1) +
  geom_line(aes(y = Lower_3_JPY, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_GBP, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LCTR_GBP, color = "red"), size = 1) +
  geom_line(aes(y = Lower_3_GBP, color = "red"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_USD, ymax = Upper_3_USD), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_EUR, ymax = Upper_3_EUR), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_JPY, ymax = Upper_3_JPY), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_GBP, ymax = Upper_3_GBP), fill = "red", alpha = 1/30) +
  geom_line(aes(y = Upper_3_USD_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LCTR_USD_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_USD_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_EUR_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LCTR_EUR_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_EUR_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_JPY_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LCTR_JPY_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_JPY_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_GBP_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LCTR_GBP_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_GBP_NO, color = "black"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_USD_NO, ymax = Upper_3_USD_NO), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_EUR_NO, ymax = Upper_3_EUR_NO), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_JPY_NO, ymax = Upper_3_JPY_NO), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_GBP_NO, ymax = Upper_3_GBP_NO), fill = "black", alpha = 1/30) +
  scale_colour_manual("", values = c("red", "red", "red", "red", "red", "red",
                                     "red", "red", "red", "red", "red", "red",
                                     "black", "black", "black", "black", "black", "black",
                                     "black", "black", "black", "black", "black", "black"),
                      breaks = c("red", "red", "red", "red", "red", "red",
                                 "red", "red", "red", "red", "red", "red",
                                 "black", "black", "black", "black", "black", "black",
                                 "black", "black", "black", "black", "black", "black"),
                      labels = c("USD", "USD", "USD", "EUR", "EUR", "EUR",
                                 "JPY", "JPY", "JPY", "GBP", "GBP", "GBP",
                                 "USD", "USD", "USD", "EUR", "EUR", "EUR",
                                 "JPY", "JPY", "JPY", "GBP", "GBP", "GBP")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10", size = 11),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 11)) + 
  ggtitle(expression(paste("Interest rate differential (", italic("IRD"[i]), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# IMPULSE LVIX ####

g_SIRF_NO_RESP_LCTR_IMP_LVIX <- cbind(select(SIRF_USD_IMP_LVIX, Steps, Upper_3_USD, LCTR_USD, Lower_3_USD), 
                                       select(SIRF_EUR_IMP_LVIX, Upper_3_EUR, LCTR_EUR, Lower_3_EUR),
                                       select(SIRF_JPY_IMP_LVIX, Upper_3_JPY, LCTR_JPY, Lower_3_JPY),
                                       select(SIRF_GBP_IMP_LVIX, Upper_3_GBP, LCTR_GBP, Lower_3_GBP),
                                       select(SIRF_NO_USD_IMP_LVIX, Upper_3_USD, LCTR_USD, Lower_3_USD),
                                       select(SIRF_NO_EUR_IMP_LVIX, Upper_3_EUR, LCTR_EUR, Lower_3_EUR),
                                       select(SIRF_NO_JPY_IMP_LVIX, Upper_3_JPY, LCTR_JPY, Lower_3_JPY),
                                       select(SIRF_NO_GBP_IMP_LVIX, Upper_3_GBP, LCTR_GBP, Lower_3_GBP))

colnames(g_SIRF_NO_RESP_LCTR_IMP_LVIX)[15] <- "LCTR_USD_NO"
colnames(g_SIRF_NO_RESP_LCTR_IMP_LVIX)[18] <- "LCTR_EUR_NO"
colnames(g_SIRF_NO_RESP_LCTR_IMP_LVIX)[21] <- "LCTR_JPY_NO"
colnames(g_SIRF_NO_RESP_LCTR_IMP_LVIX)[24] <- "LCTR_GBP_NO"
colnames(g_SIRF_NO_RESP_LCTR_IMP_LVIX)[14] <- "Upper_3_USD_NO"
colnames(g_SIRF_NO_RESP_LCTR_IMP_LVIX)[16] <- "Lower_3_USD_NO"
colnames(g_SIRF_NO_RESP_LCTR_IMP_LVIX)[17] <- "Upper_3_EUR_NO"
colnames(g_SIRF_NO_RESP_LCTR_IMP_LVIX)[19] <- "Lower_3_EUR_NO"
colnames(g_SIRF_NO_RESP_LCTR_IMP_LVIX)[20] <- "Upper_3_JPY_NO"
colnames(g_SIRF_NO_RESP_LCTR_IMP_LVIX)[22] <- "Lower_3_JPY_NO"
colnames(g_SIRF_NO_RESP_LCTR_IMP_LVIX)[23] <- "Upper_3_GBP_NO"
colnames(g_SIRF_NO_RESP_LCTR_IMP_LVIX)[25] <- "Lower_3_GBP_NO"

g1_SIRF_NO_RESP_LCTR_IMP_LVIX <-
  ggplot(g_SIRF_NO_RESP_LCTR_IMP_LVIX, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LCTR_USD, color = "red"), size = 1) +
  geom_line(aes(y = Lower_3_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_EUR, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LCTR_EUR, color = "red"), size = 1) +
  geom_line(aes(y = Lower_3_EUR, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_JPY, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LCTR_JPY, color = "red"), size = 1) +
  geom_line(aes(y = Lower_3_JPY, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_GBP, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LCTR_GBP, color = "red"), size = 1) +
  geom_line(aes(y = Lower_3_GBP, color = "red"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_USD, ymax = Upper_3_USD), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_EUR, ymax = Upper_3_EUR), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_JPY, ymax = Upper_3_JPY), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_GBP, ymax = Upper_3_GBP), fill = "red", alpha = 1/30) +
  geom_line(aes(y = Upper_3_USD_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LCTR_USD_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_USD_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_EUR_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LCTR_EUR_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_EUR_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_JPY_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LCTR_JPY_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_JPY_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_GBP_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LCTR_GBP_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_GBP_NO, color = "black"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_USD_NO, ymax = Upper_3_USD_NO), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_EUR_NO, ymax = Upper_3_EUR_NO), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_JPY_NO, ymax = Upper_3_JPY_NO), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_GBP_NO, ymax = Upper_3_GBP_NO), fill = "black", alpha = 1/30) +
  scale_colour_manual("", values = c("red", "red", "red", "red", "red", "red",
                                     "red", "red", "red", "red", "red", "red",
                                     "black", "black", "black", "black", "black", "black",
                                     "black", "black", "black", "black", "black", "black"),
                      breaks = c("red", "red", "red", "red", "red", "red",
                                 "red", "red", "red", "red", "red", "red",
                                 "black", "black", "black", "black", "black", "black",
                                 "black", "black", "black", "black", "black", "black"),
                      labels = c("USD", "USD", "USD", "EUR", "EUR", "EUR",
                                 "JPY", "JPY", "JPY", "GBP", "GBP", "GBP",
                                 "USD", "USD", "USD", "EUR", "EUR", "EUR",
                                 "JPY", "JPY", "JPY", "GBP", "GBP", "GBP")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10", size = 11),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 11)) + 
  ggtitle(expression(paste("Market sentiment (", italic("VIX"), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# IMPULSE LER ####

g_SIRF_NO_RESP_LCTR_IMP_LER <- cbind(select(SIRF_USD_IMP_LUSDCHF, Steps, Upper_3_USD, LCTR_USD, Lower_3_USD),
                                      select(SIRF_EUR_IMP_LEURCHF, Upper_3_EUR, LCTR_EUR, Lower_3_EUR),
                                      select(SIRF_JPY_IMP_LJPYCHF, Upper_3_JPY, LCTR_JPY, Lower_3_JPY),
                                      select(SIRF_GBP_IMP_LGBPCHF, Upper_3_GBP, LCTR_GBP, Lower_3_GBP),
                                      select(SIRF_NO_USD_IMP_LUSDCHF, Upper_3_USD, LCTR_USD, Lower_3_USD),
                                      select(SIRF_NO_EUR_IMP_LEURCHF, Upper_3_EUR, LCTR_EUR, Lower_3_EUR),
                                      select(SIRF_NO_JPY_IMP_LJPYCHF, Upper_3_JPY, LCTR_JPY, Lower_3_JPY),
                                      select(SIRF_NO_GBP_IMP_LGBPCHF, Upper_3_GBP, LCTR_GBP, Lower_3_GBP))

colnames(g_SIRF_NO_RESP_LCTR_IMP_LER)[15] <- "LCTR_USD_NO"
colnames(g_SIRF_NO_RESP_LCTR_IMP_LER)[18] <- "LCTR_EUR_NO"
colnames(g_SIRF_NO_RESP_LCTR_IMP_LER)[21] <- "LCTR_JPY_NO"
colnames(g_SIRF_NO_RESP_LCTR_IMP_LER)[24] <- "LCTR_GBP_NO"
colnames(g_SIRF_NO_RESP_LCTR_IMP_LER)[14] <- "Upper_3_USD_NO"
colnames(g_SIRF_NO_RESP_LCTR_IMP_LER)[16] <- "Lower_3_USD_NO"
colnames(g_SIRF_NO_RESP_LCTR_IMP_LER)[17] <- "Upper_3_EUR_NO"
colnames(g_SIRF_NO_RESP_LCTR_IMP_LER)[19] <- "Lower_3_EUR_NO"
colnames(g_SIRF_NO_RESP_LCTR_IMP_LER)[20] <- "Upper_3_JPY_NO"
colnames(g_SIRF_NO_RESP_LCTR_IMP_LER)[22] <- "Lower_3_JPY_NO"
colnames(g_SIRF_NO_RESP_LCTR_IMP_LER)[23] <- "Upper_3_GBP_NO"
colnames(g_SIRF_NO_RESP_LCTR_IMP_LER)[25] <- "Lower_3_GBP_NO"

g1_SIRF_NO_RESP_LCTR_IMP_LER <-
  ggplot(g_SIRF_NO_RESP_LCTR_IMP_LER, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LCTR_USD, color = "red"), size = 1) +
  geom_line(aes(y = Lower_3_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_EUR, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LCTR_EUR, color = "red"), size = 1) +
  geom_line(aes(y = Lower_3_EUR, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_JPY, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LCTR_JPY, color = "red"), size = 1) +
  geom_line(aes(y = Lower_3_JPY, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_GBP, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LCTR_GBP, color = "red"), size = 1) +
  geom_line(aes(y = Lower_3_GBP, color = "red"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_USD, ymax = Upper_3_USD), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_EUR, ymax = Upper_3_EUR), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_JPY, ymax = Upper_3_JPY), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_GBP, ymax = Upper_3_GBP), fill = "red", alpha = 1/30) +
  geom_line(aes(y = Upper_3_USD_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LCTR_USD_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_USD_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_EUR_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LCTR_EUR_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_EUR_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_JPY_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LCTR_JPY_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_JPY_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_GBP_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LCTR_GBP_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_GBP_NO, color = "black"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_USD_NO, ymax = Upper_3_USD_NO), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_EUR_NO, ymax = Upper_3_EUR_NO), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_JPY_NO, ymax = Upper_3_JPY_NO), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_GBP_NO, ymax = Upper_3_GBP_NO), fill = "black", alpha = 1/30) +
  scale_colour_manual("", values = c("red", "red", "red", "red", "red", "red",
                                     "red", "red", "red", "red", "red", "red",
                                     "black", "black", "black", "black", "black", "black",
                                     "black", "black", "black", "black", "black", "black"),
                      breaks = c("red", "red", "red", "red", "red", "red",
                                 "red", "red", "red", "red", "red", "red",
                                 "black", "black", "black", "black", "black", "black",
                                 "black", "black", "black", "black", "black", "black"),
                      labels = c("USD", "USD", "USD", "EUR", "EUR", "EUR",
                                 "JPY", "JPY", "JPY", "GBP", "GBP", "GBP",
                                 "USD", "USD", "USD", "EUR", "EUR", "EUR",
                                 "JPY", "JPY", "JPY", "GBP", "GBP", "GBP")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10", size = 11),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 11)) + 
  ggtitle(expression(paste("Exchange rate (", italic("ER"[i]), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# IMPULSE LFSM ####

g_SIRF_NO_RESP_LCTR_IMP_LFSM <- cbind(select(SIRF_USD_IMP_LSMUSD, Steps, Upper_3_USD, LCTR_USD, Lower_3_USD),
                                       select(SIRF_EUR_IMP_LSMEUR, Upper_3_EUR, LCTR_EUR, Lower_3_EUR),
                                       select(SIRF_JPY_IMP_LSMJPY, Upper_3_JPY, LCTR_JPY, Lower_3_JPY),
                                       select(SIRF_GBP_IMP_LSMGBP, Upper_3_GBP, LCTR_GBP, Lower_3_GBP),
                                       select(SIRF_NO_USD_IMP_LSMUSD, Upper_3_USD, LCTR_USD, Lower_3_USD),
                                       select(SIRF_NO_EUR_IMP_LSMEUR, Upper_3_EUR, LCTR_EUR, Lower_3_EUR),
                                       select(SIRF_NO_JPY_IMP_LSMJPY, Upper_3_JPY, LCTR_JPY, Lower_3_JPY),
                                       select(SIRF_NO_GBP_IMP_LSMGBP, Upper_3_GBP, LCTR_GBP, Lower_3_GBP))

colnames(g_SIRF_NO_RESP_LCTR_IMP_LFSM)[15] <- "LCTR_USD_NO"
colnames(g_SIRF_NO_RESP_LCTR_IMP_LFSM)[18] <- "LCTR_EUR_NO"
colnames(g_SIRF_NO_RESP_LCTR_IMP_LFSM)[21] <- "LCTR_JPY_NO"
colnames(g_SIRF_NO_RESP_LCTR_IMP_LFSM)[24] <- "LCTR_GBP_NO"
colnames(g_SIRF_NO_RESP_LCTR_IMP_LFSM)[14] <- "Upper_3_USD_NO"
colnames(g_SIRF_NO_RESP_LCTR_IMP_LFSM)[16] <- "Lower_3_USD_NO"
colnames(g_SIRF_NO_RESP_LCTR_IMP_LFSM)[17] <- "Upper_3_EUR_NO"
colnames(g_SIRF_NO_RESP_LCTR_IMP_LFSM)[19] <- "Lower_3_EUR_NO"
colnames(g_SIRF_NO_RESP_LCTR_IMP_LFSM)[20] <- "Upper_3_JPY_NO"
colnames(g_SIRF_NO_RESP_LCTR_IMP_LFSM)[22] <- "Lower_3_JPY_NO"
colnames(g_SIRF_NO_RESP_LCTR_IMP_LFSM)[23] <- "Upper_3_GBP_NO"
colnames(g_SIRF_NO_RESP_LCTR_IMP_LFSM)[25] <- "Lower_3_GBP_NO"

g1_SIRF_NO_RESP_LCTR_IMP_LFSM <-
  ggplot(g_SIRF_NO_RESP_LCTR_IMP_LFSM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LCTR_USD, color = "red"), size = 1) +
  geom_line(aes(y = Lower_3_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_EUR, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LCTR_EUR, color = "red"), size = 1) +
  geom_line(aes(y = Lower_3_EUR, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_JPY, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LCTR_JPY, color = "red"), size = 1) +
  geom_line(aes(y = Lower_3_JPY, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_GBP, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LCTR_GBP, color = "red"), size = 1) +
  geom_line(aes(y = Lower_3_GBP, color = "red"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_USD, ymax = Upper_3_USD), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_EUR, ymax = Upper_3_EUR), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_JPY, ymax = Upper_3_JPY), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_GBP, ymax = Upper_3_GBP), fill = "red", alpha = 1/30) +
  geom_line(aes(y = Upper_3_USD_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LCTR_USD_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_USD_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_EUR_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LCTR_EUR_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_EUR_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_JPY_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LCTR_JPY_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_JPY_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_GBP_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LCTR_GBP_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_GBP_NO, color = "black"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_USD_NO, ymax = Upper_3_USD_NO), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_EUR_NO, ymax = Upper_3_EUR_NO), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_JPY_NO, ymax = Upper_3_JPY_NO), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_GBP_NO, ymax = Upper_3_GBP_NO), fill = "black", alpha = 1/30) +
  scale_colour_manual("", values = c("red", "red", "red", "red", "red", "red",
                                     "red", "red", "red", "red", "red", "red",
                                     "black", "black", "black", "black", "black", "black",
                                     "black", "black", "black", "black", "black", "black"),
                      breaks = c("red", "red", "red", "red", "red", "red",
                                 "red", "red", "red", "red", "red", "red",
                                 "black", "black", "black", "black", "black", "black",
                                 "black", "black", "black", "black", "black", "black"),
                      labels = c("USD", "USD", "USD", "EUR", "EUR", "EUR",
                                 "JPY", "JPY", "JPY", "GBP", "GBP", "GBP",
                                 "USD", "USD", "USD", "EUR", "EUR", "EUR",
                                 "JPY", "JPY", "JPY", "GBP", "GBP", "GBP")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10", size = 11),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 11)) + 
  ggtitle(expression(paste("Foreign stock market (", italic("FSM"[i]), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# IMPULSE LSM ####

g_SIRF_NO_RESP_LCTR_IMP_LSM <- cbind(select(SIRF_USD_IMP_LSM, Steps, Upper_3_USD, LCTR_USD, Lower_3_USD), 
                                      select(SIRF_EUR_IMP_LSM, Upper_3_EUR, LCTR_EUR, Lower_3_EUR),
                                      select(SIRF_JPY_IMP_LSM, Upper_3_JPY, LCTR_JPY, Lower_3_JPY),
                                      select(SIRF_GBP_IMP_LSM, Upper_3_GBP, LCTR_GBP, Lower_3_GBP),
                                      select(SIRF_NO_USD_IMP_LSM, Upper_3_USD, LCTR_USD, Lower_3_USD),
                                      select(SIRF_NO_EUR_IMP_LSM, Upper_3_EUR, LCTR_EUR, Lower_3_EUR),
                                      select(SIRF_NO_JPY_IMP_LSM, Upper_3_JPY, LCTR_JPY, Lower_3_JPY),
                                      select(SIRF_NO_GBP_IMP_LSM, Upper_3_GBP, LCTR_GBP, Lower_3_GBP))

colnames(g_SIRF_NO_RESP_LCTR_IMP_LSM)[15] <- "LCTR_USD_NO"
colnames(g_SIRF_NO_RESP_LCTR_IMP_LSM)[18] <- "LCTR_EUR_NO"
colnames(g_SIRF_NO_RESP_LCTR_IMP_LSM)[21] <- "LCTR_JPY_NO"
colnames(g_SIRF_NO_RESP_LCTR_IMP_LSM)[24] <- "LCTR_GBP_NO"
colnames(g_SIRF_NO_RESP_LCTR_IMP_LSM)[14] <- "Upper_3_USD_NO"
colnames(g_SIRF_NO_RESP_LCTR_IMP_LSM)[16] <- "Lower_3_USD_NO"
colnames(g_SIRF_NO_RESP_LCTR_IMP_LSM)[17] <- "Upper_3_EUR_NO"
colnames(g_SIRF_NO_RESP_LCTR_IMP_LSM)[19] <- "Lower_3_EUR_NO"
colnames(g_SIRF_NO_RESP_LCTR_IMP_LSM)[20] <- "Upper_3_JPY_NO"
colnames(g_SIRF_NO_RESP_LCTR_IMP_LSM)[22] <- "Lower_3_JPY_NO"
colnames(g_SIRF_NO_RESP_LCTR_IMP_LSM)[23] <- "Upper_3_GBP_NO"
colnames(g_SIRF_NO_RESP_LCTR_IMP_LSM)[25] <- "Lower_3_GBP_NO"

g1_SIRF_NO_RESP_LCTR_IMP_LSM <-
  ggplot(g_SIRF_NO_RESP_LCTR_IMP_LSM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LCTR_USD, color = "red"), size = 1) +
  geom_line(aes(y = Lower_3_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_EUR, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LCTR_EUR, color = "red"), size = 1) +
  geom_line(aes(y = Lower_3_EUR, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_JPY, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LCTR_JPY, color = "red"), size = 1) +
  geom_line(aes(y = Lower_3_JPY, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_GBP, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LCTR_GBP, color = "red"), size = 1) +
  geom_line(aes(y = Lower_3_GBP, color = "red"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_USD, ymax = Upper_3_USD), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_EUR, ymax = Upper_3_EUR), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_JPY, ymax = Upper_3_JPY), fill = "red", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_GBP, ymax = Upper_3_GBP), fill = "red", alpha = 1/30) +
  geom_line(aes(y = Upper_3_USD_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LCTR_USD_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_USD_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_EUR_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LCTR_EUR_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_EUR_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_JPY_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LCTR_JPY_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_JPY_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_GBP_NO, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LCTR_GBP_NO, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_GBP_NO, color = "black"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_USD_NO, ymax = Upper_3_USD_NO), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_EUR_NO, ymax = Upper_3_EUR_NO), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_JPY_NO, ymax = Upper_3_JPY_NO), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_GBP_NO, ymax = Upper_3_GBP_NO), fill = "black", alpha = 1/30) +
  scale_colour_manual("", values = c("red", "red", "red", "red", "red", "red",
                                     "red", "red", "red", "red", "red", "red",
                                     "black", "black", "black", "black", "black", "black",
                                     "black", "black", "black", "black", "black", "black"),
                      breaks = c("red", "red", "red", "red", "red", "red",
                                 "red", "red", "red", "red", "red", "red",
                                 "black", "black", "black", "black", "black", "black",
                                 "black", "black", "black", "black", "black", "black"),
                      labels = c("USD", "USD", "USD", "EUR", "EUR", "EUR",
                                 "JPY", "JPY", "JPY", "GBP", "GBP", "GBP",
                                 "USD", "USD", "USD", "EUR", "EUR", "EUR",
                                 "JPY", "JPY", "JPY", "GBP", "GBP", "GBP")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10", size = 11),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 11)) + 
  ggtitle(expression(paste("Swiss stock market (", italic("SM"), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# MERGE PLOTS ####

gSIRF_NO40_RESP40_temp1 <- plot_grid(g1_SIRF_NO_RESP_LCTR_IMP_IRD, g1_SIRF_NO_RESP_LCTR_IMP_LVIX, g1_SIRF_NO_RESP_LCTR_IMP_LER, ncol = 3, align = "hv")
gSIRF_NO40_RESP40_temp2 <- plot_grid(NULL, g1_SIRF_NO_RESP_LCTR_IMP_LFSM, g1_SIRF_NO_RESP_LCTR_IMP_LSM, NULL, ncol = 4, rel_widths = c(0.17,0.33,0.33,0.17))
gSIRF_NO40_RESP40 <- plot_grid(gSIRF_NO40_RESP40_temp1, gSIRF_NO40_RESP40_temp2, ncol = 1)
gSIRF_NO40_RESP40 <- plot_grid(gSIRF_NO40_RESP40, gSIRF_NO40_legend, ncol = 1, rel_heights = c(1, 0.05))
print(gSIRF_NO40_RESP40)
ggsave(filename = "gSIRF_NO40_RESP40.png", gSIRF_NO40_RESP40,
       width = 10, height = 5, dpi = 600, units = "in", device='png')

