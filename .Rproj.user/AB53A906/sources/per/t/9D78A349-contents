library(dplyr)
library(readxl)
library(ggplot2)
library(cowplot)
library("extrafont")
loadfonts()

#### COIRF - USD ####

COIRF_USD <- read_excel("STATA/NEW ER (LOG)/IRFS.xlsx", sheet = "COIRF - USD - 40")

COIRF_USD_IMP_IRDUSDSPOT <- COIRF_USD[3:44,1:25]
COIRF_USD_IMP_IRDUSDSPOT <- COIRF_USD_IMP_IRDUSDSPOT[-1,-c(1,2,6,10,14,18,22)]
Steps <- seq(from = 0, to = 40)
colnames(COIRF_USD_IMP_IRDUSDSPOT) <- c("IRDUSDSPOT", "Lower_1_USD", "Upper_1_USD", "LVIX_USD", "Lower_2_USD", "Upper_2_USD", "LCTR_USD", "Lower_3_USD", "Upper_3_USD",
                                        "LUSDCHF", "Lower_4_USD", "Upper_4_USD", "LSMUSD_USD", "Lower_5_USD", "Upper_5_USD", "LSM_USD", "Lower_6_USD", "Upper_6_USD")
COIRF_USD_IMP_IRDUSDSPOT <- cbind(Steps, COIRF_USD_IMP_IRDUSDSPOT)
COIRF_USD_IMP_IRDUSDSPOT <- sapply(COIRF_USD_IMP_IRDUSDSPOT,as.numeric) %>%
  as.data.frame()

COIRF_USD_IMP_LVIX <- COIRF_USD[50:91,1:25]
COIRF_USD_IMP_LVIX <- COIRF_USD_IMP_LVIX[-1,-c(1,2,6,10,14,18,22)]
colnames(COIRF_USD_IMP_LVIX) <- c("IRDUSDSPOT", "Lower_1_USD", "Upper_1_USD", "LVIX_USD", "Lower_2_USD", "Upper_2_USD", "LCTR_USD", "Lower_3_USD", "Upper_3_USD",
                                  "LUSDCHF", "Lower_4_USD", "Upper_4_USD", "LSMUSD_USD", "Lower_5_USD", "Upper_5_USD", "LSM_USD", "Lower_6_USD", "Upper_6_USD")
COIRF_USD_IMP_LVIX <- cbind(Steps, COIRF_USD_IMP_LVIX)
COIRF_USD_IMP_LVIX <- sapply(COIRF_USD_IMP_LVIX,as.numeric) %>%
  as.data.frame()

COIRF_USD_IMP_LCTR <- COIRF_USD[97:138,1:25]
COIRF_USD_IMP_LCTR <- COIRF_USD_IMP_LCTR[-1,-c(1,2,6,10,14,18,22)]
colnames(COIRF_USD_IMP_LCTR) <- c("IRDUSDSPOT", "Lower_1_USD", "Upper_1_USD", "LVIX_USD", "Lower_2_USD", "Upper_2_USD", "LCTR_USD", "Lower_3_USD", "Upper_3_USD",
                                  "LUSDCHF", "Lower_4_USD", "Upper_4_USD", "LSMUSD_USD", "Lower_5_USD", "Upper_5_USD", "LSM_USD", "Lower_6_USD", "Upper_6_USD")
COIRF_USD_IMP_LCTR <- cbind(Steps, COIRF_USD_IMP_LCTR)
COIRF_USD_IMP_LCTR <- sapply(COIRF_USD_IMP_LCTR,as.numeric) %>%
  as.data.frame()

COIRF_USD_IMP_LUSDCHF <- COIRF_USD[144:185,1:25]
COIRF_USD_IMP_LUSDCHF <- COIRF_USD_IMP_LUSDCHF[-1,-c(1,2,6,10,14,18,22)]
colnames(COIRF_USD_IMP_LUSDCHF) <- c("IRDUSDSPOT", "Lower_1_USD", "Upper_1_USD", "LVIX_USD", "Lower_2_USD", "Upper_2_USD", "LCTR_USD", "Lower_3_USD", "Upper_3_USD",
                                     "LUSDCHF", "Lower_4_USD", "Upper_4_USD", "LSMUSD_USD", "Lower_5_USD", "Upper_5_USD", "LSM_USD", "Lower_6_USD", "Upper_6_USD")
COIRF_USD_IMP_LUSDCHF <- cbind(Steps, COIRF_USD_IMP_LUSDCHF)
COIRF_USD_IMP_LUSDCHF <- sapply(COIRF_USD_IMP_LUSDCHF,as.numeric) %>%
  as.data.frame()

COIRF_USD_IMP_LSMUSD <- COIRF_USD[191:232,1:25]
COIRF_USD_IMP_LSMUSD <- COIRF_USD_IMP_LSMUSD[-1,-c(1,2,6,10,14,18,22)]
colnames(COIRF_USD_IMP_LSMUSD) <- c("IRDUSDSPOT", "Lower_1_USD", "Upper_1_USD", "LVIX_USD", "Lower_2_USD", "Upper_2_USD", "LCTR_USD", "Lower_3_USD", "Upper_3_USD",
                                    "LUSDCHF", "Lower_4_USD", "Upper_4_USD", "LSMUSD_USD", "Lower_5_USD", "Upper_5_USD", "LSM_USD", "Lower_6_USD", "Upper_6_USD")
COIRF_USD_IMP_LSMUSD <- cbind(Steps, COIRF_USD_IMP_LSMUSD)
COIRF_USD_IMP_LSMUSD <- sapply(COIRF_USD_IMP_LSMUSD,as.numeric) %>%
  as.data.frame()

COIRF_USD_IMP_LSM <- COIRF_USD[238:279,1:25]
COIRF_USD_IMP_LSM <- COIRF_USD_IMP_LSM[-1,-c(1,2,6,10,14,18,22)]
colnames(COIRF_USD_IMP_LSM) <- c("IRDUSDSPOT", "Lower_1_USD", "Upper_1_USD", "LVIX_USD", "Lower_2_USD", "Upper_2_USD", "LCTR_USD", "Lower_3_USD", "Upper_3_USD",
                                 "LUSDCHF", "Lower_4_USD", "Upper_4_USD", "LSMUSD_USD", "Lower_5_USD", "Upper_5_USD", "LSM_USD", "Lower_6_USD", "Upper_6_USD")
COIRF_USD_IMP_LSM <- cbind(Steps, COIRF_USD_IMP_LSM)
COIRF_USD_IMP_LSM <- sapply(COIRF_USD_IMP_LSM,as.numeric) %>%
  as.data.frame()

#### COIRF - EUR ####

COIRF_EUR <- read_excel("STATA/NEW ER (LOG)/IRFS.xlsx", sheet = "COIRF - EUR - 40")

COIRF_EUR_IMP_IRDEURSPOT <- COIRF_EUR[3:44,1:25]
COIRF_EUR_IMP_IRDEURSPOT <- COIRF_EUR_IMP_IRDEURSPOT[-1,-c(1,2,6,10,14,18,22)]
Steps <- seq(from = 0, to = 40)
colnames(COIRF_EUR_IMP_IRDEURSPOT) <- c("IRDEURSPOT", "Lower_1_EUR", "Upper_1_EUR", "LVIX_EUR", "Lower_2_EUR", "Upper_2_EUR", "LCTR_EUR", "Lower_3_EUR", "Upper_3_EUR",
                                        "LEURCHF", "Lower_4_EUR", "Upper_4_EUR", "LSMEUR_EUR", "Lower_5_EUR", "Upper_5_EUR", "LSM_EUR", "Lower_6_EUR", "Upper_6_EUR")
COIRF_EUR_IMP_IRDEURSPOT <- cbind(Steps, COIRF_EUR_IMP_IRDEURSPOT)
COIRF_EUR_IMP_IRDEURSPOT <- sapply(COIRF_EUR_IMP_IRDEURSPOT,as.numeric) %>%
  as.data.frame()

COIRF_EUR_IMP_LVIX <- COIRF_EUR[50:91,1:25]
COIRF_EUR_IMP_LVIX <- COIRF_EUR_IMP_LVIX[-1,-c(1,2,6,10,14,18,22)]
colnames(COIRF_EUR_IMP_LVIX) <- c("IRDEURSPOT", "Lower_1_EUR", "Upper_1_EUR", "LVIX_EUR", "Lower_2_EUR", "Upper_2_EUR", "LCTR_EUR", "Lower_3_EUR", "Upper_3_EUR",
                                  "LEURCHF", "Lower_4_EUR", "Upper_4_EUR", "LSMEUR_EUR", "Lower_5_EUR", "Upper_5_EUR", "LSM_EUR", "Lower_6_EUR", "Upper_6_EUR")
COIRF_EUR_IMP_LVIX <- cbind(Steps, COIRF_EUR_IMP_LVIX)
COIRF_EUR_IMP_LVIX <- sapply(COIRF_EUR_IMP_LVIX,as.numeric) %>%
  as.data.frame()

COIRF_EUR_IMP_LCTR <- COIRF_EUR[97:138,1:25]
COIRF_EUR_IMP_LCTR <- COIRF_EUR_IMP_LCTR[-1,-c(1,2,6,10,14,18,22)]
colnames(COIRF_EUR_IMP_LCTR) <- c("IRDEURSPOT", "Lower_1_EUR", "Upper_1_EUR", "LVIX_EUR", "Lower_2_EUR", "Upper_2_EUR", "LCTR_EUR", "Lower_3_EUR", "Upper_3_EUR",
                                  "LEURCHF", "Lower_4_EUR", "Upper_4_EUR", "LSMEUR_EUR", "Lower_5_EUR", "Upper_5_EUR", "LSM_EUR", "Lower_6_EUR", "Upper_6_EUR")
COIRF_EUR_IMP_LCTR <- cbind(Steps, COIRF_EUR_IMP_LCTR)
COIRF_EUR_IMP_LCTR <- sapply(COIRF_EUR_IMP_LCTR,as.numeric) %>%
  as.data.frame()

COIRF_EUR_IMP_LEURCHF <- COIRF_EUR[144:185,1:25]
COIRF_EUR_IMP_LEURCHF <- COIRF_EUR_IMP_LEURCHF[-1,-c(1,2,6,10,14,18,22)]
colnames(COIRF_EUR_IMP_LEURCHF) <- c("IRDEURSPOT", "Lower_1_EUR", "Upper_1_EUR", "LVIX_EUR", "Lower_2_EUR", "Upper_2_EUR", "LCTR_EUR", "Lower_3_EUR", "Upper_3_EUR",
                                     "LEURCHF", "Lower_4_EUR", "Upper_4_EUR", "LSMEUR_EUR", "Lower_5_EUR", "Upper_5_EUR", "LSM_EUR", "Lower_6_EUR", "Upper_6_EUR")
COIRF_EUR_IMP_LEURCHF <- cbind(Steps, COIRF_EUR_IMP_LEURCHF)
COIRF_EUR_IMP_LEURCHF <- sapply(COIRF_EUR_IMP_LEURCHF,as.numeric) %>%
  as.data.frame()

COIRF_EUR_IMP_LSMEUR <- COIRF_EUR[191:232,1:25]
COIRF_EUR_IMP_LSMEUR <- COIRF_EUR_IMP_LSMEUR[-1,-c(1,2,6,10,14,18,22)]
colnames(COIRF_EUR_IMP_LSMEUR) <- c("IRDEURSPOT", "Lower_1_EUR", "Upper_1_EUR", "LVIX_EUR", "Lower_2_EUR", "Upper_2_EUR", "LCTR_EUR", "Lower_3_EUR", "Upper_3_EUR",
                                    "LEURCHF", "Lower_4_EUR", "Upper_4_EUR", "LSMEUR_EUR", "Lower_5_EUR", "Upper_5_EUR", "LSM_EUR", "Lower_6_EUR", "Upper_6_EUR")
COIRF_EUR_IMP_LSMEUR <- cbind(Steps, COIRF_EUR_IMP_LSMEUR)
COIRF_EUR_IMP_LSMEUR <- sapply(COIRF_EUR_IMP_LSMEUR,as.numeric) %>%
  as.data.frame()

COIRF_EUR_IMP_LSM <- COIRF_EUR[238:279,1:25]
COIRF_EUR_IMP_LSM <- COIRF_EUR_IMP_LSM[-1,-c(1,2,6,10,14,18,22)]
colnames(COIRF_EUR_IMP_LSM) <- c("IRDEURSPOT", "Lower_1_EUR", "Upper_1_EUR", "LVIX_EUR", "Lower_2_EUR", "Upper_2_EUR", "LCTR_EUR", "Lower_3_EUR", "Upper_3_EUR",
                                 "LEURCHF", "Lower_4_EUR", "Upper_4_EUR", "LSMEUR_EUR", "Lower_5_EUR", "Upper_5_EUR", "LSM_EUR", "Lower_6_EUR", "Upper_6_EUR")
COIRF_EUR_IMP_LSM <- cbind(Steps, COIRF_EUR_IMP_LSM)
COIRF_EUR_IMP_LSM <- sapply(COIRF_EUR_IMP_LSM,as.numeric) %>%
  as.data.frame()

#### COIRF - JPY ####

COIRF_JPY <- read_excel("STATA/NEW ER (LOG)/IRFS.xlsx", sheet = "COIRF - JPY - 40")

COIRF_JPY_IMP_IRDJPYSPOT <- COIRF_JPY[3:44,1:25]
COIRF_JPY_IMP_IRDJPYSPOT <- COIRF_JPY_IMP_IRDJPYSPOT[-1,-c(1,2,6,10,14,18,22)]
Steps <- seq(from = 0, to = 40)
colnames(COIRF_JPY_IMP_IRDJPYSPOT) <- c("IRDJPYSPOT", "Lower_1_JPY", "Upper_1_JPY", "LVIX_JPY", "Lower_2_JPY", "Upper_2_JPY", "LCTR_JPY", "Lower_3_JPY", "Upper_3_JPY",
                                        "LJPYCHF", "Lower_4_JPY", "Upper_4_JPY", "LSMJPY_JPY", "Lower_5_JPY", "Upper_5_JPY", "LSM_JPY", "Lower_6_JPY", "Upper_6_JPY")
COIRF_JPY_IMP_IRDJPYSPOT <- cbind(Steps, COIRF_JPY_IMP_IRDJPYSPOT)
COIRF_JPY_IMP_IRDJPYSPOT <- sapply(COIRF_JPY_IMP_IRDJPYSPOT,as.numeric) %>%
  as.data.frame()

COIRF_JPY_IMP_LVIX <- COIRF_JPY[50:91,1:25]
COIRF_JPY_IMP_LVIX <- COIRF_JPY_IMP_LVIX[-1,-c(1,2,6,10,14,18,22)]
colnames(COIRF_JPY_IMP_LVIX) <- c("IRDJPYSPOT", "Lower_1_JPY", "Upper_1_JPY", "LVIX_JPY", "Lower_2_JPY", "Upper_2_JPY", "LCTR_JPY", "Lower_3_JPY", "Upper_3_JPY",
                                  "LJPYCHF", "Lower_4_JPY", "Upper_4_JPY", "LSMJPY_JPY", "Lower_5_JPY", "Upper_5_JPY", "LSM_JPY", "Lower_6_JPY", "Upper_6_JPY")
COIRF_JPY_IMP_LVIX <- cbind(Steps, COIRF_JPY_IMP_LVIX)
COIRF_JPY_IMP_LVIX <- sapply(COIRF_JPY_IMP_LVIX,as.numeric) %>%
  as.data.frame()

COIRF_JPY_IMP_LCTR <- COIRF_JPY[97:138,1:25]
COIRF_JPY_IMP_LCTR <- COIRF_JPY_IMP_LCTR[-1,-c(1,2,6,10,14,18,22)]
colnames(COIRF_JPY_IMP_LCTR) <- c("IRDJPYSPOT", "Lower_1_JPY", "Upper_1_JPY", "LVIX_JPY", "Lower_2_JPY", "Upper_2_JPY", "LCTR_JPY", "Lower_3_JPY", "Upper_3_JPY",
                                  "LJPYCHF", "Lower_4_JPY", "Upper_4_JPY", "LSMJPY_JPY", "Lower_5_JPY", "Upper_5_JPY", "LSM_JPY", "Lower_6_JPY", "Upper_6_JPY")
COIRF_JPY_IMP_LCTR <- cbind(Steps, COIRF_JPY_IMP_LCTR)
COIRF_JPY_IMP_LCTR <- sapply(COIRF_JPY_IMP_LCTR,as.numeric) %>%
  as.data.frame()

COIRF_JPY_IMP_LJPYCHF <- COIRF_JPY[144:185,1:25]
COIRF_JPY_IMP_LJPYCHF <- COIRF_JPY_IMP_LJPYCHF[-1,-c(1,2,6,10,14,18,22)]
colnames(COIRF_JPY_IMP_LJPYCHF) <- c("IRDJPYSPOT", "Lower_1_JPY", "Upper_1_JPY", "LVIX_JPY", "Lower_2_JPY", "Upper_2_JPY", "LCTR_JPY", "Lower_3_JPY", "Upper_3_JPY",
                                     "LJPYCHF", "Lower_4_JPY", "Upper_4_JPY", "LSMJPY_JPY", "Lower_5_JPY", "Upper_5_JPY", "LSM_JPY", "Lower_6_JPY", "Upper_6_JPY")
COIRF_JPY_IMP_LJPYCHF <- cbind(Steps, COIRF_JPY_IMP_LJPYCHF)
COIRF_JPY_IMP_LJPYCHF <- sapply(COIRF_JPY_IMP_LJPYCHF,as.numeric) %>%
  as.data.frame()

COIRF_JPY_IMP_LSMJPY <- COIRF_JPY[191:232,1:25]
COIRF_JPY_IMP_LSMJPY <- COIRF_JPY_IMP_LSMJPY[-1,-c(1,2,6,10,14,18,22)]
colnames(COIRF_JPY_IMP_LSMJPY) <- c("IRDJPYSPOT", "Lower_1_JPY", "Upper_1_JPY", "LVIX_JPY", "Lower_2_JPY", "Upper_2_JPY", "LCTR_JPY", "Lower_3_JPY", "Upper_3_JPY",
                                    "LJPYCHF", "Lower_4_JPY", "Upper_4_JPY", "LSMJPY_JPY", "Lower_5_JPY", "Upper_5_JPY", "LSM_JPY", "Lower_6_JPY", "Upper_6_JPY")
COIRF_JPY_IMP_LSMJPY <- cbind(Steps, COIRF_JPY_IMP_LSMJPY)
COIRF_JPY_IMP_LSMJPY <- sapply(COIRF_JPY_IMP_LSMJPY,as.numeric) %>%
  as.data.frame()

COIRF_JPY_IMP_LSM <- COIRF_JPY[238:279,1:25]
COIRF_JPY_IMP_LSM <- COIRF_JPY_IMP_LSM[-1,-c(1,2,6,10,14,18,22)]
colnames(COIRF_JPY_IMP_LSM) <- c("IRDJPYSPOT", "Lower_1_JPY", "Upper_1_JPY", "LVIX_JPY", "Lower_2_JPY", "Upper_2_JPY", "LCTR_JPY", "Lower_3_JPY", "Upper_3_JPY",
                                 "LJPYCHF", "Lower_4_JPY", "Upper_4_JPY", "LSMJPY_JPY", "Lower_5_JPY", "Upper_5_JPY", "LSM_JPY", "Lower_6_JPY", "Upper_6_JPY")
COIRF_JPY_IMP_LSM <- cbind(Steps, COIRF_JPY_IMP_LSM)
COIRF_JPY_IMP_LSM <- sapply(COIRF_JPY_IMP_LSM,as.numeric) %>%
  as.data.frame()

#### COIRF - GBP ####

COIRF_GBP <- read_excel("STATA/NEW ER (LOG)/IRFS.xlsx", sheet = "COIRF - GBP - 40")

COIRF_GBP_IMP_IRDGBPSPOT <- COIRF_GBP[3:44,1:25]
COIRF_GBP_IMP_IRDGBPSPOT <- COIRF_GBP_IMP_IRDGBPSPOT[-1,-c(1,2,6,10,14,18,22)]
Steps <- seq(from = 0, to = 40)
colnames(COIRF_GBP_IMP_IRDGBPSPOT) <- c("IRDGBPSPOT", "Lower_1_GBP", "Upper_1_GBP", "LVIX_GBP", "Lower_2_GBP", "Upper_2_GBP", "LCTR_GBP", "Lower_3_GBP", "Upper_3_GBP",
                                        "LGBPCHF", "Lower_4_GBP", "Upper_4_GBP", "LSMGBP_GBP", "Lower_5_GBP", "Upper_5_GBP", "LSM_GBP", "Lower_6_GBP", "Upper_6_GBP")
COIRF_GBP_IMP_IRDGBPSPOT <- cbind(Steps, COIRF_GBP_IMP_IRDGBPSPOT)
COIRF_GBP_IMP_IRDGBPSPOT <- sapply(COIRF_GBP_IMP_IRDGBPSPOT,as.numeric) %>%
  as.data.frame()

COIRF_GBP_IMP_LVIX <- COIRF_GBP[50:91,1:25]
COIRF_GBP_IMP_LVIX <- COIRF_GBP_IMP_LVIX[-1,-c(1,2,6,10,14,18,22)]
colnames(COIRF_GBP_IMP_LVIX) <- c("IRDGBPSPOT", "Lower_1_GBP", "Upper_1_GBP", "LVIX_GBP", "Lower_2_GBP", "Upper_2_GBP", "LCTR_GBP", "Lower_3_GBP", "Upper_3_GBP",
                                  "LGBPCHF", "Lower_4_GBP", "Upper_4_GBP", "LSMGBP_GBP", "Lower_5_GBP", "Upper_5_GBP", "LSM_GBP", "Lower_6_GBP", "Upper_6_GBP")
COIRF_GBP_IMP_LVIX <- cbind(Steps, COIRF_GBP_IMP_LVIX)
COIRF_GBP_IMP_LVIX <- sapply(COIRF_GBP_IMP_LVIX,as.numeric) %>%
  as.data.frame()

COIRF_GBP_IMP_LCTR <- COIRF_GBP[97:138,1:25]
COIRF_GBP_IMP_LCTR <- COIRF_GBP_IMP_LCTR[-1,-c(1,2,6,10,14,18,22)]
colnames(COIRF_GBP_IMP_LCTR) <- c("IRDGBPSPOT", "Lower_1_GBP", "Upper_1_GBP", "LVIX_GBP", "Lower_2_GBP", "Upper_2_GBP", "LCTR_GBP", "Lower_3_GBP", "Upper_3_GBP",
                                  "LGBPCHF", "Lower_4_GBP", "Upper_4_GBP", "LSMGBP_GBP", "Lower_5_GBP", "Upper_5_GBP", "LSM_GBP", "Lower_6_GBP", "Upper_6_GBP")
COIRF_GBP_IMP_LCTR <- cbind(Steps, COIRF_GBP_IMP_LCTR)
COIRF_GBP_IMP_LCTR <- sapply(COIRF_GBP_IMP_LCTR,as.numeric) %>%
  as.data.frame()

COIRF_GBP_IMP_LGBPCHF <- COIRF_GBP[144:185,1:25]
COIRF_GBP_IMP_LGBPCHF <- COIRF_GBP_IMP_LGBPCHF[-1,-c(1,2,6,10,14,18,22)]
colnames(COIRF_GBP_IMP_LGBPCHF) <- c("IRDGBPSPOT", "Lower_1_GBP", "Upper_1_GBP", "LVIX_GBP", "Lower_2_GBP", "Upper_2_GBP", "LCTR_GBP", "Lower_3_GBP", "Upper_3_GBP",
                                     "LGBPCHF", "Lower_4_GBP", "Upper_4_GBP", "LSMGBP_GBP", "Lower_5_GBP", "Upper_5_GBP", "LSM_GBP", "Lower_6_GBP", "Upper_6_GBP")
COIRF_GBP_IMP_LGBPCHF <- cbind(Steps, COIRF_GBP_IMP_LGBPCHF)
COIRF_GBP_IMP_LGBPCHF <- sapply(COIRF_GBP_IMP_LGBPCHF,as.numeric) %>%
  as.data.frame()

COIRF_GBP_IMP_LSMGBP <- COIRF_GBP[191:232,1:25]
COIRF_GBP_IMP_LSMGBP <- COIRF_GBP_IMP_LSMGBP[-1,-c(1,2,6,10,14,18,22)]
colnames(COIRF_GBP_IMP_LSMGBP) <- c("IRDGBPSPOT", "Lower_1_GBP", "Upper_1_GBP", "LVIX_GBP", "Lower_2_GBP", "Upper_2_GBP", "LCTR_GBP", "Lower_3_GBP", "Upper_3_GBP",
                                    "LGBPCHF", "Lower_4_GBP", "Upper_4_GBP", "LSMGBP_GBP", "Lower_5_GBP", "Upper_5_GBP", "LSM_GBP", "Lower_6_GBP", "Upper_6_GBP")
COIRF_GBP_IMP_LSMGBP <- cbind(Steps, COIRF_GBP_IMP_LSMGBP)
COIRF_GBP_IMP_LSMGBP <- sapply(COIRF_GBP_IMP_LSMGBP,as.numeric) %>%
  as.data.frame()

COIRF_GBP_IMP_LSM <- COIRF_GBP[238:279,1:25]
COIRF_GBP_IMP_LSM <- COIRF_GBP_IMP_LSM[-1,-c(1,2,6,10,14,18,22)]
colnames(COIRF_GBP_IMP_LSM) <- c("IRDGBPSPOT", "Lower_1_GBP", "Upper_1_GBP", "LVIX_GBP", "Lower_2_GBP", "Upper_2_GBP", "LCTR_GBP", "Lower_3_GBP", "Upper_3_GBP",
                                 "LGBPCHF", "Lower_4_GBP", "Upper_4_GBP", "LSMGBP_GBP", "Lower_5_GBP", "Upper_5_GBP", "LSM_GBP", "Lower_6_GBP", "Upper_6_GBP")
COIRF_GBP_IMP_LSM <- cbind(Steps, COIRF_GBP_IMP_LSM)
COIRF_GBP_IMP_LSM <- sapply(COIRF_GBP_IMP_LSM,as.numeric) %>%
  as.data.frame()

#### SIRF - USD ####

SIRF_USD <- read_excel("STATA/NEW ER (LOG)/IRFS.xlsx", sheet = "SIRF - USD - 40")

SIRF_USD_IMP_IRDUSDSPOT <- SIRF_USD[3:44,1:25]
SIRF_USD_IMP_IRDUSDSPOT <- SIRF_USD_IMP_IRDUSDSPOT[-1,-c(1,2,6,10,14,18,22)]
Steps <- seq(from = 0, to = 40)
colnames(SIRF_USD_IMP_IRDUSDSPOT) <- c("IRDUSDSPOT", "Lower_1_USD", "Upper_1_USD", "LVIX_USD", "Lower_2_USD", "Upper_2_USD", "LCTR_USD", "Lower_3_USD", "Upper_3_USD",
                                       "LUSDCHF", "Lower_4_USD", "Upper_4_USD", "LSMUSD_USD", "Lower_5_USD", "Upper_5_USD", "LSM_USD", "Lower_6_USD", "Upper_6_USD")
SIRF_USD_IMP_IRDUSDSPOT <- cbind(Steps, SIRF_USD_IMP_IRDUSDSPOT)
SIRF_USD_IMP_IRDUSDSPOT <- sapply(SIRF_USD_IMP_IRDUSDSPOT,as.numeric) %>%
  as.data.frame()

SIRF_USD_IMP_LVIX <- SIRF_USD[50:91,1:25]
SIRF_USD_IMP_LVIX <- SIRF_USD_IMP_LVIX[-1,-c(1,2,6,10,14,18,22)]
colnames(SIRF_USD_IMP_LVIX) <- c("IRDUSDSPOT", "Lower_1_USD", "Upper_1_USD", "LVIX_USD", "Lower_2_USD", "Upper_2_USD", "LCTR_USD", "Lower_3_USD", "Upper_3_USD",
                                 "LUSDCHF", "Lower_4_USD", "Upper_4_USD", "LSMUSD_USD", "Lower_5_USD", "Upper_5_USD", "LSM_USD", "Lower_6_USD", "Upper_6_USD")
SIRF_USD_IMP_LVIX <- cbind(Steps, SIRF_USD_IMP_LVIX)
SIRF_USD_IMP_LVIX <- sapply(SIRF_USD_IMP_LVIX,as.numeric) %>%
  as.data.frame()

SIRF_USD_IMP_LCTR <- SIRF_USD[97:138,1:25]
SIRF_USD_IMP_LCTR <- SIRF_USD_IMP_LCTR[-1,-c(1,2,6,10,14,18,22)]
colnames(SIRF_USD_IMP_LCTR) <- c("IRDUSDSPOT", "Lower_1_USD", "Upper_1_USD", "LVIX_USD", "Lower_2_USD", "Upper_2_USD", "LCTR_USD", "Lower_3_USD", "Upper_3_USD",
                                 "LUSDCHF", "Lower_4_USD", "Upper_4_USD", "LSMUSD_USD", "Lower_5_USD", "Upper_5_USD", "LSM_USD", "Lower_6_USD", "Upper_6_USD")
SIRF_USD_IMP_LCTR <- cbind(Steps, SIRF_USD_IMP_LCTR)
SIRF_USD_IMP_LCTR <- sapply(SIRF_USD_IMP_LCTR,as.numeric) %>%
  as.data.frame()

SIRF_USD_IMP_LUSDCHF <- SIRF_USD[144:185,1:25]
SIRF_USD_IMP_LUSDCHF <- SIRF_USD_IMP_LUSDCHF[-1,-c(1,2,6,10,14,18,22)]
colnames(SIRF_USD_IMP_LUSDCHF) <- c("IRDUSDSPOT", "Lower_1_USD", "Upper_1_USD", "LVIX_USD", "Lower_2_USD", "Upper_2_USD", "LCTR_USD", "Lower_3_USD", "Upper_3_USD",
                                    "LUSDCHF", "Lower_4_USD", "Upper_4_USD", "LSMUSD_USD", "Lower_5_USD", "Upper_5_USD", "LSM_USD", "Lower_6_USD", "Upper_6_USD")
SIRF_USD_IMP_LUSDCHF <- cbind(Steps, SIRF_USD_IMP_LUSDCHF)
SIRF_USD_IMP_LUSDCHF <- sapply(SIRF_USD_IMP_LUSDCHF,as.numeric) %>%
  as.data.frame()

SIRF_USD_IMP_LSMUSD <- SIRF_USD[191:232,1:25]
SIRF_USD_IMP_LSMUSD <- SIRF_USD_IMP_LSMUSD[-1,-c(1,2,6,10,14,18,22)]
colnames(SIRF_USD_IMP_LSMUSD) <- c("IRDUSDSPOT", "Lower_1_USD", "Upper_1_USD", "LVIX_USD", "Lower_2_USD", "Upper_2_USD", "LCTR_USD", "Lower_3_USD", "Upper_3_USD",
                                   "LUSDCHF", "Lower_4_USD", "Upper_4_USD", "LSMUSD_USD", "Lower_5_USD", "Upper_5_USD", "LSM_USD", "Lower_6_USD", "Upper_6_USD")
SIRF_USD_IMP_LSMUSD <- cbind(Steps, SIRF_USD_IMP_LSMUSD)
SIRF_USD_IMP_LSMUSD <- sapply(SIRF_USD_IMP_LSMUSD,as.numeric) %>%
  as.data.frame()

SIRF_USD_IMP_LSM <- SIRF_USD[238:279,1:25]
SIRF_USD_IMP_LSM <- SIRF_USD_IMP_LSM[-1,-c(1,2,6,10,14,18,22)]
colnames(SIRF_USD_IMP_LSM) <- c("IRDUSDSPOT", "Lower_1_USD", "Upper_1_USD", "LVIX_USD", "Lower_2_USD", "Upper_2_USD", "LCTR_USD", "Lower_3_USD", "Upper_3_USD",
                                "LUSDCHF", "Lower_4_USD", "Upper_4_USD", "LSMUSD_USD", "Lower_5_USD", "Upper_5_USD", "LSM_USD", "Lower_6_USD", "Upper_6_USD")
SIRF_USD_IMP_LSM <- cbind(Steps, SIRF_USD_IMP_LSM)
SIRF_USD_IMP_LSM <- sapply(SIRF_USD_IMP_LSM,as.numeric) %>%
  as.data.frame()

#### SIRF - EUR ####

SIRF_EUR <- read_excel("STATA/NEW ER (LOG)/IRFS.xlsx", sheet = "SIRF - EUR - 40")

SIRF_EUR_IMP_IRDEURSPOT <- SIRF_EUR[3:44,1:25]
SIRF_EUR_IMP_IRDEURSPOT <- SIRF_EUR_IMP_IRDEURSPOT[-1,-c(1,2,6,10,14,18,22)]
Steps <- seq(from = 0, to = 40)
colnames(SIRF_EUR_IMP_IRDEURSPOT) <- c("IRDEURSPOT", "Lower_1_EUR", "Upper_1_EUR", "LVIX_EUR", "Lower_2_EUR", "Upper_2_EUR", "LCTR_EUR", "Lower_3_EUR", "Upper_3_EUR",
                                       "LEURCHF", "Lower_4_EUR", "Upper_4_EUR", "LSMEUR_EUR", "Lower_5_EUR", "Upper_5_EUR", "LSM_EUR", "Lower_6_EUR", "Upper_6_EUR")
SIRF_EUR_IMP_IRDEURSPOT <- cbind(Steps, SIRF_EUR_IMP_IRDEURSPOT)
SIRF_EUR_IMP_IRDEURSPOT <- sapply(SIRF_EUR_IMP_IRDEURSPOT,as.numeric) %>%
  as.data.frame()

SIRF_EUR_IMP_LVIX <- SIRF_EUR[50:91,1:25]
SIRF_EUR_IMP_LVIX <- SIRF_EUR_IMP_LVIX[-1,-c(1,2,6,10,14,18,22)]
colnames(SIRF_EUR_IMP_LVIX) <- c("IRDEURSPOT", "Lower_1_EUR", "Upper_1_EUR", "LVIX_EUR", "Lower_2_EUR", "Upper_2_EUR", "LCTR_EUR", "Lower_3_EUR", "Upper_3_EUR",
                                 "LEURCHF", "Lower_4_EUR", "Upper_4_EUR", "LSMEUR_EUR", "Lower_5_EUR", "Upper_5_EUR", "LSM_EUR", "Lower_6_EUR", "Upper_6_EUR")
SIRF_EUR_IMP_LVIX <- cbind(Steps, SIRF_EUR_IMP_LVIX)
SIRF_EUR_IMP_LVIX <- sapply(SIRF_EUR_IMP_LVIX,as.numeric) %>%
  as.data.frame()

SIRF_EUR_IMP_LCTR <- SIRF_EUR[97:138,1:25]
SIRF_EUR_IMP_LCTR <- SIRF_EUR_IMP_LCTR[-1,-c(1,2,6,10,14,18,22)]
colnames(SIRF_EUR_IMP_LCTR) <- c("IRDEURSPOT", "Lower_1_EUR", "Upper_1_EUR", "LVIX_EUR", "Lower_2_EUR", "Upper_2_EUR", "LCTR_EUR", "Lower_3_EUR", "Upper_3_EUR",
                                 "LEURCHF", "Lower_4_EUR", "Upper_4_EUR", "LSMEUR_EUR", "Lower_5_EUR", "Upper_5_EUR", "LSM_EUR", "Lower_6_EUR", "Upper_6_EUR")
SIRF_EUR_IMP_LCTR <- cbind(Steps, SIRF_EUR_IMP_LCTR)
SIRF_EUR_IMP_LCTR <- sapply(SIRF_EUR_IMP_LCTR,as.numeric) %>%
  as.data.frame()

SIRF_EUR_IMP_LEURCHF <- SIRF_EUR[144:185,1:25]
SIRF_EUR_IMP_LEURCHF <- SIRF_EUR_IMP_LEURCHF[-1,-c(1,2,6,10,14,18,22)]
colnames(SIRF_EUR_IMP_LEURCHF) <- c("IRDEURSPOT", "Lower_1_EUR", "Upper_1_EUR", "LVIX_EUR", "Lower_2_EUR", "Upper_2_EUR", "LCTR_EUR", "Lower_3_EUR", "Upper_3_EUR",
                                    "LEURCHF", "Lower_4_EUR", "Upper_4_EUR", "LSMEUR_EUR", "Lower_5_EUR", "Upper_5_EUR", "LSM_EUR", "Lower_6_EUR", "Upper_6_EUR")
SIRF_EUR_IMP_LEURCHF <- cbind(Steps, SIRF_EUR_IMP_LEURCHF)
SIRF_EUR_IMP_LEURCHF <- sapply(SIRF_EUR_IMP_LEURCHF,as.numeric) %>%
  as.data.frame()

SIRF_EUR_IMP_LSMEUR <- SIRF_EUR[191:232,1:25]
SIRF_EUR_IMP_LSMEUR <- SIRF_EUR_IMP_LSMEUR[-1,-c(1,2,6,10,14,18,22)]
colnames(SIRF_EUR_IMP_LSMEUR) <- c("IRDEURSPOT", "Lower_1_EUR", "Upper_1_EUR", "LVIX_EUR", "Lower_2_EUR", "Upper_2_EUR", "LCTR_EUR", "Lower_3_EUR", "Upper_3_EUR",
                                   "LEURCHF", "Lower_4_EUR", "Upper_4_EUR", "LSMEUR_EUR", "Lower_5_EUR", "Upper_5_EUR", "LSM_EUR", "Lower_6_EUR", "Upper_6_EUR")
SIRF_EUR_IMP_LSMEUR <- cbind(Steps, SIRF_EUR_IMP_LSMEUR)
SIRF_EUR_IMP_LSMEUR <- sapply(SIRF_EUR_IMP_LSMEUR,as.numeric) %>%
  as.data.frame()

SIRF_EUR_IMP_LSM <- SIRF_EUR[238:279,1:25]
SIRF_EUR_IMP_LSM <- SIRF_EUR_IMP_LSM[-1,-c(1,2,6,10,14,18,22)]
colnames(SIRF_EUR_IMP_LSM) <- c("IRDEURSPOT", "Lower_1_EUR", "Upper_1_EUR", "LVIX_EUR", "Lower_2_EUR", "Upper_2_EUR", "LCTR_EUR", "Lower_3_EUR", "Upper_3_EUR",
                                "LEURCHF", "Lower_4_EUR", "Upper_4_EUR", "LSMEUR_EUR", "Lower_5_EUR", "Upper_5_EUR", "LSM_EUR", "Lower_6_EUR", "Upper_6_EUR")
SIRF_EUR_IMP_LSM <- cbind(Steps, SIRF_EUR_IMP_LSM)
SIRF_EUR_IMP_LSM <- sapply(SIRF_EUR_IMP_LSM,as.numeric) %>%
  as.data.frame()

#### SIRF - JPY ####

SIRF_JPY <- read_excel("STATA/NEW ER (LOG)/IRFS.xlsx", sheet = "SIRF - JPY - 40")

SIRF_JPY_IMP_IRDJPYSPOT <- SIRF_JPY[3:44,1:25]
SIRF_JPY_IMP_IRDJPYSPOT <- SIRF_JPY_IMP_IRDJPYSPOT[-1,-c(1,2,6,10,14,18,22)]
Steps <- seq(from = 0, to = 40)
colnames(SIRF_JPY_IMP_IRDJPYSPOT) <- c("IRDJPYSPOT", "Lower_1_JPY", "Upper_1_JPY", "LVIX_JPY", "Lower_2_JPY", "Upper_2_JPY", "LCTR_JPY", "Lower_3_JPY", "Upper_3_JPY",
                                       "LJPYCHF", "Lower_4_JPY", "Upper_4_JPY", "LSMJPY_JPY", "Lower_5_JPY", "Upper_5_JPY", "LSM_JPY", "Lower_6_JPY", "Upper_6_JPY")
SIRF_JPY_IMP_IRDJPYSPOT <- cbind(Steps, SIRF_JPY_IMP_IRDJPYSPOT)
SIRF_JPY_IMP_IRDJPYSPOT <- sapply(SIRF_JPY_IMP_IRDJPYSPOT,as.numeric) %>%
  as.data.frame()

SIRF_JPY_IMP_LVIX <- SIRF_JPY[50:91,1:25]
SIRF_JPY_IMP_LVIX <- SIRF_JPY_IMP_LVIX[-1,-c(1,2,6,10,14,18,22)]
colnames(SIRF_JPY_IMP_LVIX) <- c("IRDJPYSPOT", "Lower_1_JPY", "Upper_1_JPY", "LVIX_JPY", "Lower_2_JPY", "Upper_2_JPY", "LCTR_JPY", "Lower_3_JPY", "Upper_3_JPY",
                                 "LJPYCHF", "Lower_4_JPY", "Upper_4_JPY", "LSMJPY_JPY", "Lower_5_JPY", "Upper_5_JPY", "LSM_JPY", "Lower_6_JPY", "Upper_6_JPY")
SIRF_JPY_IMP_LVIX <- cbind(Steps, SIRF_JPY_IMP_LVIX)
SIRF_JPY_IMP_LVIX <- sapply(SIRF_JPY_IMP_LVIX,as.numeric) %>%
  as.data.frame()

SIRF_JPY_IMP_LCTR <- SIRF_JPY[97:138,1:25]
SIRF_JPY_IMP_LCTR <- SIRF_JPY_IMP_LCTR[-1,-c(1,2,6,10,14,18,22)]
colnames(SIRF_JPY_IMP_LCTR) <- c("IRDJPYSPOT", "Lower_1_JPY", "Upper_1_JPY", "LVIX_JPY", "Lower_2_JPY", "Upper_2_JPY", "LCTR_JPY", "Lower_3_JPY", "Upper_3_JPY",
                                 "LJPYCHF", "Lower_4_JPY", "Upper_4_JPY", "LSMJPY_JPY", "Lower_5_JPY", "Upper_5_JPY", "LSM_JPY", "Lower_6_JPY", "Upper_6_JPY")
SIRF_JPY_IMP_LCTR <- cbind(Steps, SIRF_JPY_IMP_LCTR)
SIRF_JPY_IMP_LCTR <- sapply(SIRF_JPY_IMP_LCTR,as.numeric) %>%
  as.data.frame()

SIRF_JPY_IMP_LJPYCHF <- SIRF_JPY[144:185,1:25]
SIRF_JPY_IMP_LJPYCHF <- SIRF_JPY_IMP_LJPYCHF[-1,-c(1,2,6,10,14,18,22)]
colnames(SIRF_JPY_IMP_LJPYCHF) <- c("IRDJPYSPOT", "Lower_1_JPY", "Upper_1_JPY", "LVIX_JPY", "Lower_2_JPY", "Upper_2_JPY", "LCTR_JPY", "Lower_3_JPY", "Upper_3_JPY",
                                    "LJPYCHF", "Lower_4_JPY", "Upper_4_JPY", "LSMJPY_JPY", "Lower_5_JPY", "Upper_5_JPY", "LSM_JPY", "Lower_6_JPY", "Upper_6_JPY")
SIRF_JPY_IMP_LJPYCHF <- cbind(Steps, SIRF_JPY_IMP_LJPYCHF)
SIRF_JPY_IMP_LJPYCHF <- sapply(SIRF_JPY_IMP_LJPYCHF,as.numeric) %>%
  as.data.frame()

SIRF_JPY_IMP_LSMJPY <- SIRF_JPY[191:232,1:25]
SIRF_JPY_IMP_LSMJPY <- SIRF_JPY_IMP_LSMJPY[-1,-c(1,2,6,10,14,18,22)]
colnames(SIRF_JPY_IMP_LSMJPY) <- c("IRDJPYSPOT", "Lower_1_JPY", "Upper_1_JPY", "LVIX_JPY", "Lower_2_JPY", "Upper_2_JPY", "LCTR_JPY", "Lower_3_JPY", "Upper_3_JPY",
                                   "LJPYCHF", "Lower_4_JPY", "Upper_4_JPY", "LSMJPY_JPY", "Lower_5_JPY", "Upper_5_JPY", "LSM_JPY", "Lower_6_JPY", "Upper_6_JPY")
SIRF_JPY_IMP_LSMJPY <- cbind(Steps, SIRF_JPY_IMP_LSMJPY)
SIRF_JPY_IMP_LSMJPY <- sapply(SIRF_JPY_IMP_LSMJPY,as.numeric) %>%
  as.data.frame()

SIRF_JPY_IMP_LSM <- SIRF_JPY[238:279,1:25]
SIRF_JPY_IMP_LSM <- SIRF_JPY_IMP_LSM[-1,-c(1,2,6,10,14,18,22)]
colnames(SIRF_JPY_IMP_LSM) <- c("IRDJPYSPOT", "Lower_1_JPY", "Upper_1_JPY", "LVIX_JPY", "Lower_2_JPY", "Upper_2_JPY", "LCTR_JPY", "Lower_3_JPY", "Upper_3_JPY",
                                "LJPYCHF", "Lower_4_JPY", "Upper_4_JPY", "LSMJPY_JPY", "Lower_5_JPY", "Upper_5_JPY", "LSM_JPY", "Lower_6_JPY", "Upper_6_JPY")
SIRF_JPY_IMP_LSM <- cbind(Steps, SIRF_JPY_IMP_LSM)
SIRF_JPY_IMP_LSM <- sapply(SIRF_JPY_IMP_LSM,as.numeric) %>%
  as.data.frame()

#### SIRF - GBP ####

SIRF_GBP <- read_excel("STATA/NEW ER (LOG)/IRFS.xlsx", sheet = "SIRF - GBP - 40")

SIRF_GBP_IMP_IRDGBPSPOT <- SIRF_GBP[3:44,1:25]
SIRF_GBP_IMP_IRDGBPSPOT <- SIRF_GBP_IMP_IRDGBPSPOT[-1,-c(1,2,6,10,14,18,22)]
Steps <- seq(from = 0, to = 40)
colnames(SIRF_GBP_IMP_IRDGBPSPOT) <- c("IRDGBPSPOT", "Lower_1_GBP", "Upper_1_GBP", "LVIX_GBP", "Lower_2_GBP", "Upper_2_GBP", "LCTR_GBP", "Lower_3_GBP", "Upper_3_GBP",
                                       "LGBPCHF", "Lower_4_GBP", "Upper_4_GBP", "LSMGBP_GBP", "Lower_5_GBP", "Upper_5_GBP", "LSM_GBP", "Lower_6_GBP", "Upper_6_GBP")
SIRF_GBP_IMP_IRDGBPSPOT <- cbind(Steps, SIRF_GBP_IMP_IRDGBPSPOT)
SIRF_GBP_IMP_IRDGBPSPOT <- sapply(SIRF_GBP_IMP_IRDGBPSPOT,as.numeric) %>%
  as.data.frame()

SIRF_GBP_IMP_LVIX <- SIRF_GBP[50:91,1:25]
SIRF_GBP_IMP_LVIX <- SIRF_GBP_IMP_LVIX[-1,-c(1,2,6,10,14,18,22)]
colnames(SIRF_GBP_IMP_LVIX) <- c("IRDGBPSPOT", "Lower_1_GBP", "Upper_1_GBP", "LVIX_GBP", "Lower_2_GBP", "Upper_2_GBP", "LCTR_GBP", "Lower_3_GBP", "Upper_3_GBP",
                                 "LGBPCHF", "Lower_4_GBP", "Upper_4_GBP", "LSMGBP_GBP", "Lower_5_GBP", "Upper_5_GBP", "LSM_GBP", "Lower_6_GBP", "Upper_6_GBP")
SIRF_GBP_IMP_LVIX <- cbind(Steps, SIRF_GBP_IMP_LVIX)
SIRF_GBP_IMP_LVIX <- sapply(SIRF_GBP_IMP_LVIX,as.numeric) %>%
  as.data.frame()

SIRF_GBP_IMP_LCTR <- SIRF_GBP[97:138,1:25]
SIRF_GBP_IMP_LCTR <- SIRF_GBP_IMP_LCTR[-1,-c(1,2,6,10,14,18,22)]
colnames(SIRF_GBP_IMP_LCTR) <- c("IRDGBPSPOT", "Lower_1_GBP", "Upper_1_GBP", "LVIX_GBP", "Lower_2_GBP", "Upper_2_GBP", "LCTR_GBP", "Lower_3_GBP", "Upper_3_GBP",
                                 "LGBPCHF", "Lower_4_GBP", "Upper_4_GBP", "LSMGBP_GBP", "Lower_5_GBP", "Upper_5_GBP", "LSM_GBP", "Lower_6_GBP", "Upper_6_GBP")
SIRF_GBP_IMP_LCTR <- cbind(Steps, SIRF_GBP_IMP_LCTR)
SIRF_GBP_IMP_LCTR <- sapply(SIRF_GBP_IMP_LCTR,as.numeric) %>%
  as.data.frame()

SIRF_GBP_IMP_LGBPCHF <- SIRF_GBP[144:185,1:25]
SIRF_GBP_IMP_LGBPCHF <- SIRF_GBP_IMP_LGBPCHF[-1,-c(1,2,6,10,14,18,22)]
colnames(SIRF_GBP_IMP_LGBPCHF) <- c("IRDGBPSPOT", "Lower_1_GBP", "Upper_1_GBP", "LVIX_GBP", "Lower_2_GBP", "Upper_2_GBP", "LCTR_GBP", "Lower_3_GBP", "Upper_3_GBP",
                                    "LGBPCHF", "Lower_4_GBP", "Upper_4_GBP", "LSMGBP_GBP", "Lower_5_GBP", "Upper_5_GBP", "LSM_GBP", "Lower_6_GBP", "Upper_6_GBP")
SIRF_GBP_IMP_LGBPCHF <- cbind(Steps, SIRF_GBP_IMP_LGBPCHF)
SIRF_GBP_IMP_LGBPCHF <- sapply(SIRF_GBP_IMP_LGBPCHF,as.numeric) %>%
  as.data.frame()

SIRF_GBP_IMP_LSMGBP <- SIRF_GBP[191:232,1:25]
SIRF_GBP_IMP_LSMGBP <- SIRF_GBP_IMP_LSMGBP[-1,-c(1,2,6,10,14,18,22)]
colnames(SIRF_GBP_IMP_LSMGBP) <- c("IRDGBPSPOT", "Lower_1_GBP", "Upper_1_GBP", "LVIX_GBP", "Lower_2_GBP", "Upper_2_GBP", "LCTR_GBP", "Lower_3_GBP", "Upper_3_GBP",
                                   "LGBPCHF", "Lower_4_GBP", "Upper_4_GBP", "LSMGBP_GBP", "Lower_5_GBP", "Upper_5_GBP", "LSM_GBP", "Lower_6_GBP", "Upper_6_GBP")
SIRF_GBP_IMP_LSMGBP <- cbind(Steps, SIRF_GBP_IMP_LSMGBP)
SIRF_GBP_IMP_LSMGBP <- sapply(SIRF_GBP_IMP_LSMGBP,as.numeric) %>%
  as.data.frame()

SIRF_GBP_IMP_LSM <- SIRF_GBP[238:279,1:25]
SIRF_GBP_IMP_LSM <- SIRF_GBP_IMP_LSM[-1,-c(1,2,6,10,14,18,22)]
colnames(SIRF_GBP_IMP_LSM) <- c("IRDGBPSPOT", "Lower_1_GBP", "Upper_1_GBP", "LVIX_GBP", "Lower_2_GBP", "Upper_2_GBP", "LCTR_GBP", "Lower_3_GBP", "Upper_3_GBP",
                                "LGBPCHF", "Lower_4_GBP", "Upper_4_GBP", "LSMGBP_GBP", "Lower_5_GBP", "Upper_5_GBP", "LSM_GBP", "Lower_6_GBP", "Upper_6_GBP")
SIRF_GBP_IMP_LSM <- cbind(Steps, SIRF_GBP_IMP_LSM)
SIRF_GBP_IMP_LSM <- sapply(SIRF_GBP_IMP_LSM,as.numeric) %>%
  as.data.frame()

### PLOTS ####
### COIRF ####
## IMPULSE LCTR ####
# RESPONSE INTEREST RATE DIFFERENTIAL ####

g_COIRF_IMP_LCTR_RESP_IRD <- cbind(select(COIRF_USD_IMP_LCTR, Steps, Upper_1_USD, IRDUSDSPOT, Lower_1_USD),
                                   select(COIRF_EUR_IMP_LCTR, Upper_1_EUR, IRDEURSPOT, Lower_1_EUR),
                                   select(COIRF_JPY_IMP_LCTR, Upper_1_JPY, IRDJPYSPOT, Lower_1_JPY),
                                   select(COIRF_GBP_IMP_LCTR, Upper_1_GBP, IRDGBPSPOT, Lower_1_GBP))

g1_COIRF_IMP_LCTR_RESP_IRD <-
  ggplot(g_COIRF_IMP_LCTR_RESP_IRD, aes(x = Steps)) + 
  geom_line(aes(y = Upper_1_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = IRDUSDSPOT, color = "red"), size = 1) +
  geom_line(aes(y = Lower_1_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_1_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = IRDEURSPOT, color = "orange"), size = 1) +
  geom_line(aes(y = Lower_1_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = Upper_1_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = IRDJPYSPOT, color = "green3"), size = 1) +
  geom_line(aes(y = Lower_1_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = Upper_1_GBP, color = "blue"), linetype = "dashed") +
  geom_line(aes(y = IRDGBPSPOT, color = "blue"), size = 1) +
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

# RESPONSE LVIX ####

g_COIRF_IMP_LCTR_RESP_LVIX <- cbind(select(COIRF_USD_IMP_LCTR, Steps, Upper_2_USD, LVIX_USD, Lower_2_USD), 
                                    select(COIRF_EUR_IMP_LCTR, Upper_2_EUR, LVIX_EUR, Lower_2_EUR),
                                    select(COIRF_JPY_IMP_LCTR, Upper_2_JPY, LVIX_JPY, Lower_2_JPY),
                                    select(COIRF_GBP_IMP_LCTR, Upper_2_GBP, LVIX_GBP, Lower_2_GBP))

g1_COIRF_IMP_LCTR_RESP_LVIX <-
  ggplot(g_COIRF_IMP_LCTR_RESP_LVIX, aes(x = Steps)) + 
  geom_line(aes(y = Upper_2_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LVIX_USD, color = "red"), size = 1) +
  geom_line(aes(y = Lower_2_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_2_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = LVIX_EUR, color = "orange"), size = 1) +
  geom_line(aes(y = Lower_2_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = Upper_2_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = LVIX_JPY, color = "green3"), size = 1) +
  geom_line(aes(y = Lower_2_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = Upper_2_GBP, color = "blue"), linetype = "dashed") +
  geom_line(aes(y = LVIX_GBP, color = "blue"), size = 1) +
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

g_COIRF_IMP_LCTR_RESP_LER <- cbind(select(COIRF_USD_IMP_LCTR, Steps, Upper_4_USD, LUSDCHF, Lower_4_USD),
                                   select(COIRF_EUR_IMP_LCTR, Upper_4_EUR, LEURCHF, Lower_4_EUR),
                                   select(COIRF_JPY_IMP_LCTR, Upper_4_JPY, LJPYCHF, Lower_4_JPY),
                                   select(COIRF_GBP_IMP_LCTR, Upper_4_GBP, LGBPCHF, Lower_4_GBP))

g1_COIRF_IMP_LCTR_RESP_LER <-
  ggplot(g_COIRF_IMP_LCTR_RESP_LER, aes(x = Steps)) + 
  geom_line(aes(y = Upper_4_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LUSDCHF, color = "red"), size = 1) +
  geom_line(aes(y = Lower_4_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_4_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = LEURCHF, color = "orange"), size = 1) +
  geom_line(aes(y = Lower_4_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = Upper_4_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = LJPYCHF, color = "green3"), size = 1) +
  geom_line(aes(y = Lower_4_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = Upper_4_GBP, color = "blue"), linetype = "dashed") +
  geom_line(aes(y = LGBPCHF, color = "blue"), size = 1) +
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

g_COIRF_IMP_LCTR_RESP_LFSM <- cbind(select(COIRF_USD_IMP_LCTR, Steps, Upper_5_USD, LSMUSD_USD, Lower_5_USD),
                                    select(COIRF_EUR_IMP_LCTR, Upper_5_EUR, LSMEUR_EUR, Lower_5_EUR),
                                    select(COIRF_JPY_IMP_LCTR, Upper_5_JPY, LSMJPY_JPY, Lower_5_JPY),
                                    select(COIRF_GBP_IMP_LCTR, Upper_5_GBP, LSMGBP_GBP, Lower_5_GBP))

g1_COIRF_IMP_LCTR_RESP_LFSM <-
  ggplot(g_COIRF_IMP_LCTR_RESP_LFSM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_5_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LSMUSD_USD, color = "red"), size = 1) +
  geom_line(aes(y = Lower_5_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_5_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = LSMEUR_EUR, color = "orange"), size = 1) +
  geom_line(aes(y = Lower_5_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = Upper_5_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = LSMJPY_JPY, color = "green3"), size = 1) +
  geom_line(aes(y = Lower_5_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = Upper_5_GBP, color = "blue"), linetype = "dashed") +
  geom_line(aes(y = LSMGBP_GBP, color = "blue"), size = 1) +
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

# RESPONSE LSM ####

g_COIRF_IMP_LCTR_RESP_LSM <- cbind(select(COIRF_USD_IMP_LCTR, Steps, Upper_6_USD, LSM_USD, Lower_6_USD), 
                                   select(COIRF_EUR_IMP_LCTR, Upper_6_EUR, LSM_EUR, Lower_6_EUR),
                                   select(COIRF_JPY_IMP_LCTR, Upper_6_JPY, LSM_JPY, Lower_6_JPY),
                                   select(COIRF_GBP_IMP_LCTR, Upper_6_GBP, LSM_GBP, Lower_6_GBP))

g1_COIRF_IMP_LCTR_RESP_LSM <-
  ggplot(g_COIRF_IMP_LCTR_RESP_LSM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_6_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LSM_USD, color = "red"), size = 1) +
  geom_line(aes(y = Lower_6_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_6_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = LSM_EUR, color = "orange"), size = 1) +
  geom_line(aes(y = Lower_6_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = Upper_6_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = LSM_JPY, color = "green3"), size = 1) +
  geom_line(aes(y = Lower_6_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = Upper_6_GBP, color = "blue"), linetype = "dashed") +
  geom_line(aes(y = LSM_GBP, color = "blue"), size = 1) +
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
  ggplot(g_COIRF_IMP_LCTR_RESP_LSM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_6_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LSM_USD, color = "red"), size = 1) +
  geom_line(aes(y = Lower_6_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_6_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = LSM_EUR, color = "orange"), size = 1) +
  geom_line(aes(y = Lower_6_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = Upper_6_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = LSM_JPY, color = "green3"), size = 1) +
  geom_line(aes(y = Lower_6_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = Upper_6_GBP, color = "blue"), linetype = "dashed") +
  geom_line(aes(y = LSM_GBP, color = "blue"), size = 1) +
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

gCOIRF40_temp1 <- plot_grid(g1_COIRF_IMP_LCTR_RESP_IRD, g1_COIRF_IMP_LCTR_RESP_LVIX, g1_COIRF_IMP_LCTR_RESP_LER, ncol = 3, align = "hv")
gCOIRF40_temp2 <- plot_grid(NULL, g1_COIRF_IMP_LCTR_RESP_LFSM, g1_COIRF_IMP_LCTR_RESP_LSM, NULL, ncol = 4, rel_widths = c(0.17,0.33,0.33,0.17))
gCOIRF40 <- plot_grid(gCOIRF40_temp1, gCOIRF40_temp2, ncol = 1)

gCOIRF40 <- plot_grid(gCOIRF40, gCOIRF40_legend, ncol = 1, rel_heights = c(1, 0.05))
print(gCOIRF40)
ggsave(filename = "gCOIRF40.png", gCOIRF40,
       width = 10, height = 5, dpi = 600, units = "in", device='png')

## RESPONSE LCTR ####
# IMPULSE INTEREST RATE DIFFERENTIAL ####

g_COIRF_RESP_LCTR_IMP_IRD <- cbind(select(COIRF_USD_IMP_IRDUSDSPOT, Steps, Upper_3_USD, LCTR_USD, Lower_3_USD),
                                   select(COIRF_EUR_IMP_IRDEURSPOT, Upper_3_EUR, LCTR_EUR, Lower_3_EUR),
                                   select(COIRF_JPY_IMP_IRDJPYSPOT, Upper_3_JPY, LCTR_JPY, Lower_3_JPY),
                                   select(COIRF_GBP_IMP_IRDGBPSPOT, Upper_3_GBP, LCTR_GBP, Lower_3_GBP))

g1_COIRF_RESP_LCTR_IMP_IRD <-
  ggplot(g_COIRF_RESP_LCTR_IMP_IRD, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LCTR_USD, color = "red"), size = 1) +
  geom_line(aes(y = Lower_3_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = LCTR_EUR, color = "orange"), size = 1) +
  geom_line(aes(y = Lower_3_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = LCTR_JPY, color = "green3"), size = 1) +
  geom_line(aes(y = Lower_3_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_GBP, color = "blue"), linetype = "dashed") +
  geom_line(aes(y = LCTR_GBP, color = "blue"), size = 1) +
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

# IMPULSE LVIX ####

g_COIRF_RESP_LCTR_IMP_LVIX <- cbind(select(COIRF_USD_IMP_LVIX, Steps, Upper_3_USD, LCTR_USD, Lower_3_USD), 
                                    select(COIRF_EUR_IMP_LVIX, Upper_3_EUR, LCTR_EUR, Lower_3_EUR),
                                    select(COIRF_JPY_IMP_LVIX, Upper_3_JPY, LCTR_JPY, Lower_3_JPY),
                                    select(COIRF_GBP_IMP_LVIX, Upper_3_GBP, LCTR_GBP, Lower_3_GBP))

g1_COIRF_RESP_LCTR_IMP_LVIX <-
  ggplot(g_COIRF_RESP_LCTR_IMP_LVIX, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LCTR_USD, color = "red"), size = 1) +
  geom_line(aes(y = Lower_3_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = LCTR_EUR, color = "orange"), size = 1) +
  geom_line(aes(y = Lower_3_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = LCTR_JPY, color = "green3"), size = 1) +
  geom_line(aes(y = Lower_3_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_GBP, color = "blue"), linetype = "dashed") +
  geom_line(aes(y = LCTR_GBP, color = "blue"), size = 1) +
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

g_COIRF_RESP_LCTR_IMP_LER <- cbind(select(COIRF_USD_IMP_LUSDCHF, Steps, Upper_3_USD, LCTR_USD, Lower_3_USD),
                                   select(COIRF_EUR_IMP_LEURCHF, Upper_3_EUR, LCTR_EUR, Lower_3_EUR),
                                   select(COIRF_JPY_IMP_LJPYCHF, Upper_3_JPY, LCTR_JPY, Lower_3_JPY),
                                   select(COIRF_GBP_IMP_LGBPCHF, Upper_3_GBP, LCTR_GBP, Lower_3_GBP))

g1_COIRF_RESP_LCTR_IMP_LER <-
  ggplot(g_COIRF_RESP_LCTR_IMP_LER, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LCTR_USD, color = "red"), size = 1) +
  geom_line(aes(y = Lower_3_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = LCTR_EUR, color = "orange"), size = 1) +
  geom_line(aes(y = Lower_3_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = LCTR_JPY, color = "green3"), size = 1) +
  geom_line(aes(y = Lower_3_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_GBP, color = "blue"), linetype = "dashed") +
  geom_line(aes(y = LCTR_GBP, color = "blue"), size = 1) +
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

g_COIRF_RESP_LCTR_IMP_LFSM <- cbind(select(COIRF_USD_IMP_LSMUSD, Steps, Upper_3_USD, LCTR_USD, Lower_3_USD),
                                    select(COIRF_EUR_IMP_LSMEUR, Upper_3_EUR, LCTR_EUR, Lower_3_EUR),
                                    select(COIRF_JPY_IMP_LSMJPY, Upper_3_JPY, LCTR_JPY, Lower_3_JPY),
                                    select(COIRF_GBP_IMP_LSMGBP, Upper_3_GBP, LCTR_GBP, Lower_3_GBP))

g1_COIRF_RESP_LCTR_IMP_LFSM <-
  ggplot(g_COIRF_RESP_LCTR_IMP_LFSM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LCTR_USD, color = "red"), size = 1) +
  geom_line(aes(y = Lower_3_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = LCTR_EUR, color = "orange"), size = 1) +
  geom_line(aes(y = Lower_3_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = LCTR_JPY, color = "green3"), size = 1) +
  geom_line(aes(y = Lower_3_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_GBP, color = "blue"), linetype = "dashed") +
  geom_line(aes(y = LCTR_GBP, color = "blue"), size = 1) +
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

# IMPULSE LSM ####

g_COIRF_RESP_LCTR_IMP_LSM <- cbind(select(COIRF_USD_IMP_LSM, Steps, Upper_3_USD, LCTR_USD, Lower_3_USD), 
                                   select(COIRF_EUR_IMP_LSM, Upper_3_EUR, LCTR_EUR, Lower_3_EUR),
                                   select(COIRF_JPY_IMP_LSM, Upper_3_JPY, LCTR_JPY, Lower_3_JPY),
                                   select(COIRF_GBP_IMP_LSM, Upper_3_GBP, LCTR_GBP, Lower_3_GBP))

g1_COIRF_RESP_LCTR_IMP_LSM <-
  ggplot(g_COIRF_RESP_LCTR_IMP_LSM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LCTR_USD, color = "red"), size = 1) +
  geom_line(aes(y = Lower_3_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = LCTR_EUR, color = "orange"), size = 1) +
  geom_line(aes(y = Lower_3_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = LCTR_JPY, color = "green3"), size = 1) +
  geom_line(aes(y = Lower_3_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_GBP, color = "blue"), linetype = "dashed") +
  geom_line(aes(y = LCTR_GBP, color = "blue"), size = 1) +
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
  ggplot(g_COIRF_IMP_LCTR_RESP_LSM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_6_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LSM_USD, color = "red"), size = 1) +
  geom_line(aes(y = Lower_6_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_6_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = LSM_EUR, color = "orange"), size = 1) +
  geom_line(aes(y = Lower_6_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = Upper_6_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = LSM_JPY, color = "green3"), size = 1) +
  geom_line(aes(y = Lower_6_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = Upper_6_GBP, color = "blue"), linetype = "dashed") +
  geom_line(aes(y = LSM_GBP, color = "blue"), size = 1) +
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

gCOIRF40_RESP40_temp1 <- plot_grid(g1_COIRF_RESP_LCTR_IMP_IRD, g1_COIRF_RESP_LCTR_IMP_LVIX, g1_COIRF_RESP_LCTR_IMP_LER, ncol = 3, align = "hv")
gCOIRF40_RESP40_temp2 <- plot_grid(NULL, g1_COIRF_RESP_LCTR_IMP_LFSM, g1_COIRF_RESP_LCTR_IMP_LSM, NULL, ncol = 4, rel_widths = c(0.17,0.33,0.33,0.17))
gCOIRF40_RESP40 <- plot_grid(gCOIRF40_RESP40_temp1, gCOIRF40_RESP40_temp2, ncol = 1)

gCOIRF40_RESP40 <- plot_grid(gCOIRF40_RESP40, gCOIRF40_RESP40_legend, ncol = 1, rel_heights = c(1, 0.05))
print(gCOIRF40_RESP40)
ggsave(filename = "gCOIRF40_RESP40.png", gCOIRF40_RESP40,
       width = 10, height = 5, dpi = 600, units = "in", device='png')

### SIRF ####
## IMPULSE LCTR ####
# RESPONSE INTEREST RATE DIFFERENTIAL ####

g_SIRF_IMP_LCTR_RESP_IRD <- cbind(select(SIRF_USD_IMP_LCTR, Steps, Upper_1_USD, IRDUSDSPOT, Lower_1_USD),
                                  select(SIRF_EUR_IMP_LCTR, Upper_1_EUR, IRDEURSPOT, Lower_1_EUR),
                                  select(SIRF_JPY_IMP_LCTR, Upper_1_JPY, IRDJPYSPOT, Lower_1_JPY),
                                  select(SIRF_GBP_IMP_LCTR, Upper_1_GBP, IRDGBPSPOT, Lower_1_GBP))

g1_SIRF_IMP_LCTR_RESP_IRD <-
  ggplot(g_SIRF_IMP_LCTR_RESP_IRD, aes(x = Steps)) + 
  geom_line(aes(y = Upper_1_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = IRDUSDSPOT, color = "red"), size = 1) +
  geom_line(aes(y = Lower_1_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_1_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = IRDEURSPOT, color = "orange"), size = 1) +
  geom_line(aes(y = Lower_1_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = Upper_1_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = IRDJPYSPOT, color = "green3"), size = 1) +
  geom_line(aes(y = Lower_1_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = Upper_1_GBP, color = "blue"), linetype = "dashed") +
  geom_line(aes(y = IRDGBPSPOT, color = "blue"), size = 1) +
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

# RESPONSE LVIX ####

g_SIRF_IMP_LCTR_RESP_LVIX <- cbind(select(SIRF_USD_IMP_LCTR, Steps, Upper_2_USD, LVIX_USD, Lower_2_USD), 
                                   select(SIRF_EUR_IMP_LCTR, Upper_2_EUR, LVIX_EUR, Lower_2_EUR),
                                   select(SIRF_JPY_IMP_LCTR, Upper_2_JPY, LVIX_JPY, Lower_2_JPY),
                                   select(SIRF_GBP_IMP_LCTR, Upper_2_GBP, LVIX_GBP, Lower_2_GBP))

g1_SIRF_IMP_LCTR_RESP_LVIX <-
  ggplot(g_SIRF_IMP_LCTR_RESP_LVIX, aes(x = Steps)) + 
  geom_line(aes(y = Upper_2_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LVIX_USD, color = "red"), size = 1) +
  geom_line(aes(y = Lower_2_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_2_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = LVIX_EUR, color = "orange"), size = 1) +
  geom_line(aes(y = Lower_2_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = Upper_2_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = LVIX_JPY, color = "green3"), size = 1) +
  geom_line(aes(y = Lower_2_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = Upper_2_GBP, color = "blue"), linetype = "dashed") +
  geom_line(aes(y = LVIX_GBP, color = "blue"), size = 1) +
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

g_SIRF_IMP_LCTR_RESP_LER <- cbind(select(SIRF_USD_IMP_LCTR, Steps, Upper_4_USD, LUSDCHF, Lower_4_USD),
                                  select(SIRF_EUR_IMP_LCTR, Upper_4_EUR, LEURCHF, Lower_4_EUR),
                                  select(SIRF_JPY_IMP_LCTR, Upper_4_JPY, LJPYCHF, Lower_4_JPY),
                                  select(SIRF_GBP_IMP_LCTR, Upper_4_GBP, LGBPCHF, Lower_4_GBP))

g1_SIRF_IMP_LCTR_RESP_LER <-
  ggplot(g_SIRF_IMP_LCTR_RESP_LER, aes(x = Steps)) + 
  geom_line(aes(y = Upper_4_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LUSDCHF, color = "red"), size = 1) +
  geom_line(aes(y = Lower_4_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_4_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = LEURCHF, color = "orange"), size = 1) +
  geom_line(aes(y = Lower_4_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = Upper_4_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = LJPYCHF, color = "green3"), size = 1) +
  geom_line(aes(y = Lower_4_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = Upper_4_GBP, color = "blue"), linetype = "dashed") +
  geom_line(aes(y = LGBPCHF, color = "blue"), size = 1) +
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

g_SIRF_IMP_LCTR_RESP_LFSM <- cbind(select(SIRF_USD_IMP_LCTR, Steps, Upper_5_USD, LSMUSD_USD, Lower_5_USD),
                                   select(SIRF_EUR_IMP_LCTR, Upper_5_EUR, LSMEUR_EUR, Lower_5_EUR),
                                   select(SIRF_JPY_IMP_LCTR, Upper_5_JPY, LSMJPY_JPY, Lower_5_JPY),
                                   select(SIRF_GBP_IMP_LCTR, Upper_5_GBP, LSMGBP_GBP, Lower_5_GBP))

g1_SIRF_IMP_LCTR_RESP_LFSM <-
  ggplot(g_SIRF_IMP_LCTR_RESP_LFSM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_5_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LSMUSD_USD, color = "red"), size = 1) +
  geom_line(aes(y = Lower_5_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_5_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = LSMEUR_EUR, color = "orange"), size = 1) +
  geom_line(aes(y = Lower_5_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = Upper_5_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = LSMJPY_JPY, color = "green3"), size = 1) +
  geom_line(aes(y = Lower_5_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = Upper_5_GBP, color = "blue"), linetype = "dashed") +
  geom_line(aes(y = LSMGBP_GBP, color = "blue"), size = 1) +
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

# RESPONSE LSM ####

g_SIRF_IMP_LCTR_RESP_LSM <- cbind(select(SIRF_USD_IMP_LCTR, Steps, Upper_6_USD, LSM_USD, Lower_6_USD), 
                                  select(SIRF_EUR_IMP_LCTR, Upper_6_EUR, LSM_EUR, Lower_6_EUR),
                                  select(SIRF_JPY_IMP_LCTR, Upper_6_JPY, LSM_JPY, Lower_6_JPY),
                                  select(SIRF_GBP_IMP_LCTR, Upper_6_GBP, LSM_GBP, Lower_6_GBP))

g1_SIRF_IMP_LCTR_RESP_LSM <-
  ggplot(g_SIRF_IMP_LCTR_RESP_LSM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_6_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LSM_USD, color = "red"), size = 1) +
  geom_line(aes(y = Lower_6_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_6_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = LSM_EUR, color = "orange"), size = 1) +
  geom_line(aes(y = Lower_6_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = Upper_6_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = LSM_JPY, color = "green3"), size = 1) +
  geom_line(aes(y = Lower_6_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = Upper_6_GBP, color = "blue"), linetype = "dashed") +
  geom_line(aes(y = LSM_GBP, color = "blue"), size = 1) +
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
  ggplot(g_SIRF_IMP_LCTR_RESP_LSM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_6_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LSM_USD, color = "red"), size = 1) +
  geom_line(aes(y = Lower_6_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_6_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = LSM_EUR, color = "orange"), size = 1) +
  geom_line(aes(y = Lower_6_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = Upper_6_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = LSM_JPY, color = "green3"), size = 1) +
  geom_line(aes(y = Lower_6_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = Upper_6_GBP, color = "blue"), linetype = "dashed") +
  geom_line(aes(y = LSM_GBP, color = "blue"), size = 1) +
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

gSIRF40_temp1 <- plot_grid(g1_SIRF_IMP_LCTR_RESP_IRD, g1_SIRF_IMP_LCTR_RESP_LVIX, g1_SIRF_IMP_LCTR_RESP_LER, ncol = 3, align = "hv")
gSIRF40_temp2 <- plot_grid(NULL, g1_SIRF_IMP_LCTR_RESP_LFSM, g1_SIRF_IMP_LCTR_RESP_LSM, NULL, ncol = 4, rel_widths = c(0.17,0.33,0.33,0.17))
gSIRF40 <- plot_grid(gSIRF40_temp1, gSIRF40_temp2, ncol = 1)

gSIRF40 <- plot_grid(gSIRF40, gSIRF40_legend, ncol = 1, rel_heights = c(1, 0.05))
print(gSIRF40)
ggsave(filename = "gSIRF40.png", gSIRF40,
       width = 10, height = 5, dpi = 600, units = "in", device='png')

## RESPONSE LCTR ####
# IMPULSE INTEREST RATE DIFFERENTIAL ####

g_SIRF_RESP_LCTR_IMP_IRD <- cbind(select(SIRF_USD_IMP_IRDUSDSPOT, Steps, Upper_3_USD, LCTR_USD, Lower_3_USD),
                                  select(SIRF_EUR_IMP_IRDEURSPOT, Upper_3_EUR, LCTR_EUR, Lower_3_EUR),
                                  select(SIRF_JPY_IMP_IRDJPYSPOT, Upper_3_JPY, LCTR_JPY, Lower_3_JPY),
                                  select(SIRF_GBP_IMP_IRDGBPSPOT, Upper_3_GBP, LCTR_GBP, Lower_3_GBP))

g1_SIRF_RESP_LCTR_IMP_IRD <-
  ggplot(g_SIRF_RESP_LCTR_IMP_IRD, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LCTR_USD, color = "red"), size = 1) +
  geom_line(aes(y = Lower_3_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = LCTR_EUR, color = "orange"), size = 1) +
  geom_line(aes(y = Lower_3_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = LCTR_JPY, color = "green3"), size = 1) +
  geom_line(aes(y = Lower_3_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_GBP, color = "blue"), linetype = "dashed") +
  geom_line(aes(y = LCTR_GBP, color = "blue"), size = 1) +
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

# IMPULSE LVIX ####

g_SIRF_RESP_LCTR_IMP_LVIX <- cbind(select(SIRF_USD_IMP_LVIX, Steps, Upper_3_USD, LCTR_USD, Lower_3_USD), 
                                   select(SIRF_EUR_IMP_LVIX, Upper_3_EUR, LCTR_EUR, Lower_3_EUR),
                                   select(SIRF_JPY_IMP_LVIX, Upper_3_JPY, LCTR_JPY, Lower_3_JPY),
                                   select(SIRF_GBP_IMP_LVIX, Upper_3_GBP, LCTR_GBP, Lower_3_GBP))

g1_SIRF_RESP_LCTR_IMP_LVIX <-
  ggplot(g_SIRF_RESP_LCTR_IMP_LVIX, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LCTR_USD, color = "red"), size = 1) +
  geom_line(aes(y = Lower_3_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = LCTR_EUR, color = "orange"), size = 1) +
  geom_line(aes(y = Lower_3_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = LCTR_JPY, color = "green3"), size = 1) +
  geom_line(aes(y = Lower_3_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_GBP, color = "blue"), linetype = "dashed") +
  geom_line(aes(y = LCTR_GBP, color = "blue"), size = 1) +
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

g_SIRF_RESP_LCTR_IMP_LER <- cbind(select(SIRF_USD_IMP_LUSDCHF, Steps, Upper_3_USD, LCTR_USD, Lower_3_USD),
                                  select(SIRF_EUR_IMP_LEURCHF, Upper_3_EUR, LCTR_EUR, Lower_3_EUR),
                                  select(SIRF_JPY_IMP_LJPYCHF, Upper_3_JPY, LCTR_JPY, Lower_3_JPY),
                                  select(SIRF_GBP_IMP_LGBPCHF, Upper_3_GBP, LCTR_GBP, Lower_3_GBP))

g1_SIRF_RESP_LCTR_IMP_LER <-
  ggplot(g_SIRF_RESP_LCTR_IMP_LER, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LCTR_USD, color = "red"), size = 1) +
  geom_line(aes(y = Lower_3_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = LCTR_EUR, color = "orange"), size = 1) +
  geom_line(aes(y = Lower_3_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = LCTR_JPY, color = "green3"), size = 1) +
  geom_line(aes(y = Lower_3_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_GBP, color = "blue"), linetype = "dashed") +
  geom_line(aes(y = LCTR_GBP, color = "blue"), size = 1) +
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

g_SIRF_RESP_LCTR_IMP_LFSM <- cbind(select(SIRF_USD_IMP_LSMUSD, Steps, Upper_3_USD, LCTR_USD, Lower_3_USD),
                                   select(SIRF_EUR_IMP_LSMEUR, Upper_3_EUR, LCTR_EUR, Lower_3_EUR),
                                   select(SIRF_JPY_IMP_LSMJPY, Upper_3_JPY, LCTR_JPY, Lower_3_JPY),
                                   select(SIRF_GBP_IMP_LSMGBP, Upper_3_GBP, LCTR_GBP, Lower_3_GBP))

g1_SIRF_RESP_LCTR_IMP_LFSM <-
  ggplot(g_SIRF_RESP_LCTR_IMP_LFSM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LCTR_USD, color = "red"), size = 1) +
  geom_line(aes(y = Lower_3_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = LCTR_EUR, color = "orange"), size = 1) +
  geom_line(aes(y = Lower_3_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = LCTR_JPY, color = "green3"), size = 1) +
  geom_line(aes(y = Lower_3_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_GBP, color = "blue"), linetype = "dashed") +
  geom_line(aes(y = LCTR_GBP, color = "blue"), size = 1) +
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

# IMPULSE LSM ####

g_SIRF_RESP_LCTR_IMP_LSM <- cbind(select(SIRF_USD_IMP_LSM, Steps, Upper_3_USD, LCTR_USD, Lower_3_USD), 
                                  select(SIRF_EUR_IMP_LSM, Upper_3_EUR, LCTR_EUR, Lower_3_EUR),
                                  select(SIRF_JPY_IMP_LSM, Upper_3_JPY, LCTR_JPY, Lower_3_JPY),
                                  select(SIRF_GBP_IMP_LSM, Upper_3_GBP, LCTR_GBP, Lower_3_GBP))

g1_SIRF_RESP_LCTR_IMP_LSM <-
  ggplot(g_SIRF_RESP_LCTR_IMP_LSM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_3_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LCTR_USD, color = "red"), size = 1) +
  geom_line(aes(y = Lower_3_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = LCTR_EUR, color = "orange"), size = 1) +
  geom_line(aes(y = Lower_3_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = LCTR_JPY, color = "green3"), size = 1) +
  geom_line(aes(y = Lower_3_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_GBP, color = "blue"), linetype = "dashed") +
  geom_line(aes(y = LCTR_GBP, color = "blue"), size = 1) +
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
  ggplot(g_SIRF_IMP_LCTR_RESP_LSM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_6_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LSM_USD, color = "red"), size = 1) +
  geom_line(aes(y = Lower_6_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = Upper_6_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = LSM_EUR, color = "orange"), size = 1) +
  geom_line(aes(y = Lower_6_EUR, color = "orange"), linetype = "dashed") +
  geom_line(aes(y = Upper_6_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = LSM_JPY, color = "green3"), size = 1) +
  geom_line(aes(y = Lower_6_JPY, color = "green3"), linetype = "dashed") +
  geom_line(aes(y = Upper_6_GBP, color = "blue"), linetype = "dashed") +
  geom_line(aes(y = LSM_GBP, color = "blue"), size = 1) +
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

gSIRF40_RESP40_temp1 <- plot_grid(g1_SIRF_RESP_LCTR_IMP_IRD, g1_SIRF_RESP_LCTR_IMP_LVIX, g1_SIRF_RESP_LCTR_IMP_LER, ncol = 3, align = "hv")
gSIRF40_RESP40_temp2 <- plot_grid(NULL, g1_SIRF_RESP_LCTR_IMP_LFSM, g1_SIRF_RESP_LCTR_IMP_LSM, NULL, ncol = 4, rel_widths = c(0.17,0.33,0.33,0.17))
gSIRF40_RESP40 <- plot_grid(gSIRF40_RESP40_temp1, gSIRF40_RESP40_temp2, ncol = 1)

gSIRF40_RESP40 <- plot_grid(gSIRF40_RESP40, gSIRF40_RESP40_legend, ncol = 1, rel_heights = c(1, 0.05))
print(gSIRF40_RESP40)
ggsave(filename = "gSIRF40_RESP40.png", gSIRF40_RESP40,
       width = 10, height = 5, dpi = 600, units = "in", device='png')
