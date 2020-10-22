library(dplyr)
library(readxl)
library(ggplot2)
library(cowplot)
library(extrafont)
loadfonts(device = "win")

#### COIRF_ROB1 - USD ####

COIRF_ROB1_USD <- read_excel("STATA/NEW ER (LOG)/ROBUSTNESS CHECK/IRFS-ROB1.xlsx", sheet = "COIRF - USD - ROB1")

COIRF_ROB1_USD_IMP_IRDUSDSPOT <- COIRF_ROB1_USD[3:44,1:21]
COIRF_ROB1_USD_IMP_IRDUSDSPOT <- COIRF_ROB1_USD_IMP_IRDUSDSPOT[-1,-c(1,2,6,10,14,18)]
Steps <- seq(from = 0, to = 40)
colnames(COIRF_ROB1_USD_IMP_IRDUSDSPOT) <- c("IRDUSDSPOT", "Lower_1_USD", "Upper_1_USD", "LVIX_USD", "Lower_2_USD", "Upper_2_USD", "LUSDCHF", "Lower_3_USD", "Upper_3_USD",
                                        "LSMUSD_USD", "Lower_4_USD", "Upper_4_USD", "LSM_USD", "Lower_5_USD", "Upper_5_USD")
COIRF_ROB1_USD_IMP_IRDUSDSPOT <- cbind(Steps, COIRF_ROB1_USD_IMP_IRDUSDSPOT)
COIRF_ROB1_USD_IMP_IRDUSDSPOT <- sapply(COIRF_ROB1_USD_IMP_IRDUSDSPOT,as.numeric) %>%
  as.data.frame()

COIRF_ROB1_USD_IMP_LVIX <- COIRF_ROB1_USD[50:91,1:21]
COIRF_ROB1_USD_IMP_LVIX <- COIRF_ROB1_USD_IMP_LVIX[-1,-c(1,2,6,10,14,18)]
colnames(COIRF_ROB1_USD_IMP_LVIX) <- c("IRDUSDSPOT", "Lower_1_USD", "Upper_1_USD", "LVIX_USD", "Lower_2_USD", "Upper_2_USD", "LUSDCHF", "Lower_3_USD", "Upper_3_USD",
                                       "LSMUSD_USD", "Lower_4_USD", "Upper_4_USD", "LSM_USD", "Lower_5_USD", "Upper_5_USD")
COIRF_ROB1_USD_IMP_LVIX <- cbind(Steps, COIRF_ROB1_USD_IMP_LVIX)
COIRF_ROB1_USD_IMP_LVIX <- sapply(COIRF_ROB1_USD_IMP_LVIX,as.numeric) %>%
  as.data.frame()

COIRF_ROB1_USD_IMP_LUSDCHF <- COIRF_ROB1_USD[97:138,1:21]
COIRF_ROB1_USD_IMP_LUSDCHF <- COIRF_ROB1_USD_IMP_LUSDCHF[-1,-c(1,2,6,10,14,18)]
colnames(COIRF_ROB1_USD_IMP_LUSDCHF) <- c("IRDUSDSPOT", "Lower_1_USD", "Upper_1_USD", "LVIX_USD", "Lower_2_USD", "Upper_2_USD", "LUSDCHF", "Lower_3_USD", "Upper_3_USD",
                                          "LSMUSD_USD", "Lower_4_USD", "Upper_4_USD", "LSM_USD", "Lower_5_USD", "Upper_5_USD")
COIRF_ROB1_USD_IMP_LUSDCHF <- cbind(Steps, COIRF_ROB1_USD_IMP_LUSDCHF)
COIRF_ROB1_USD_IMP_LUSDCHF <- sapply(COIRF_ROB1_USD_IMP_LUSDCHF,as.numeric) %>%
  as.data.frame()

COIRF_ROB1_USD_IMP_LSMUSD <- COIRF_ROB1_USD[144:185,1:21]
COIRF_ROB1_USD_IMP_LSMUSD <- COIRF_ROB1_USD_IMP_LSMUSD[-1,-c(1,2,6,10,14,18)]
colnames(COIRF_ROB1_USD_IMP_LSMUSD) <- c("IRDUSDSPOT", "Lower_1_USD", "Upper_1_USD", "LVIX_USD", "Lower_2_USD", "Upper_2_USD", "LUSDCHF", "Lower_3_USD", "Upper_3_USD",
                                         "LSMUSD_USD", "Lower_4_USD", "Upper_4_USD", "LSM_USD", "Lower_5_USD", "Upper_5_USD")
COIRF_ROB1_USD_IMP_LSMUSD <- cbind(Steps, COIRF_ROB1_USD_IMP_LSMUSD)
COIRF_ROB1_USD_IMP_LSMUSD <- sapply(COIRF_ROB1_USD_IMP_LSMUSD,as.numeric) %>%
  as.data.frame()

COIRF_ROB1_USD_IMP_LSM <- COIRF_ROB1_USD[191:232,1:21]
COIRF_ROB1_USD_IMP_LSM <- COIRF_ROB1_USD_IMP_LSM[-1,-c(1,2,6,10,14,18)]
colnames(COIRF_ROB1_USD_IMP_LSM) <- c("IRDUSDSPOT", "Lower_1_USD", "Upper_1_USD", "LVIX_USD", "Lower_2_USD", "Upper_2_USD", "LUSDCHF", "Lower_3_USD", "Upper_3_USD",
                                      "LSMUSD_USD", "Lower_4_USD", "Upper_4_USD", "LSM_USD", "Lower_5_USD", "Upper_5_USD")
COIRF_ROB1_USD_IMP_LSM <- cbind(Steps, COIRF_ROB1_USD_IMP_LSM)
COIRF_ROB1_USD_IMP_LSM <- sapply(COIRF_ROB1_USD_IMP_LSM,as.numeric) %>%
  as.data.frame()

#### COIRF_ROB1 - EUR ####

COIRF_ROB1_EUR <- read_excel("STATA/NEW ER (LOG)/ROBUSTNESS CHECK/IRFS-ROB1.xlsx", sheet = "COIRF - EUR - ROB1")

COIRF_ROB1_EUR_IMP_IRDEURSPOT <- COIRF_ROB1_EUR[3:44,1:21]
COIRF_ROB1_EUR_IMP_IRDEURSPOT <- COIRF_ROB1_EUR_IMP_IRDEURSPOT[-1,-c(1,2,6,10,14,18)]
Steps <- seq(from = 0, to = 40)
colnames(COIRF_ROB1_EUR_IMP_IRDEURSPOT) <- c("IRDEURSPOT", "Lower_1_EUR", "Upper_1_EUR", "LVIX_EUR", "Lower_2_EUR", "Upper_2_EUR", "LEURCHF", "Lower_3_EUR", "Upper_3_EUR",
                                             "LSMEUR_EUR", "Lower_4_EUR", "Upper_4_EUR", "LSM_EUR", "Lower_5_EUR", "Upper_5_EUR")
COIRF_ROB1_EUR_IMP_IRDEURSPOT <- cbind(Steps, COIRF_ROB1_EUR_IMP_IRDEURSPOT)
COIRF_ROB1_EUR_IMP_IRDEURSPOT <- sapply(COIRF_ROB1_EUR_IMP_IRDEURSPOT,as.numeric) %>%
  as.data.frame()

COIRF_ROB1_EUR_IMP_LVIX <- COIRF_ROB1_EUR[50:91,1:21]
COIRF_ROB1_EUR_IMP_LVIX <- COIRF_ROB1_EUR_IMP_LVIX[-1,-c(1,2,6,10,14,18)]
colnames(COIRF_ROB1_EUR_IMP_LVIX) <- c("IRDEURSPOT", "Lower_1_EUR", "Upper_1_EUR", "LVIX_EUR", "Lower_2_EUR", "Upper_2_EUR", "LEURCHF", "Lower_3_EUR", "Upper_3_EUR",
                                       "LSMEUR_EUR", "Lower_4_EUR", "Upper_4_EUR", "LSM_EUR", "Lower_5_EUR", "Upper_5_EUR")
COIRF_ROB1_EUR_IMP_LVIX <- cbind(Steps, COIRF_ROB1_EUR_IMP_LVIX)
COIRF_ROB1_EUR_IMP_LVIX <- sapply(COIRF_ROB1_EUR_IMP_LVIX,as.numeric) %>%
  as.data.frame()

COIRF_ROB1_EUR_IMP_LEURCHF <- COIRF_ROB1_EUR[97:138,1:21]
COIRF_ROB1_EUR_IMP_LEURCHF <- COIRF_ROB1_EUR_IMP_LEURCHF[-1,-c(1,2,6,10,14,18)]
colnames(COIRF_ROB1_EUR_IMP_LEURCHF) <- c("IRDEURSPOT", "Lower_1_EUR", "Upper_1_EUR", "LVIX_EUR", "Lower_2_EUR", "Upper_2_EUR", "LEURCHF", "Lower_3_EUR", "Upper_3_EUR",
                                          "LSMEUR_EUR", "Lower_4_EUR", "Upper_4_EUR", "LSM_EUR", "Lower_5_EUR", "Upper_5_EUR")
COIRF_ROB1_EUR_IMP_LEURCHF <- cbind(Steps, COIRF_ROB1_EUR_IMP_LEURCHF)
COIRF_ROB1_EUR_IMP_LEURCHF <- sapply(COIRF_ROB1_EUR_IMP_LEURCHF,as.numeric) %>%
  as.data.frame()

COIRF_ROB1_EUR_IMP_LSMEUR <- COIRF_ROB1_EUR[144:185,1:21]
COIRF_ROB1_EUR_IMP_LSMEUR <- COIRF_ROB1_EUR_IMP_LSMEUR[-1,-c(1,2,6,10,14,18)]
colnames(COIRF_ROB1_EUR_IMP_LSMEUR) <- c("IRDEURSPOT", "Lower_1_EUR", "Upper_1_EUR", "LVIX_EUR", "Lower_2_EUR", "Upper_2_EUR", "LEURCHF", "Lower_3_EUR", "Upper_3_EUR",
                                         "LSMEUR_EUR", "Lower_4_EUR", "Upper_4_EUR", "LSM_EUR", "Lower_5_EUR", "Upper_5_EUR")
COIRF_ROB1_EUR_IMP_LSMEUR <- cbind(Steps, COIRF_ROB1_EUR_IMP_LSMEUR)
COIRF_ROB1_EUR_IMP_LSMEUR <- sapply(COIRF_ROB1_EUR_IMP_LSMEUR,as.numeric) %>%
  as.data.frame()

COIRF_ROB1_EUR_IMP_LSM <- COIRF_ROB1_EUR[191:232,1:21]
COIRF_ROB1_EUR_IMP_LSM <- COIRF_ROB1_EUR_IMP_LSM[-1,-c(1,2,6,10,14,18)]
colnames(COIRF_ROB1_EUR_IMP_LSM) <- c("IRDEURSPOT", "Lower_1_EUR", "Upper_1_EUR", "LVIX_EUR", "Lower_2_EUR", "Upper_2_EUR", "LEURCHF", "Lower_3_EUR", "Upper_3_EUR",
                                      "LSMEUR_EUR", "Lower_4_EUR", "Upper_4_EUR", "LSM_EUR", "Lower_5_EUR", "Upper_5_EUR")
COIRF_ROB1_EUR_IMP_LSM <- cbind(Steps, COIRF_ROB1_EUR_IMP_LSM)
COIRF_ROB1_EUR_IMP_LSM <- sapply(COIRF_ROB1_EUR_IMP_LSM,as.numeric) %>%
  as.data.frame()

#### COIRF_ROB1 - JPY ####

COIRF_ROB1_JPY <- read_excel("STATA/NEW ER (LOG)/ROBUSTNESS CHECK/IRFS-ROB1.xlsx", sheet = "COIRF - JPY - ROB1")

COIRF_ROB1_JPY_IMP_IRDJPYSPOT <- COIRF_ROB1_JPY[3:44,1:21]
COIRF_ROB1_JPY_IMP_IRDJPYSPOT <- COIRF_ROB1_JPY_IMP_IRDJPYSPOT[-1,-c(1,2,6,10,14,18)]
Steps <- seq(from = 0, to = 40)
colnames(COIRF_ROB1_JPY_IMP_IRDJPYSPOT) <- c("IRDJPYSPOT", "Lower_1_JPY", "Upper_1_JPY", "LVIX_JPY", "Lower_2_JPY", "Upper_2_JPY", "LJPYCHF", "Lower_3_JPY", "Upper_3_JPY",
                                             "LSMJPY_JPY", "Lower_4_JPY", "Upper_4_JPY", "LSM_JPY", "Lower_5_JPY", "Upper_5_JPY")
COIRF_ROB1_JPY_IMP_IRDJPYSPOT <- cbind(Steps, COIRF_ROB1_JPY_IMP_IRDJPYSPOT)
COIRF_ROB1_JPY_IMP_IRDJPYSPOT <- sapply(COIRF_ROB1_JPY_IMP_IRDJPYSPOT,as.numeric) %>%
  as.data.frame()

COIRF_ROB1_JPY_IMP_LVIX <- COIRF_ROB1_JPY[50:91,1:21]
COIRF_ROB1_JPY_IMP_LVIX <- COIRF_ROB1_JPY_IMP_LVIX[-1,-c(1,2,6,10,14,18)]
colnames(COIRF_ROB1_JPY_IMP_LVIX) <- c("IRDJPYSPOT", "Lower_1_JPY", "Upper_1_JPY", "LVIX_JPY", "Lower_2_JPY", "Upper_2_JPY", "LJPYCHF", "Lower_3_JPY", "Upper_3_JPY",
                                       "LSMJPY_JPY", "Lower_4_JPY", "Upper_4_JPY", "LSM_JPY", "Lower_5_JPY", "Upper_5_JPY")
COIRF_ROB1_JPY_IMP_LVIX <- cbind(Steps, COIRF_ROB1_JPY_IMP_LVIX)
COIRF_ROB1_JPY_IMP_LVIX <- sapply(COIRF_ROB1_JPY_IMP_LVIX,as.numeric) %>%
  as.data.frame()

COIRF_ROB1_JPY_IMP_LJPYCHF <- COIRF_ROB1_JPY[97:138,1:21]
COIRF_ROB1_JPY_IMP_LJPYCHF <- COIRF_ROB1_JPY_IMP_LJPYCHF[-1,-c(1,2,6,10,14,18)]
colnames(COIRF_ROB1_JPY_IMP_LJPYCHF) <- c("IRDJPYSPOT", "Lower_1_JPY", "Upper_1_JPY", "LVIX_JPY", "Lower_2_JPY", "Upper_2_JPY", "LJPYCHF", "Lower_3_JPY", "Upper_3_JPY",
                                          "LSMJPY_JPY", "Lower_4_JPY", "Upper_4_JPY", "LSM_JPY", "Lower_5_JPY", "Upper_5_JPY")
COIRF_ROB1_JPY_IMP_LJPYCHF <- cbind(Steps, COIRF_ROB1_JPY_IMP_LJPYCHF)
COIRF_ROB1_JPY_IMP_LJPYCHF <- sapply(COIRF_ROB1_JPY_IMP_LJPYCHF,as.numeric) %>%
  as.data.frame()

COIRF_ROB1_JPY_IMP_LSMJPY <- COIRF_ROB1_JPY[144:185,1:21]
COIRF_ROB1_JPY_IMP_LSMJPY <- COIRF_ROB1_JPY_IMP_LSMJPY[-1,-c(1,2,6,10,14,18)]
colnames(COIRF_ROB1_JPY_IMP_LSMJPY) <- c("IRDJPYSPOT", "Lower_1_JPY", "Upper_1_JPY", "LVIX_JPY", "Lower_2_JPY", "Upper_2_JPY", "LJPYCHF", "Lower_3_JPY", "Upper_3_JPY",
                                         "LSMJPY_JPY", "Lower_4_JPY", "Upper_4_JPY", "LSM_JPY", "Lower_5_JPY", "Upper_5_JPY")
COIRF_ROB1_JPY_IMP_LSMJPY <- cbind(Steps, COIRF_ROB1_JPY_IMP_LSMJPY)
COIRF_ROB1_JPY_IMP_LSMJPY <- sapply(COIRF_ROB1_JPY_IMP_LSMJPY,as.numeric) %>%
  as.data.frame()

COIRF_ROB1_JPY_IMP_LSM <- COIRF_ROB1_JPY[191:232,1:21]
COIRF_ROB1_JPY_IMP_LSM <- COIRF_ROB1_JPY_IMP_LSM[-1,-c(1,2,6,10,14,18)]
colnames(COIRF_ROB1_JPY_IMP_LSM) <- c("IRDJPYSPOT", "Lower_1_JPY", "Upper_1_JPY", "LVIX_JPY", "Lower_2_JPY", "Upper_2_JPY", "LJPYCHF", "Lower_3_JPY", "Upper_3_JPY",
                                      "LSMJPY_JPY", "Lower_4_JPY", "Upper_4_JPY", "LSM_JPY", "Lower_5_JPY", "Upper_5_JPY")
COIRF_ROB1_JPY_IMP_LSM <- cbind(Steps, COIRF_ROB1_JPY_IMP_LSM)
COIRF_ROB1_JPY_IMP_LSM <- sapply(COIRF_ROB1_JPY_IMP_LSM,as.numeric) %>%
  as.data.frame()

#### COIRF_ROB1 - GBP ####

COIRF_ROB1_GBP <- read_excel("STATA/NEW ER (LOG)/ROBUSTNESS CHECK/IRFS-ROB1.xlsx", sheet = "COIRF - GBP - ROB1")

COIRF_ROB1_GBP_IMP_IRDGBPSPOT <- COIRF_ROB1_GBP[3:44,1:21]
COIRF_ROB1_GBP_IMP_IRDGBPSPOT <- COIRF_ROB1_GBP_IMP_IRDGBPSPOT[-1,-c(1,2,6,10,14,18)]
Steps <- seq(from = 0, to = 40)
colnames(COIRF_ROB1_GBP_IMP_IRDGBPSPOT) <- c("IRDGBPSPOT", "Lower_1_GBP", "Upper_1_GBP", "LVIX_GBP", "Lower_2_GBP", "Upper_2_GBP", "LGBPCHF", "Lower_3_GBP", "Upper_3_GBP",
                                             "LSMGBP_GBP", "Lower_4_GBP", "Upper_4_GBP", "LSM_GBP", "Lower_5_GBP", "Upper_5_GBP")
COIRF_ROB1_GBP_IMP_IRDGBPSPOT <- cbind(Steps, COIRF_ROB1_GBP_IMP_IRDGBPSPOT)
COIRF_ROB1_GBP_IMP_IRDGBPSPOT <- sapply(COIRF_ROB1_GBP_IMP_IRDGBPSPOT,as.numeric) %>%
  as.data.frame()

COIRF_ROB1_GBP_IMP_LVIX <- COIRF_ROB1_GBP[50:91,1:21]
COIRF_ROB1_GBP_IMP_LVIX <- COIRF_ROB1_GBP_IMP_LVIX[-1,-c(1,2,6,10,14,18)]
colnames(COIRF_ROB1_GBP_IMP_LVIX) <- c("IRDGBPSPOT", "Lower_1_GBP", "Upper_1_GBP", "LVIX_GBP", "Lower_2_GBP", "Upper_2_GBP", "LGBPCHF", "Lower_3_GBP", "Upper_3_GBP",
                                       "LSMGBP_GBP", "Lower_4_GBP", "Upper_4_GBP", "LSM_GBP", "Lower_5_GBP", "Upper_5_GBP")
COIRF_ROB1_GBP_IMP_LVIX <- cbind(Steps, COIRF_ROB1_GBP_IMP_LVIX)
COIRF_ROB1_GBP_IMP_LVIX <- sapply(COIRF_ROB1_GBP_IMP_LVIX,as.numeric) %>%
  as.data.frame()

COIRF_ROB1_GBP_IMP_LGBPCHF <- COIRF_ROB1_GBP[97:138,1:21]
COIRF_ROB1_GBP_IMP_LGBPCHF <- COIRF_ROB1_GBP_IMP_LGBPCHF[-1,-c(1,2,6,10,14,18)]
colnames(COIRF_ROB1_GBP_IMP_LGBPCHF) <- c("IRDGBPSPOT", "Lower_1_GBP", "Upper_1_GBP", "LVIX_GBP", "Lower_2_GBP", "Upper_2_GBP", "LGBPCHF", "Lower_3_GBP", "Upper_3_GBP",
                                          "LSMGBP_GBP", "Lower_4_GBP", "Upper_4_GBP", "LSM_GBP", "Lower_5_GBP", "Upper_5_GBP")
COIRF_ROB1_GBP_IMP_LGBPCHF <- cbind(Steps, COIRF_ROB1_GBP_IMP_LGBPCHF)
COIRF_ROB1_GBP_IMP_LGBPCHF <- sapply(COIRF_ROB1_GBP_IMP_LGBPCHF,as.numeric) %>%
  as.data.frame()

COIRF_ROB1_GBP_IMP_LSMGBP <- COIRF_ROB1_GBP[144:185,1:21]
COIRF_ROB1_GBP_IMP_LSMGBP <- COIRF_ROB1_GBP_IMP_LSMGBP[-1,-c(1,2,6,10,14,18)]
colnames(COIRF_ROB1_GBP_IMP_LSMGBP) <- c("IRDGBPSPOT", "Lower_1_GBP", "Upper_1_GBP", "LVIX_GBP", "Lower_2_GBP", "Upper_2_GBP", "LGBPCHF", "Lower_3_GBP", "Upper_3_GBP",
                                         "LSMGBP_GBP", "Lower_4_GBP", "Upper_4_GBP", "LSM_GBP", "Lower_5_GBP", "Upper_5_GBP")
COIRF_ROB1_GBP_IMP_LSMGBP <- cbind(Steps, COIRF_ROB1_GBP_IMP_LSMGBP)
COIRF_ROB1_GBP_IMP_LSMGBP <- sapply(COIRF_ROB1_GBP_IMP_LSMGBP,as.numeric) %>%
  as.data.frame()

COIRF_ROB1_GBP_IMP_LSM <- COIRF_ROB1_GBP[191:232,1:21]
COIRF_ROB1_GBP_IMP_LSM <- COIRF_ROB1_GBP_IMP_LSM[-1,-c(1,2,6,10,14,18)]
colnames(COIRF_ROB1_GBP_IMP_LSM) <- c("IRDGBPSPOT", "Lower_1_GBP", "Upper_1_GBP", "LVIX_GBP", "Lower_2_GBP", "Upper_2_GBP", "LGBPCHF", "Lower_3_GBP", "Upper_3_GBP",
                                      "LSMGBP_GBP", "Lower_4_GBP", "Upper_4_GBP", "LSM_GBP", "Lower_5_GBP", "Upper_5_GBP")
COIRF_ROB1_GBP_IMP_LSM <- cbind(Steps, COIRF_ROB1_GBP_IMP_LSM)
COIRF_ROB1_GBP_IMP_LSM <- sapply(COIRF_ROB1_GBP_IMP_LSM,as.numeric) %>%
  as.data.frame()

#### SIRF_ROB1 - USD ####

SIRF_ROB1_USD <- read_excel("STATA/NEW ER (LOG)/ROBUSTNESS CHECK/IRFS-ROB1.xlsx", sheet = "SIRF - USD - ROB1")

SIRF_ROB1_USD_IMP_IRDUSDSPOT <- SIRF_ROB1_USD[3:44,1:21]
SIRF_ROB1_USD_IMP_IRDUSDSPOT <- SIRF_ROB1_USD_IMP_IRDUSDSPOT[-1,-c(1,2,6,10,14,18)]
Steps <- seq(from = 0, to = 40)
colnames(SIRF_ROB1_USD_IMP_IRDUSDSPOT) <- c("IRDUSDSPOT", "Lower_1_USD", "Upper_1_USD", "LVIX_USD", "Lower_2_USD", "Upper_2_USD", "LUSDCHF", "Lower_3_USD", "Upper_3_USD",
                                             "LSMUSD_USD", "Lower_4_USD", "Upper_4_USD", "LSM_USD", "Lower_5_USD", "Upper_5_USD")
SIRF_ROB1_USD_IMP_IRDUSDSPOT <- cbind(Steps, SIRF_ROB1_USD_IMP_IRDUSDSPOT)
SIRF_ROB1_USD_IMP_IRDUSDSPOT <- sapply(SIRF_ROB1_USD_IMP_IRDUSDSPOT,as.numeric) %>%
  as.data.frame()

SIRF_ROB1_USD_IMP_LVIX <- SIRF_ROB1_USD[50:91,1:21]
SIRF_ROB1_USD_IMP_LVIX <- SIRF_ROB1_USD_IMP_LVIX[-1,-c(1,2,6,10,14,18)]
colnames(SIRF_ROB1_USD_IMP_LVIX) <- c("IRDUSDSPOT", "Lower_1_USD", "Upper_1_USD", "LVIX_USD", "Lower_2_USD", "Upper_2_USD", "LUSDCHF", "Lower_3_USD", "Upper_3_USD",
                                       "LSMUSD_USD", "Lower_4_USD", "Upper_4_USD", "LSM_USD", "Lower_5_USD", "Upper_5_USD")
SIRF_ROB1_USD_IMP_LVIX <- cbind(Steps, SIRF_ROB1_USD_IMP_LVIX)
SIRF_ROB1_USD_IMP_LVIX <- sapply(SIRF_ROB1_USD_IMP_LVIX,as.numeric) %>%
  as.data.frame()

SIRF_ROB1_USD_IMP_LUSDCHF <- SIRF_ROB1_USD[97:138,1:21]
SIRF_ROB1_USD_IMP_LUSDCHF <- SIRF_ROB1_USD_IMP_LUSDCHF[-1,-c(1,2,6,10,14,18)]
colnames(SIRF_ROB1_USD_IMP_LUSDCHF) <- c("IRDUSDSPOT", "Lower_1_USD", "Upper_1_USD", "LVIX_USD", "Lower_2_USD", "Upper_2_USD", "LUSDCHF", "Lower_3_USD", "Upper_3_USD",
                                          "LSMUSD_USD", "Lower_4_USD", "Upper_4_USD", "LSM_USD", "Lower_5_USD", "Upper_5_USD")
SIRF_ROB1_USD_IMP_LUSDCHF <- cbind(Steps, SIRF_ROB1_USD_IMP_LUSDCHF)
SIRF_ROB1_USD_IMP_LUSDCHF <- sapply(SIRF_ROB1_USD_IMP_LUSDCHF,as.numeric) %>%
  as.data.frame()

SIRF_ROB1_USD_IMP_LSMUSD <- SIRF_ROB1_USD[144:185,1:21]
SIRF_ROB1_USD_IMP_LSMUSD <- SIRF_ROB1_USD_IMP_LSMUSD[-1,-c(1,2,6,10,14,18)]
colnames(SIRF_ROB1_USD_IMP_LSMUSD) <- c("IRDUSDSPOT", "Lower_1_USD", "Upper_1_USD", "LVIX_USD", "Lower_2_USD", "Upper_2_USD", "LUSDCHF", "Lower_3_USD", "Upper_3_USD",
                                         "LSMUSD_USD", "Lower_4_USD", "Upper_4_USD", "LSM_USD", "Lower_5_USD", "Upper_5_USD")
SIRF_ROB1_USD_IMP_LSMUSD <- cbind(Steps, SIRF_ROB1_USD_IMP_LSMUSD)
SIRF_ROB1_USD_IMP_LSMUSD <- sapply(SIRF_ROB1_USD_IMP_LSMUSD,as.numeric) %>%
  as.data.frame()

SIRF_ROB1_USD_IMP_LSM <- SIRF_ROB1_USD[191:232,1:21]
SIRF_ROB1_USD_IMP_LSM <- SIRF_ROB1_USD_IMP_LSM[-1,-c(1,2,6,10,14,18)]
colnames(SIRF_ROB1_USD_IMP_LSM) <- c("IRDUSDSPOT", "Lower_1_USD", "Upper_1_USD", "LVIX_USD", "Lower_2_USD", "Upper_2_USD", "LUSDCHF", "Lower_3_USD", "Upper_3_USD",
                                      "LSMUSD_USD", "Lower_4_USD", "Upper_4_USD", "LSM_USD", "Lower_5_USD", "Upper_5_USD")
SIRF_ROB1_USD_IMP_LSM <- cbind(Steps, SIRF_ROB1_USD_IMP_LSM)
SIRF_ROB1_USD_IMP_LSM <- sapply(SIRF_ROB1_USD_IMP_LSM,as.numeric) %>%
  as.data.frame()

#### SIRF_ROB1 - EUR ####

SIRF_ROB1_EUR <- read_excel("STATA/NEW ER (LOG)/ROBUSTNESS CHECK/IRFS-ROB1.xlsx", sheet = "SIRF - EUR - ROB1")

SIRF_ROB1_EUR_IMP_IRDEURSPOT <- SIRF_ROB1_EUR[3:44,1:21]
SIRF_ROB1_EUR_IMP_IRDEURSPOT <- SIRF_ROB1_EUR_IMP_IRDEURSPOT[-1,-c(1,2,6,10,14,18)]
Steps <- seq(from = 0, to = 40)
colnames(SIRF_ROB1_EUR_IMP_IRDEURSPOT) <- c("IRDEURSPOT", "Lower_1_EUR", "Upper_1_EUR", "LVIX_EUR", "Lower_2_EUR", "Upper_2_EUR", "LEURCHF", "Lower_3_EUR", "Upper_3_EUR",
                                             "LSMEUR_EUR", "Lower_4_EUR", "Upper_4_EUR", "LSM_EUR", "Lower_5_EUR", "Upper_5_EUR")
SIRF_ROB1_EUR_IMP_IRDEURSPOT <- cbind(Steps, SIRF_ROB1_EUR_IMP_IRDEURSPOT)
SIRF_ROB1_EUR_IMP_IRDEURSPOT <- sapply(SIRF_ROB1_EUR_IMP_IRDEURSPOT,as.numeric) %>%
  as.data.frame()

SIRF_ROB1_EUR_IMP_LVIX <- SIRF_ROB1_EUR[50:91,1:21]
SIRF_ROB1_EUR_IMP_LVIX <- SIRF_ROB1_EUR_IMP_LVIX[-1,-c(1,2,6,10,14,18)]
colnames(SIRF_ROB1_EUR_IMP_LVIX) <- c("IRDEURSPOT", "Lower_1_EUR", "Upper_1_EUR", "LVIX_EUR", "Lower_2_EUR", "Upper_2_EUR", "LEURCHF", "Lower_3_EUR", "Upper_3_EUR",
                                       "LSMEUR_EUR", "Lower_4_EUR", "Upper_4_EUR", "LSM_EUR", "Lower_5_EUR", "Upper_5_EUR")
SIRF_ROB1_EUR_IMP_LVIX <- cbind(Steps, SIRF_ROB1_EUR_IMP_LVIX)
SIRF_ROB1_EUR_IMP_LVIX <- sapply(SIRF_ROB1_EUR_IMP_LVIX,as.numeric) %>%
  as.data.frame()

SIRF_ROB1_EUR_IMP_LEURCHF <- SIRF_ROB1_EUR[97:138,1:21]
SIRF_ROB1_EUR_IMP_LEURCHF <- SIRF_ROB1_EUR_IMP_LEURCHF[-1,-c(1,2,6,10,14,18)]
colnames(SIRF_ROB1_EUR_IMP_LEURCHF) <- c("IRDEURSPOT", "Lower_1_EUR", "Upper_1_EUR", "LVIX_EUR", "Lower_2_EUR", "Upper_2_EUR", "LEURCHF", "Lower_3_EUR", "Upper_3_EUR",
                                          "LSMEUR_EUR", "Lower_4_EUR", "Upper_4_EUR", "LSM_EUR", "Lower_5_EUR", "Upper_5_EUR")
SIRF_ROB1_EUR_IMP_LEURCHF <- cbind(Steps, SIRF_ROB1_EUR_IMP_LEURCHF)
SIRF_ROB1_EUR_IMP_LEURCHF <- sapply(SIRF_ROB1_EUR_IMP_LEURCHF,as.numeric) %>%
  as.data.frame()

SIRF_ROB1_EUR_IMP_LSMEUR <- SIRF_ROB1_EUR[144:185,1:21]
SIRF_ROB1_EUR_IMP_LSMEUR <- SIRF_ROB1_EUR_IMP_LSMEUR[-1,-c(1,2,6,10,14,18)]
colnames(SIRF_ROB1_EUR_IMP_LSMEUR) <- c("IRDEURSPOT", "Lower_1_EUR", "Upper_1_EUR", "LVIX_EUR", "Lower_2_EUR", "Upper_2_EUR", "LEURCHF", "Lower_3_EUR", "Upper_3_EUR",
                                         "LSMEUR_EUR", "Lower_4_EUR", "Upper_4_EUR", "LSM_EUR", "Lower_5_EUR", "Upper_5_EUR")
SIRF_ROB1_EUR_IMP_LSMEUR <- cbind(Steps, SIRF_ROB1_EUR_IMP_LSMEUR)
SIRF_ROB1_EUR_IMP_LSMEUR <- sapply(SIRF_ROB1_EUR_IMP_LSMEUR,as.numeric) %>%
  as.data.frame()

SIRF_ROB1_EUR_IMP_LSM <- SIRF_ROB1_EUR[191:232,1:21]
SIRF_ROB1_EUR_IMP_LSM <- SIRF_ROB1_EUR_IMP_LSM[-1,-c(1,2,6,10,14,18)]
colnames(SIRF_ROB1_EUR_IMP_LSM) <- c("IRDEURSPOT", "Lower_1_EUR", "Upper_1_EUR", "LVIX_EUR", "Lower_2_EUR", "Upper_2_EUR", "LEURCHF", "Lower_3_EUR", "Upper_3_EUR",
                                      "LSMEUR_EUR", "Lower_4_EUR", "Upper_4_EUR", "LSM_EUR", "Lower_5_EUR", "Upper_5_EUR")
SIRF_ROB1_EUR_IMP_LSM <- cbind(Steps, SIRF_ROB1_EUR_IMP_LSM)
SIRF_ROB1_EUR_IMP_LSM <- sapply(SIRF_ROB1_EUR_IMP_LSM,as.numeric) %>%
  as.data.frame()

#### SIRF_ROB1 - JPY ####

SIRF_ROB1_JPY <- read_excel("STATA/NEW ER (LOG)/ROBUSTNESS CHECK/IRFS-ROB1.xlsx", sheet = "SIRF - JPY - ROB1")

SIRF_ROB1_JPY_IMP_IRDJPYSPOT <- SIRF_ROB1_JPY[3:44,1:21]
SIRF_ROB1_JPY_IMP_IRDJPYSPOT <- SIRF_ROB1_JPY_IMP_IRDJPYSPOT[-1,-c(1,2,6,10,14,18)]
Steps <- seq(from = 0, to = 40)
colnames(SIRF_ROB1_JPY_IMP_IRDJPYSPOT) <- c("IRDJPYSPOT", "Lower_1_JPY", "Upper_1_JPY", "LVIX_JPY", "Lower_2_JPY", "Upper_2_JPY", "LJPYCHF", "Lower_3_JPY", "Upper_3_JPY",
                                             "LSMJPY_JPY", "Lower_4_JPY", "Upper_4_JPY", "LSM_JPY", "Lower_5_JPY", "Upper_5_JPY")
SIRF_ROB1_JPY_IMP_IRDJPYSPOT <- cbind(Steps, SIRF_ROB1_JPY_IMP_IRDJPYSPOT)
SIRF_ROB1_JPY_IMP_IRDJPYSPOT <- sapply(SIRF_ROB1_JPY_IMP_IRDJPYSPOT,as.numeric) %>%
  as.data.frame()

SIRF_ROB1_JPY_IMP_LVIX <- SIRF_ROB1_JPY[50:91,1:21]
SIRF_ROB1_JPY_IMP_LVIX <- SIRF_ROB1_JPY_IMP_LVIX[-1,-c(1,2,6,10,14,18)]
colnames(SIRF_ROB1_JPY_IMP_LVIX) <- c("IRDJPYSPOT", "Lower_1_JPY", "Upper_1_JPY", "LVIX_JPY", "Lower_2_JPY", "Upper_2_JPY", "LJPYCHF", "Lower_3_JPY", "Upper_3_JPY",
                                       "LSMJPY_JPY", "Lower_4_JPY", "Upper_4_JPY", "LSM_JPY", "Lower_5_JPY", "Upper_5_JPY")
SIRF_ROB1_JPY_IMP_LVIX <- cbind(Steps, SIRF_ROB1_JPY_IMP_LVIX)
SIRF_ROB1_JPY_IMP_LVIX <- sapply(SIRF_ROB1_JPY_IMP_LVIX,as.numeric) %>%
  as.data.frame()

SIRF_ROB1_JPY_IMP_LJPYCHF <- SIRF_ROB1_JPY[97:138,1:21]
SIRF_ROB1_JPY_IMP_LJPYCHF <- SIRF_ROB1_JPY_IMP_LJPYCHF[-1,-c(1,2,6,10,14,18)]
colnames(SIRF_ROB1_JPY_IMP_LJPYCHF) <- c("IRDJPYSPOT", "Lower_1_JPY", "Upper_1_JPY", "LVIX_JPY", "Lower_2_JPY", "Upper_2_JPY", "LJPYCHF", "Lower_3_JPY", "Upper_3_JPY",
                                          "LSMJPY_JPY", "Lower_4_JPY", "Upper_4_JPY", "LSM_JPY", "Lower_5_JPY", "Upper_5_JPY")
SIRF_ROB1_JPY_IMP_LJPYCHF <- cbind(Steps, SIRF_ROB1_JPY_IMP_LJPYCHF)
SIRF_ROB1_JPY_IMP_LJPYCHF <- sapply(SIRF_ROB1_JPY_IMP_LJPYCHF,as.numeric) %>%
  as.data.frame()

SIRF_ROB1_JPY_IMP_LSMJPY <- SIRF_ROB1_JPY[144:185,1:21]
SIRF_ROB1_JPY_IMP_LSMJPY <- SIRF_ROB1_JPY_IMP_LSMJPY[-1,-c(1,2,6,10,14,18)]
colnames(SIRF_ROB1_JPY_IMP_LSMJPY) <- c("IRDJPYSPOT", "Lower_1_JPY", "Upper_1_JPY", "LVIX_JPY", "Lower_2_JPY", "Upper_2_JPY", "LJPYCHF", "Lower_3_JPY", "Upper_3_JPY",
                                         "LSMJPY_JPY", "Lower_4_JPY", "Upper_4_JPY", "LSM_JPY", "Lower_5_JPY", "Upper_5_JPY")
SIRF_ROB1_JPY_IMP_LSMJPY <- cbind(Steps, SIRF_ROB1_JPY_IMP_LSMJPY)
SIRF_ROB1_JPY_IMP_LSMJPY <- sapply(SIRF_ROB1_JPY_IMP_LSMJPY,as.numeric) %>%
  as.data.frame()

SIRF_ROB1_JPY_IMP_LSM <- SIRF_ROB1_JPY[191:232,1:21]
SIRF_ROB1_JPY_IMP_LSM <- SIRF_ROB1_JPY_IMP_LSM[-1,-c(1,2,6,10,14,18)]
colnames(SIRF_ROB1_JPY_IMP_LSM) <- c("IRDJPYSPOT", "Lower_1_JPY", "Upper_1_JPY", "LVIX_JPY", "Lower_2_JPY", "Upper_2_JPY", "LJPYCHF", "Lower_3_JPY", "Upper_3_JPY",
                                      "LSMJPY_JPY", "Lower_4_JPY", "Upper_4_JPY", "LSM_JPY", "Lower_5_JPY", "Upper_5_JPY")
SIRF_ROB1_JPY_IMP_LSM <- cbind(Steps, SIRF_ROB1_JPY_IMP_LSM)
SIRF_ROB1_JPY_IMP_LSM <- sapply(SIRF_ROB1_JPY_IMP_LSM,as.numeric) %>%
  as.data.frame()

#### SIRF_ROB1 - GBP ####

SIRF_ROB1_GBP <- read_excel("STATA/NEW ER (LOG)/ROBUSTNESS CHECK/IRFS-ROB1.xlsx", sheet = "SIRF - GBP - ROB1")

SIRF_ROB1_GBP_IMP_IRDGBPSPOT <- SIRF_ROB1_GBP[3:44,1:21]
SIRF_ROB1_GBP_IMP_IRDGBPSPOT <- SIRF_ROB1_GBP_IMP_IRDGBPSPOT[-1,-c(1,2,6,10,14,18)]
Steps <- seq(from = 0, to = 40)
colnames(SIRF_ROB1_GBP_IMP_IRDGBPSPOT) <- c("IRDGBPSPOT", "Lower_1_GBP", "Upper_1_GBP", "LVIX_GBP", "Lower_2_GBP", "Upper_2_GBP", "LGBPCHF", "Lower_3_GBP", "Upper_3_GBP",
                                             "LSMGBP_GBP", "Lower_4_GBP", "Upper_4_GBP", "LSM_GBP", "Lower_5_GBP", "Upper_5_GBP")
SIRF_ROB1_GBP_IMP_IRDGBPSPOT <- cbind(Steps, SIRF_ROB1_GBP_IMP_IRDGBPSPOT)
SIRF_ROB1_GBP_IMP_IRDGBPSPOT <- sapply(SIRF_ROB1_GBP_IMP_IRDGBPSPOT,as.numeric) %>%
  as.data.frame()

SIRF_ROB1_GBP_IMP_LVIX <- SIRF_ROB1_GBP[50:91,1:21]
SIRF_ROB1_GBP_IMP_LVIX <- SIRF_ROB1_GBP_IMP_LVIX[-1,-c(1,2,6,10,14,18)]
colnames(SIRF_ROB1_GBP_IMP_LVIX) <- c("IRDGBPSPOT", "Lower_1_GBP", "Upper_1_GBP", "LVIX_GBP", "Lower_2_GBP", "Upper_2_GBP", "LGBPCHF", "Lower_3_GBP", "Upper_3_GBP",
                                       "LSMGBP_GBP", "Lower_4_GBP", "Upper_4_GBP", "LSM_GBP", "Lower_5_GBP", "Upper_5_GBP")
SIRF_ROB1_GBP_IMP_LVIX <- cbind(Steps, SIRF_ROB1_GBP_IMP_LVIX)
SIRF_ROB1_GBP_IMP_LVIX <- sapply(SIRF_ROB1_GBP_IMP_LVIX,as.numeric) %>%
  as.data.frame()

SIRF_ROB1_GBP_IMP_LGBPCHF <- SIRF_ROB1_GBP[97:138,1:21]
SIRF_ROB1_GBP_IMP_LGBPCHF <- SIRF_ROB1_GBP_IMP_LGBPCHF[-1,-c(1,2,6,10,14,18)]
colnames(SIRF_ROB1_GBP_IMP_LGBPCHF) <- c("IRDGBPSPOT", "Lower_1_GBP", "Upper_1_GBP", "LVIX_GBP", "Lower_2_GBP", "Upper_2_GBP", "LGBPCHF", "Lower_3_GBP", "Upper_3_GBP",
                                          "LSMGBP_GBP", "Lower_4_GBP", "Upper_4_GBP", "LSM_GBP", "Lower_5_GBP", "Upper_5_GBP")
SIRF_ROB1_GBP_IMP_LGBPCHF <- cbind(Steps, SIRF_ROB1_GBP_IMP_LGBPCHF)
SIRF_ROB1_GBP_IMP_LGBPCHF <- sapply(SIRF_ROB1_GBP_IMP_LGBPCHF,as.numeric) %>%
  as.data.frame()

SIRF_ROB1_GBP_IMP_LSMGBP <- SIRF_ROB1_GBP[144:185,1:21]
SIRF_ROB1_GBP_IMP_LSMGBP <- SIRF_ROB1_GBP_IMP_LSMGBP[-1,-c(1,2,6,10,14,18)]
colnames(SIRF_ROB1_GBP_IMP_LSMGBP) <- c("IRDGBPSPOT", "Lower_1_GBP", "Upper_1_GBP", "LVIX_GBP", "Lower_2_GBP", "Upper_2_GBP", "LGBPCHF", "Lower_3_GBP", "Upper_3_GBP",
                                         "LSMGBP_GBP", "Lower_4_GBP", "Upper_4_GBP", "LSM_GBP", "Lower_5_GBP", "Upper_5_GBP")
SIRF_ROB1_GBP_IMP_LSMGBP <- cbind(Steps, SIRF_ROB1_GBP_IMP_LSMGBP)
SIRF_ROB1_GBP_IMP_LSMGBP <- sapply(SIRF_ROB1_GBP_IMP_LSMGBP,as.numeric) %>%
  as.data.frame()

SIRF_ROB1_GBP_IMP_LSM <- SIRF_ROB1_GBP[191:232,1:21]
SIRF_ROB1_GBP_IMP_LSM <- SIRF_ROB1_GBP_IMP_LSM[-1,-c(1,2,6,10,14,18)]
colnames(SIRF_ROB1_GBP_IMP_LSM) <- c("IRDGBPSPOT", "Lower_1_GBP", "Upper_1_GBP", "LVIX_GBP", "Lower_2_GBP", "Upper_2_GBP", "LGBPCHF", "Lower_3_GBP", "Upper_3_GBP",
                                      "LSMGBP_GBP", "Lower_4_GBP", "Upper_4_GBP", "LSM_GBP", "Lower_5_GBP", "Upper_5_GBP")
SIRF_ROB1_GBP_IMP_LSM <- cbind(Steps, SIRF_ROB1_GBP_IMP_LSM)
SIRF_ROB1_GBP_IMP_LSM <- sapply(SIRF_ROB1_GBP_IMP_LSM,as.numeric) %>%
  as.data.frame()

### PLOTS ####
############################# COIRF_ROB1 ####
## IMPULSE IRD ####
## WITH AND WITHOUT LCTR ####
# RESPONSE LVIX ####

g_COIRF_ROB1_IMP_IRD_RESP_LVIX <- cbind(dplyr::select(COIRF_USD_IMP_IRDUSDSPOT, Steps, Upper_2_USD, LVIX_USD, Lower_2_USD),
                                        dplyr::select(COIRF_EUR_IMP_IRDEURSPOT, Upper_2_EUR, LVIX_EUR, Lower_2_EUR),
                                        dplyr::select(COIRF_JPY_IMP_IRDJPYSPOT, Upper_2_JPY, LVIX_JPY, Lower_2_JPY),
                                        dplyr::select(COIRF_GBP_IMP_IRDGBPSPOT, Upper_2_GBP, LVIX_GBP, Lower_2_GBP),
                                        dplyr::select(COIRF_ROB1_USD_IMP_IRDUSDSPOT, Upper_2_USD, LVIX_USD, Lower_2_USD),
                                        dplyr::select(COIRF_ROB1_EUR_IMP_IRDEURSPOT, Upper_2_EUR, LVIX_EUR, Lower_2_EUR),
                                        dplyr::select(COIRF_ROB1_JPY_IMP_IRDJPYSPOT, Upper_2_JPY, LVIX_JPY, Lower_2_JPY),
                                        dplyr::select(COIRF_ROB1_GBP_IMP_IRDGBPSPOT, Upper_2_GBP, LVIX_GBP, Lower_2_GBP))

colnames(g_COIRF_ROB1_IMP_IRD_RESP_LVIX)[15] <- "LVIX_USD_ROB1"
colnames(g_COIRF_ROB1_IMP_IRD_RESP_LVIX)[18] <- "LVIX_EUR_ROB1"
colnames(g_COIRF_ROB1_IMP_IRD_RESP_LVIX)[21] <- "LVIX_JPY_ROB1"
colnames(g_COIRF_ROB1_IMP_IRD_RESP_LVIX)[24] <- "LVIX_GBP_ROB1"
colnames(g_COIRF_ROB1_IMP_IRD_RESP_LVIX)[14] <- "Upper_2_USD_ROB1"
colnames(g_COIRF_ROB1_IMP_IRD_RESP_LVIX)[16] <- "Lower_2_USD_ROB1"
colnames(g_COIRF_ROB1_IMP_IRD_RESP_LVIX)[17] <- "Upper_2_EUR_ROB1"
colnames(g_COIRF_ROB1_IMP_IRD_RESP_LVIX)[19] <- "Lower_2_EUR_ROB1"
colnames(g_COIRF_ROB1_IMP_IRD_RESP_LVIX)[20] <- "Upper_2_JPY_ROB1"
colnames(g_COIRF_ROB1_IMP_IRD_RESP_LVIX)[22] <- "Lower_2_JPY_ROB1"
colnames(g_COIRF_ROB1_IMP_IRD_RESP_LVIX)[23] <- "Upper_2_GBP_ROB1"
colnames(g_COIRF_ROB1_IMP_IRD_RESP_LVIX)[25] <- "Lower_2_GBP_ROB1"

g1_COIRF_ROB1_IMP_IRD_RESP_LVIX <-
  ggplot(g_COIRF_ROB1_IMP_IRD_RESP_LVIX, aes(x = Steps)) + 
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
  geom_line(aes(y = Upper_2_USD_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LVIX_USD_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_2_USD_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_2_EUR_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LVIX_EUR_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_2_EUR_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_2_JPY_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LVIX_JPY_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_2_JPY_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_2_GBP_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LVIX_GBP_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_2_GBP_ROB1, color = "black"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_2_USD_ROB1, ymax = Upper_2_USD_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_2_EUR_ROB1, ymax = Upper_2_EUR_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_2_JPY_ROB1, ymax = Upper_2_JPY_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_2_GBP_ROB1, ymax = Upper_2_GBP_ROB1), fill = "black", alpha = 1/30) +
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
                                 "USD_ROB1", "USD_ROB1", "USD_ROB1", "EUR_ROB1", "EUR_ROB1", "EUR_ROB1",
                                 "JPY_ROB1", "JPY_ROB1", "JPY_ROB1", "GBP_ROB1", "GBP_ROB1", "GBP_ROB1")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10", size = 15),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 15)) + 
  ggtitle(expression(paste("Market sentiment (", italic("VIX"), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# RESPONSE LER ####

g_COIRF_ROB1_IMP_IRD_RESP_LER <- cbind(dplyr::select(COIRF_USD_IMP_IRDUSDSPOT, Steps, Upper_4_USD, LUSDCHF, Lower_4_USD),
                                        dplyr::select(COIRF_EUR_IMP_IRDEURSPOT, Upper_4_EUR, LEURCHF, Lower_4_EUR),
                                        dplyr::select(COIRF_JPY_IMP_IRDJPYSPOT, Upper_4_JPY, LJPYCHF, Lower_4_JPY),
                                        dplyr::select(COIRF_GBP_IMP_IRDGBPSPOT, Upper_4_GBP, LGBPCHF, Lower_4_GBP),
                                        dplyr::select(COIRF_ROB1_USD_IMP_IRDUSDSPOT, Upper_3_USD, LUSDCHF, Lower_3_USD),
                                        dplyr::select(COIRF_ROB1_EUR_IMP_IRDEURSPOT, Upper_3_EUR, LEURCHF, Lower_3_EUR),
                                        dplyr::select(COIRF_ROB1_JPY_IMP_IRDJPYSPOT, Upper_3_JPY, LJPYCHF, Lower_3_JPY),
                                        dplyr::select(COIRF_ROB1_GBP_IMP_IRDGBPSPOT, Upper_3_GBP, LGBPCHF, Lower_3_GBP))

colnames(g_COIRF_ROB1_IMP_IRD_RESP_LER)[15] <- "LUSDCHF_ROB1"
colnames(g_COIRF_ROB1_IMP_IRD_RESP_LER)[18] <- "LEURCHF_ROB1"
colnames(g_COIRF_ROB1_IMP_IRD_RESP_LER)[21] <- "LJPYCHF_ROB1"
colnames(g_COIRF_ROB1_IMP_IRD_RESP_LER)[24] <- "LGBPCHF_ROB1"

g1_COIRF_ROB1_IMP_IRD_RESP_LER <-
  ggplot(g_COIRF_ROB1_IMP_IRD_RESP_LER, aes(x = Steps)) + 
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
  geom_line(aes(y = Upper_3_USD, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LUSDCHF_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_USD, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_EUR, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LEURCHF_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_EUR, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_JPY, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LJPYCHF_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_JPY, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_GBP, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LGBPCHF_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_GBP, color = "black"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_USD, ymax = Upper_3_USD), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_EUR, ymax = Upper_3_EUR), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_JPY, ymax = Upper_3_JPY), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_GBP, ymax = Upper_3_GBP), fill = "black", alpha = 1/30) +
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
                                 "USD_ROB1", "USD_ROB1", "USD_ROB1", "EUR_ROB1", "EUR_ROB1", "EUR_ROB1",
                                 "JPY_ROB1", "JPY_ROB1", "JPY_ROB1", "GBP_ROB1", "GBP_ROB1", "GBP_ROB1")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10", size = 15),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 15)) + 
  ggtitle(expression(paste("Exchange rate (", italic("ER"[i]), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# RESPONSE LFSM ####

g_COIRF_ROB1_IMP_IRD_RESP_LFSM <- cbind(dplyr::select(COIRF_USD_IMP_IRDUSDSPOT, Steps, Upper_5_USD, LSMUSD_USD, Lower_5_USD),
                                         dplyr::select(COIRF_EUR_IMP_IRDEURSPOT, Upper_5_EUR, LSMEUR_EUR, Lower_5_EUR),
                                         dplyr::select(COIRF_JPY_IMP_IRDJPYSPOT, Upper_5_JPY, LSMJPY_JPY, Lower_5_JPY),
                                         dplyr::select(COIRF_GBP_IMP_IRDGBPSPOT, Upper_5_GBP, LSMGBP_GBP, Lower_5_GBP),
                                         dplyr::select(COIRF_ROB1_USD_IMP_IRDUSDSPOT, Upper_4_USD, LSMUSD_USD, Lower_4_USD),
                                         dplyr::select(COIRF_ROB1_EUR_IMP_IRDEURSPOT, Upper_4_EUR, LSMEUR_EUR, Lower_4_EUR),
                                         dplyr::select(COIRF_ROB1_JPY_IMP_IRDJPYSPOT, Upper_4_JPY, LSMJPY_JPY, Lower_4_JPY),
                                         dplyr::select(COIRF_ROB1_GBP_IMP_IRDGBPSPOT, Upper_4_GBP, LSMGBP_GBP, Lower_4_GBP))

colnames(g_COIRF_ROB1_IMP_IRD_RESP_LFSM)[15] <- "LSMUSD_USD_ROB1"
colnames(g_COIRF_ROB1_IMP_IRD_RESP_LFSM)[18] <- "LSMEUR_EUR_ROB1"
colnames(g_COIRF_ROB1_IMP_IRD_RESP_LFSM)[21] <- "LSMJPY_JPY_ROB1"
colnames(g_COIRF_ROB1_IMP_IRD_RESP_LFSM)[24] <- "LSMGBP_GBP_ROB1"

g1_COIRF_ROB1_IMP_IRD_RESP_LFSM <-
  ggplot(g_COIRF_ROB1_IMP_IRD_RESP_LFSM, aes(x = Steps)) + 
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
  geom_line(aes(y = Upper_4_USD, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSMUSD_USD_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_4_USD, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_4_EUR, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSMEUR_EUR_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_4_EUR, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_4_JPY, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSMJPY_JPY_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_4_JPY, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_4_GBP, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSMGBP_GBP_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_4_GBP, color = "black"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_4_USD, ymax = Upper_4_USD), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_4_EUR, ymax = Upper_4_EUR), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_4_JPY, ymax = Upper_4_JPY), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_4_GBP, ymax = Upper_4_GBP), fill = "black", alpha = 1/30) +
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
                                 "USD_ROB1", "USD_ROB1", "USD_ROB1", "EUR_ROB1", "EUR_ROB1", "EUR_ROB1",
                                 "JPY_ROB1", "JPY_ROB1", "JPY_ROB1", "GBP_ROB1", "GBP_ROB1", "GBP_ROB1")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10", size = 15),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 15)) + 
  ggtitle(expression(paste("Foreign stock market (", italic("FSM"[i]), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# RESPONSE LSM ####

g_COIRF_ROB1_IMP_IRD_RESP_LSM <- cbind(dplyr::select(COIRF_USD_IMP_IRDUSDSPOT, Steps, Upper_6_USD, LSM_USD, Lower_6_USD),
                                        dplyr::select(COIRF_EUR_IMP_IRDEURSPOT, Upper_6_EUR, LSM_EUR, Lower_6_EUR),
                                        dplyr::select(COIRF_JPY_IMP_IRDJPYSPOT, Upper_6_JPY, LSM_JPY, Lower_6_JPY),
                                        dplyr::select(COIRF_GBP_IMP_IRDGBPSPOT, Upper_6_GBP, LSM_GBP, Lower_6_GBP),
                                        dplyr::select(COIRF_ROB1_USD_IMP_IRDUSDSPOT, Upper_5_USD, LSM_USD, Lower_5_USD),
                                        dplyr::select(COIRF_ROB1_EUR_IMP_IRDEURSPOT, Upper_5_EUR, LSM_EUR, Lower_5_EUR),
                                        dplyr::select(COIRF_ROB1_JPY_IMP_IRDJPYSPOT, Upper_5_JPY, LSM_JPY, Lower_5_JPY),
                                        dplyr::select(COIRF_ROB1_GBP_IMP_IRDGBPSPOT, Upper_5_GBP, LSM_GBP, Lower_5_GBP))

colnames(g_COIRF_ROB1_IMP_IRD_RESP_LSM)[15] <- "LSM_USD_ROB1"
colnames(g_COIRF_ROB1_IMP_IRD_RESP_LSM)[18] <- "LSM_EUR_ROB1"
colnames(g_COIRF_ROB1_IMP_IRD_RESP_LSM)[21] <- "LSM_JPY_ROB1"
colnames(g_COIRF_ROB1_IMP_IRD_RESP_LSM)[24] <- "LSM_GBP_ROB1"
colnames(g_COIRF_ROB1_IMP_IRD_RESP_LSM)[14] <- "Upper_5_USD_ROB1"
colnames(g_COIRF_ROB1_IMP_IRD_RESP_LSM)[16] <- "Lower_5_USD_ROB1"
colnames(g_COIRF_ROB1_IMP_IRD_RESP_LSM)[17] <- "Upper_5_EUR_ROB1"
colnames(g_COIRF_ROB1_IMP_IRD_RESP_LSM)[19] <- "Lower_5_EUR_ROB1"
colnames(g_COIRF_ROB1_IMP_IRD_RESP_LSM)[20] <- "Upper_5_JPY_ROB1"
colnames(g_COIRF_ROB1_IMP_IRD_RESP_LSM)[22] <- "Lower_5_JPY_ROB1"
colnames(g_COIRF_ROB1_IMP_IRD_RESP_LSM)[23] <- "Upper_5_GBP_ROB1"
colnames(g_COIRF_ROB1_IMP_IRD_RESP_LSM)[25] <- "Lower_5_GBP_ROB1"

g1_COIRF_ROB1_IMP_IRD_RESP_LSM <-
  ggplot(g_COIRF_ROB1_IMP_IRD_RESP_LSM, aes(x = Steps)) + 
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
  geom_line(aes(y = Upper_5_USD_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSM_USD_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_5_USD_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_5_EUR_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSM_EUR_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_5_EUR_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_5_JPY_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSM_JPY_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_5_JPY_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_5_GBP_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSM_GBP_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_5_GBP_ROB1, color = "black"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_5_USD_ROB1, ymax = Upper_5_USD_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_5_EUR_ROB1, ymax = Upper_5_EUR_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_5_JPY_ROB1, ymax = Upper_5_JPY_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_5_GBP_ROB1, ymax = Upper_5_GBP_ROB1), fill = "black", alpha = 1/30) +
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
                                 "USD_ROB1", "USD_ROB1", "USD_ROB1", "EUR_ROB1", "EUR_ROB1", "EUR_ROB1",
                                 "JPY_ROB1", "JPY_ROB1", "JPY_ROB1", "GBP_ROB1", "GBP_ROB1", "GBP_ROB1")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10", size = 15),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 15)) + 
  ggtitle(expression(paste("Swiss stock market (", italic("SM"), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# EXTRACT LEGEND ####

gCOIRF_ROB1_IRD_legend <- 
  ggplot(g_COIRF_ROB1_IMP_IRD_RESP_LSM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_6_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LSM_USD, color = "black"), size = 1) +
  scale_colour_manual("", values = c("red", "black"),
                      breaks = c("red", "black"),
                      labels = c(expression(paste("With ", italic("CT"))), 
                                 expression(paste("Without ", italic("CT"))))) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  theme(text = element_text(family = "LM Roman 10", size = 15),
        legend.position = "bottom", legend.direction = "horizontal",
        legend.background = element_blank(),
        legend.margin = margin(t = 0, unit='cm'),
        panel.grid.minor = element_blank(),
        axis.title = element_blank(),
        legend.text = element_text(size = 15),
        plot.title = element_text(hjust = 0.5, size = 15)) + 
  ggtitle(expression(paste("Foreign stock market (", italic("FSM"[i]), ")")))

gCOIRF_ROB1_IRD_legend <- get_legend(gCOIRF_ROB1_IRD_legend)

# MERGE PLOTS ####

gCOIRF_ROB1_IRD_temp1 <- plot_grid(g1_COIRF_ROB1_IMP_IRD_RESP_LVIX, g1_COIRF_ROB1_IMP_IRD_RESP_LER, ncol = 2, align = "hv")
gCOIRF_ROB1_IRD_temp2 <- plot_grid(g1_COIRF_ROB1_IMP_IRD_RESP_LFSM, g1_COIRF_ROB1_IMP_IRD_RESP_LSM, ncol = 2, align = "hv")
gCOIRF_ROB1_IRD_NL <- plot_grid(gCOIRF_ROB1_IRD_temp1, gCOIRF_ROB1_IRD_temp2, ncol = 1)
gCOIRF_ROB1_IRD <- plot_grid(gCOIRF_ROB1_IRD_NL, gCOIRF_ROB1_IRD_legend, ncol = 1, rel_heights = c(1, 0.05))
title <- ggdraw() + draw_label(substitute(paste(bold("Impulse = "), italic("IRD"[i]))), size = 15, 
                               fontfamily = "LM Roman 10", x = 0.53)
gCOIRF_ROB1_IRD <- plot_grid(title, gCOIRF_ROB1_IRD, ncol = 1, rel_heights = c(0.05, 1))
gCOIRF_ROB1_IRD_NL <- plot_grid(title, gCOIRF_ROB1_IRD_NL, ncol = 1, rel_heights = c(0.05, 1))
print(gCOIRF_ROB1_IRD)
ggsave(filename = "gCOIRF_ROB1_IRD.png", gCOIRF_ROB1_IRD,
       width = 10, height = 5, dpi = 600, units = "in", device='png')

gCOIRF_ROB1_IRD_GL <- plot_grid(g1_COIRF_ROB1_IMP_IRD_RESP_LVIX, g1_COIRF_ROB1_IMP_IRD_RESP_LER, 
                                g1_COIRF_ROB1_IMP_IRD_RESP_LFSM, g1_COIRF_ROB1_IMP_IRD_RESP_LSM,
                                ncol = 1, align = "hv")
gCOIRF_ROB1_IRD_GL_NL <- gCOIRF_ROB1_IRD_GL
gCOIRF_ROB1_IRD_GL <- plot_grid(gCOIRF_ROB1_IRD_GL, gCOIRF_ROB1_IRD_legend, ncol = 1, rel_heights = c(1, 0.05))
title <- ggdraw() + draw_label(substitute(paste(bold("Impulse = "), italic("IRD"[i]))), size = 15, 
                               fontfamily = "LM Roman 10", x = 0.53)
gCOIRF_ROB1_IRD_GL <- plot_grid(title, gCOIRF_ROB1_IRD_GL, ncol = 1, rel_heights = c(0.05, 1))
gCOIRF_ROB1_IRD_GL_NL <- plot_grid(title, gCOIRF_ROB1_IRD_GL_NL, ncol = 1, rel_heights = c(0.05, 1))
print(gCOIRF_ROB1_IRD_GL)
ggsave(filename = "gCOIRF_ROB1_IRD_GL.png", gCOIRF_ROB1_IRD_GL,
       width = 5, height = 10, dpi = 600, units = "in", device='png')

## IMPULSE LVIX ####
## WITH AND WITHOUT LCTR ####
# RESPONSE IRD ####

g_COIRF_ROB1_IMP_LVIX_RESP_IRD <- cbind(dplyr::select(COIRF_USD_IMP_LVIX, Steps, Upper_1_USD, IRDUSDSPOT, Lower_1_USD),
                                        dplyr::select(COIRF_EUR_IMP_LVIX, Upper_1_EUR, IRDEURSPOT, Lower_1_EUR),
                                        dplyr::select(COIRF_JPY_IMP_LVIX, Upper_1_JPY, IRDJPYSPOT, Lower_1_JPY),
                                        dplyr::select(COIRF_GBP_IMP_LVIX, Upper_1_GBP, IRDGBPSPOT, Lower_1_GBP),
                                        dplyr::select(COIRF_ROB1_USD_IMP_LVIX, Upper_1_USD, IRDUSDSPOT, Lower_1_USD),
                                        dplyr::select(COIRF_ROB1_EUR_IMP_LVIX, Upper_1_EUR, IRDEURSPOT, Lower_1_EUR),
                                        dplyr::select(COIRF_ROB1_JPY_IMP_LVIX, Upper_1_JPY, IRDJPYSPOT, Lower_1_JPY),
                                        dplyr::select(COIRF_ROB1_GBP_IMP_LVIX, Upper_1_GBP, IRDGBPSPOT, Lower_1_GBP))

colnames(g_COIRF_ROB1_IMP_LVIX_RESP_IRD)[15] <- "IRDUSDSPOT_ROB1"
colnames(g_COIRF_ROB1_IMP_LVIX_RESP_IRD)[18] <- "IRDEURSPOT_ROB1"
colnames(g_COIRF_ROB1_IMP_LVIX_RESP_IRD)[21] <- "IRDJPYSPOT_ROB1"
colnames(g_COIRF_ROB1_IMP_LVIX_RESP_IRD)[24] <- "IRDGBPSPOT_ROB1"
colnames(g_COIRF_ROB1_IMP_LVIX_RESP_IRD)[14] <- "Upper_1_USD_ROB1"
colnames(g_COIRF_ROB1_IMP_LVIX_RESP_IRD)[16] <- "Lower_1_USD_ROB1"
colnames(g_COIRF_ROB1_IMP_LVIX_RESP_IRD)[17] <- "Upper_1_EUR_ROB1"
colnames(g_COIRF_ROB1_IMP_LVIX_RESP_IRD)[19] <- "Lower_1_EUR_ROB1"
colnames(g_COIRF_ROB1_IMP_LVIX_RESP_IRD)[20] <- "Upper_1_JPY_ROB1"
colnames(g_COIRF_ROB1_IMP_LVIX_RESP_IRD)[22] <- "Lower_1_JPY_ROB1"
colnames(g_COIRF_ROB1_IMP_LVIX_RESP_IRD)[23] <- "Upper_1_GBP_ROB1"
colnames(g_COIRF_ROB1_IMP_LVIX_RESP_IRD)[25] <- "Lower_1_GBP_ROB1"

g1_COIRF_ROB1_IMP_LVIX_RESP_IRD <-
  ggplot(g_COIRF_ROB1_IMP_LVIX_RESP_IRD, aes(x = Steps)) + 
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
  geom_line(aes(y = Upper_1_USD_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = IRDUSDSPOT_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_1_USD_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_1_EUR_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = IRDEURSPOT_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_1_EUR_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_1_JPY_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = IRDJPYSPOT_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_1_JPY_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_1_GBP_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = IRDGBPSPOT_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_1_GBP_ROB1, color = "black"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_1_USD_ROB1, ymax = Upper_1_USD_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_1_EUR_ROB1, ymax = Upper_1_EUR_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_1_JPY_ROB1, ymax = Upper_1_JPY_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_1_GBP_ROB1, ymax = Upper_1_GBP_ROB1), fill = "black", alpha = 1/30) +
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
                                 "USD_ROB1", "USD_ROB1", "USD_ROB1", "EUR_ROB1", "EUR_ROB1", "EUR_ROB1",
                                 "JPY_ROB1", "JPY_ROB1", "JPY_ROB1", "GBP_ROB1", "GBP_ROB1", "GBP_ROB1")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10", size = 15),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 15)) + 
  ggtitle(expression(paste("Interest rate differential (", italic("IRD"[i]), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# RESPONSE LER ####

g_COIRF_ROB1_IMP_LVIX_RESP_LER <- cbind(dplyr::select(COIRF_USD_IMP_LVIX, Steps, Upper_4_USD, LUSDCHF, Lower_4_USD),
                                        dplyr::select(COIRF_EUR_IMP_LVIX, Upper_4_EUR, LEURCHF, Lower_4_EUR),
                                        dplyr::select(COIRF_JPY_IMP_LVIX, Upper_4_JPY, LJPYCHF, Lower_4_JPY),
                                        dplyr::select(COIRF_GBP_IMP_LVIX, Upper_4_GBP, LGBPCHF, Lower_4_GBP),
                                        dplyr::select(COIRF_ROB1_USD_IMP_LVIX, Upper_3_USD, LUSDCHF, Lower_3_USD),
                                        dplyr::select(COIRF_ROB1_EUR_IMP_LVIX, Upper_3_EUR, LEURCHF, Lower_3_EUR),
                                        dplyr::select(COIRF_ROB1_JPY_IMP_LVIX, Upper_3_JPY, LJPYCHF, Lower_3_JPY),
                                        dplyr::select(COIRF_ROB1_GBP_IMP_LVIX, Upper_3_GBP, LGBPCHF, Lower_3_GBP))

colnames(g_COIRF_ROB1_IMP_LVIX_RESP_LER)[15] <- "LUSDCHF_ROB1"
colnames(g_COIRF_ROB1_IMP_LVIX_RESP_LER)[18] <- "LEURCHF_ROB1"
colnames(g_COIRF_ROB1_IMP_LVIX_RESP_LER)[21] <- "LJPYCHF_ROB1"
colnames(g_COIRF_ROB1_IMP_LVIX_RESP_LER)[24] <- "LGBPCHF_ROB1"

g1_COIRF_ROB1_IMP_LVIX_RESP_LER <-
  ggplot(g_COIRF_ROB1_IMP_LVIX_RESP_LER, aes(x = Steps)) + 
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
  geom_line(aes(y = Upper_3_USD, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LUSDCHF_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_USD, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_EUR, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LEURCHF_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_EUR, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_JPY, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LJPYCHF_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_JPY, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_GBP, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LGBPCHF_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_GBP, color = "black"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_USD, ymax = Upper_3_USD), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_EUR, ymax = Upper_3_EUR), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_JPY, ymax = Upper_3_JPY), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_GBP, ymax = Upper_3_GBP), fill = "black", alpha = 1/30) +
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
                                 "USD_ROB1", "USD_ROB1", "USD_ROB1", "EUR_ROB1", "EUR_ROB1", "EUR_ROB1",
                                 "JPY_ROB1", "JPY_ROB1", "JPY_ROB1", "GBP_ROB1", "GBP_ROB1", "GBP_ROB1")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10", size = 15),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 15)) + 
  ggtitle(expression(paste("Exchange rate (", italic("ER"[i]), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# RESPONSE LFSM ####

g_COIRF_ROB1_IMP_LVIX_RESP_LFSM <- cbind(dplyr::select(COIRF_USD_IMP_LVIX, Steps, Upper_5_USD, LSMUSD_USD, Lower_5_USD),
                                         dplyr::select(COIRF_EUR_IMP_LVIX, Upper_5_EUR, LSMEUR_EUR, Lower_5_EUR),
                                         dplyr::select(COIRF_JPY_IMP_LVIX, Upper_5_JPY, LSMJPY_JPY, Lower_5_JPY),
                                         dplyr::select(COIRF_GBP_IMP_LVIX, Upper_5_GBP, LSMGBP_GBP, Lower_5_GBP),
                                         dplyr::select(COIRF_ROB1_USD_IMP_LVIX, Upper_4_USD, LSMUSD_USD, Lower_4_USD),
                                         dplyr::select(COIRF_ROB1_EUR_IMP_LVIX, Upper_4_EUR, LSMEUR_EUR, Lower_4_EUR),
                                         dplyr::select(COIRF_ROB1_JPY_IMP_LVIX, Upper_4_JPY, LSMJPY_JPY, Lower_4_JPY),
                                         dplyr::select(COIRF_ROB1_GBP_IMP_LVIX, Upper_4_GBP, LSMGBP_GBP, Lower_4_GBP))

colnames(g_COIRF_ROB1_IMP_LVIX_RESP_LFSM)[15] <- "LSMUSD_USD_ROB1"
colnames(g_COIRF_ROB1_IMP_LVIX_RESP_LFSM)[18] <- "LSMEUR_EUR_ROB1"
colnames(g_COIRF_ROB1_IMP_LVIX_RESP_LFSM)[21] <- "LSMJPY_JPY_ROB1"
colnames(g_COIRF_ROB1_IMP_LVIX_RESP_LFSM)[24] <- "LSMGBP_GBP_ROB1"

g1_COIRF_ROB1_IMP_LVIX_RESP_LFSM <-
  ggplot(g_COIRF_ROB1_IMP_LVIX_RESP_LFSM, aes(x = Steps)) + 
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
  geom_line(aes(y = Upper_4_USD, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSMUSD_USD_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_4_USD, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_4_EUR, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSMEUR_EUR_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_4_EUR, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_4_JPY, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSMJPY_JPY_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_4_JPY, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_4_GBP, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSMGBP_GBP_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_4_GBP, color = "black"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_4_USD, ymax = Upper_4_USD), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_4_EUR, ymax = Upper_4_EUR), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_4_JPY, ymax = Upper_4_JPY), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_4_GBP, ymax = Upper_4_GBP), fill = "black", alpha = 1/30) +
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
                                 "USD_ROB1", "USD_ROB1", "USD_ROB1", "EUR_ROB1", "EUR_ROB1", "EUR_ROB1",
                                 "JPY_ROB1", "JPY_ROB1", "JPY_ROB1", "GBP_ROB1", "GBP_ROB1", "GBP_ROB1")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10", size = 15),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 15)) + 
  ggtitle(expression(paste("Foreign stock market (", italic("FSM"[i]), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# RESPONSE LSM ####

g_COIRF_ROB1_IMP_LVIX_RESP_LSM <- cbind(dplyr::select(COIRF_USD_IMP_LVIX, Steps, Upper_6_USD, LSM_USD, Lower_6_USD),
                                        dplyr::select(COIRF_EUR_IMP_LVIX, Upper_6_EUR, LSM_EUR, Lower_6_EUR),
                                        dplyr::select(COIRF_JPY_IMP_LVIX, Upper_6_JPY, LSM_JPY, Lower_6_JPY),
                                        dplyr::select(COIRF_GBP_IMP_LVIX, Upper_6_GBP, LSM_GBP, Lower_6_GBP),
                                        dplyr::select(COIRF_ROB1_USD_IMP_LVIX, Upper_5_USD, LSM_USD, Lower_5_USD),
                                        dplyr::select(COIRF_ROB1_EUR_IMP_LVIX, Upper_5_EUR, LSM_EUR, Lower_5_EUR),
                                        dplyr::select(COIRF_ROB1_JPY_IMP_LVIX, Upper_5_JPY, LSM_JPY, Lower_5_JPY),
                                        dplyr::select(COIRF_ROB1_GBP_IMP_LVIX, Upper_5_GBP, LSM_GBP, Lower_5_GBP))

colnames(g_COIRF_ROB1_IMP_LVIX_RESP_LSM)[15] <- "LSM_USD_ROB1"
colnames(g_COIRF_ROB1_IMP_LVIX_RESP_LSM)[18] <- "LSM_EUR_ROB1"
colnames(g_COIRF_ROB1_IMP_LVIX_RESP_LSM)[21] <- "LSM_JPY_ROB1"
colnames(g_COIRF_ROB1_IMP_LVIX_RESP_LSM)[24] <- "LSM_GBP_ROB1"
colnames(g_COIRF_ROB1_IMP_LVIX_RESP_LSM)[14] <- "Upper_5_USD_ROB1"
colnames(g_COIRF_ROB1_IMP_LVIX_RESP_LSM)[16] <- "Lower_5_USD_ROB1"
colnames(g_COIRF_ROB1_IMP_LVIX_RESP_LSM)[17] <- "Upper_5_EUR_ROB1"
colnames(g_COIRF_ROB1_IMP_LVIX_RESP_LSM)[19] <- "Lower_5_EUR_ROB1"
colnames(g_COIRF_ROB1_IMP_LVIX_RESP_LSM)[20] <- "Upper_5_JPY_ROB1"
colnames(g_COIRF_ROB1_IMP_LVIX_RESP_LSM)[22] <- "Lower_5_JPY_ROB1"
colnames(g_COIRF_ROB1_IMP_LVIX_RESP_LSM)[23] <- "Upper_5_GBP_ROB1"
colnames(g_COIRF_ROB1_IMP_LVIX_RESP_LSM)[25] <- "Lower_5_GBP_ROB1"

g1_COIRF_ROB1_IMP_LVIX_RESP_LSM <-
  ggplot(g_COIRF_ROB1_IMP_LVIX_RESP_LSM, aes(x = Steps)) + 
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
  geom_line(aes(y = Upper_5_USD_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSM_USD_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_5_USD_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_5_EUR_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSM_EUR_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_5_EUR_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_5_JPY_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSM_JPY_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_5_JPY_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_5_GBP_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSM_GBP_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_5_GBP_ROB1, color = "black"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_5_USD_ROB1, ymax = Upper_5_USD_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_5_EUR_ROB1, ymax = Upper_5_EUR_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_5_JPY_ROB1, ymax = Upper_5_JPY_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_5_GBP_ROB1, ymax = Upper_5_GBP_ROB1), fill = "black", alpha = 1/30) +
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
                                 "USD_ROB1", "USD_ROB1", "USD_ROB1", "EUR_ROB1", "EUR_ROB1", "EUR_ROB1",
                                 "JPY_ROB1", "JPY_ROB1", "JPY_ROB1", "GBP_ROB1", "GBP_ROB1", "GBP_ROB1")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10", size = 15),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 15)) + 
  ggtitle(expression(paste("Swiss stock market (", italic("SM"), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# EXTRACT LEGEND ####

gCOIRF_ROB1_LVIX_legend <- 
  ggplot(g_COIRF_ROB1_IMP_LVIX_RESP_LSM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_6_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LSM_USD, color = "black"), size = 1) +
  scale_colour_manual("", values = c("red", "black"),
                      breaks = c("red", "black"),
                      labels = c(expression(paste("With ", italic("CT"))), 
                                 expression(paste("Without ", italic("CT"))))) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  theme(text = element_text(family = "LM Roman 10", size = 15),
        legend.position = "bottom", legend.direction = "horizontal",
        legend.background = element_blank(),
        legend.margin = margin(t = 0, unit='cm'),
        panel.grid.minor = element_blank(),
        axis.title = element_blank(),
        legend.text = element_text(size = 15),
        plot.title = element_text(hjust = 0.5, size = 15)) + 
  ggtitle(expression(paste("Foreign stock market (", italic("FSM"[i]), ")")))

gCOIRF_ROB1_LVIX_legend <- get_legend(gCOIRF_ROB1_LVIX_legend)

# MERGE PLOTS ####

gCOIRF_ROB1_LVIX_temp1 <- plot_grid(g1_COIRF_ROB1_IMP_LVIX_RESP_IRD, g1_COIRF_ROB1_IMP_LVIX_RESP_LER, ncol = 2, align = "hv")
gCOIRF_ROB1_LVIX_temp2 <- plot_grid(g1_COIRF_ROB1_IMP_LVIX_RESP_LFSM, g1_COIRF_ROB1_IMP_LVIX_RESP_LSM, ncol = 2, align = "hv")
gCOIRF_ROB1_LVIX_NL <- plot_grid(gCOIRF_ROB1_LVIX_temp1, gCOIRF_ROB1_LVIX_temp2, ncol = 1)
gCOIRF_ROB1_LVIX <- plot_grid(gCOIRF_ROB1_LVIX_NL, gCOIRF_ROB1_LVIX_legend, ncol = 1, rel_heights = c(1, 0.05))
title <- ggdraw() + draw_label(substitute(paste(bold("Impulse = "), italic("VIX"))), size = 15, 
                               fontfamily = "LM Roman 10", x = 0.53)
gCOIRF_ROB1_LVIX <- plot_grid(title, gCOIRF_ROB1_LVIX, ncol = 1, rel_heights = c(0.05, 1))
gCOIRF_ROB1_LVIX_NL <- plot_grid(title, gCOIRF_ROB1_LVIX_NL, ncol = 1, rel_heights = c(0.05, 1))
print(gCOIRF_ROB1_LVIX)
ggsave(filename = "gCOIRF_ROB1_LVIX.png", gCOIRF_ROB1_LVIX,
       width = 10, height = 5, dpi = 600, units = "in", device='png')

gCOIRF_ROB1_LVIX_GL <- plot_grid(g1_COIRF_ROB1_IMP_LVIX_RESP_IRD, g1_COIRF_ROB1_IMP_LVIX_RESP_LER, 
                                g1_COIRF_ROB1_IMP_LVIX_RESP_LFSM, g1_COIRF_ROB1_IMP_LVIX_RESP_LSM,
                                ncol = 1, align = "hv")
gCOIRF_ROB1_LVIX_GL_NL <- gCOIRF_ROB1_LVIX_GL
gCOIRF_ROB1_LVIX_GL <- plot_grid(gCOIRF_ROB1_LVIX_GL, gCOIRF_ROB1_LVIX_legend, ncol = 1, rel_heights = c(1, 0.05))
gCOIRF_ROB1_LVIX_GL <- plot_grid(title, gCOIRF_ROB1_LVIX_GL, ncol = 1, rel_heights = c(0.05, 1))
gCOIRF_ROB1_LVIX_GL_NL <- plot_grid(title, gCOIRF_ROB1_LVIX_GL_NL, ncol = 1, rel_heights = c(0.05, 1))
print(gCOIRF_ROB1_LVIX_GL)
ggsave(filename = "gCOIRF_ROB1_LVIX_GL.png", gCOIRF_ROB1_LVIX_GL,
       width = 5, height = 10, dpi = 600, units = "in", device='png')

## IMPULSE LER ####
## WITH AND WITHOUT LCTR ####
# RESPONSE IRD ####

g_COIRF_ROB1_IMP_LER_RESP_IRD <- cbind(dplyr::select(COIRF_USD_IMP_LUSDCHF, Steps, Upper_1_USD, IRDUSDSPOT, Lower_1_USD),
                                        dplyr::select(COIRF_EUR_IMP_LEURCHF, Upper_1_EUR, IRDEURSPOT, Lower_1_EUR),
                                        dplyr::select(COIRF_JPY_IMP_LJPYCHF, Upper_1_JPY, IRDJPYSPOT, Lower_1_JPY),
                                        dplyr::select(COIRF_GBP_IMP_LGBPCHF, Upper_1_GBP, IRDGBPSPOT, Lower_1_GBP),
                                        dplyr::select(COIRF_ROB1_USD_IMP_LUSDCHF, Upper_1_USD, IRDUSDSPOT, Lower_1_USD),
                                        dplyr::select(COIRF_ROB1_EUR_IMP_LEURCHF, Upper_1_EUR, IRDEURSPOT, Lower_1_EUR),
                                        dplyr::select(COIRF_ROB1_JPY_IMP_LJPYCHF, Upper_1_JPY, IRDJPYSPOT, Lower_1_JPY),
                                        dplyr::select(COIRF_ROB1_GBP_IMP_LGBPCHF, Upper_1_GBP, IRDGBPSPOT, Lower_1_GBP))

colnames(g_COIRF_ROB1_IMP_LER_RESP_IRD)[15] <- "IRDUSDSPOT_ROB1"
colnames(g_COIRF_ROB1_IMP_LER_RESP_IRD)[18] <- "IRDEURSPOT_ROB1"
colnames(g_COIRF_ROB1_IMP_LER_RESP_IRD)[21] <- "IRDJPYSPOT_ROB1"
colnames(g_COIRF_ROB1_IMP_LER_RESP_IRD)[24] <- "IRDGBPSPOT_ROB1"
colnames(g_COIRF_ROB1_IMP_LER_RESP_IRD)[14] <- "Upper_1_USD_ROB1"
colnames(g_COIRF_ROB1_IMP_LER_RESP_IRD)[16] <- "Lower_1_USD_ROB1"
colnames(g_COIRF_ROB1_IMP_LER_RESP_IRD)[17] <- "Upper_1_EUR_ROB1"
colnames(g_COIRF_ROB1_IMP_LER_RESP_IRD)[19] <- "Lower_1_EUR_ROB1"
colnames(g_COIRF_ROB1_IMP_LER_RESP_IRD)[20] <- "Upper_1_JPY_ROB1"
colnames(g_COIRF_ROB1_IMP_LER_RESP_IRD)[22] <- "Lower_1_JPY_ROB1"
colnames(g_COIRF_ROB1_IMP_LER_RESP_IRD)[23] <- "Upper_1_GBP_ROB1"
colnames(g_COIRF_ROB1_IMP_LER_RESP_IRD)[25] <- "Lower_1_GBP_ROB1"

g1_COIRF_ROB1_IMP_LER_RESP_IRD <-
  ggplot(g_COIRF_ROB1_IMP_LER_RESP_IRD, aes(x = Steps)) + 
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
  geom_line(aes(y = Upper_1_USD_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = IRDUSDSPOT_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_1_USD_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_1_EUR_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = IRDEURSPOT_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_1_EUR_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_1_JPY_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = IRDJPYSPOT_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_1_JPY_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_1_GBP_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = IRDGBPSPOT_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_1_GBP_ROB1, color = "black"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_1_USD_ROB1, ymax = Upper_1_USD_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_1_EUR_ROB1, ymax = Upper_1_EUR_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_1_JPY_ROB1, ymax = Upper_1_JPY_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_1_GBP_ROB1, ymax = Upper_1_GBP_ROB1), fill = "black", alpha = 1/30) +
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
                                 "USD_ROB1", "USD_ROB1", "USD_ROB1", "EUR_ROB1", "EUR_ROB1", "EUR_ROB1",
                                 "JPY_ROB1", "JPY_ROB1", "JPY_ROB1", "GBP_ROB1", "GBP_ROB1", "GBP_ROB1")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10", size = 15),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 15)) + 
  ggtitle(expression(paste("Interest rate differential (", italic("IRD"[i]), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# RESPONSE LVIX ####

g_COIRF_ROB1_IMP_LER_RESP_LVIX <- cbind(dplyr::select(COIRF_USD_IMP_LUSDCHF, Steps, Upper_2_USD, LVIX_USD, Lower_2_USD),
                                        dplyr::select(COIRF_EUR_IMP_LEURCHF, Upper_2_EUR, LVIX_EUR, Lower_2_EUR),
                                        dplyr::select(COIRF_JPY_IMP_LJPYCHF, Upper_2_JPY, LVIX_JPY, Lower_2_JPY),
                                        dplyr::select(COIRF_GBP_IMP_LGBPCHF, Upper_2_GBP, LVIX_GBP, Lower_2_GBP),
                                        dplyr::select(COIRF_ROB1_USD_IMP_LUSDCHF, Upper_2_USD, LVIX_USD, Lower_2_USD),
                                        dplyr::select(COIRF_ROB1_EUR_IMP_LEURCHF, Upper_2_EUR, LVIX_EUR, Lower_2_EUR),
                                        dplyr::select(COIRF_ROB1_JPY_IMP_LJPYCHF, Upper_2_JPY, LVIX_JPY, Lower_2_JPY),
                                        dplyr::select(COIRF_ROB1_GBP_IMP_LGBPCHF, Upper_2_GBP, LVIX_GBP, Lower_2_GBP))

colnames(g_COIRF_ROB1_IMP_LER_RESP_LVIX)[15] <- "LVIX_USD_ROB1"
colnames(g_COIRF_ROB1_IMP_LER_RESP_LVIX)[18] <- "LVIX_EUR_ROB1"
colnames(g_COIRF_ROB1_IMP_LER_RESP_LVIX)[21] <- "LVIX_JPY_ROB1"
colnames(g_COIRF_ROB1_IMP_LER_RESP_LVIX)[24] <- "LVIX_GBP_ROB1"
colnames(g_COIRF_ROB1_IMP_LER_RESP_LVIX)[14] <- "Upper_2_USD_ROB1"
colnames(g_COIRF_ROB1_IMP_LER_RESP_LVIX)[16] <- "Lower_2_USD_ROB1"
colnames(g_COIRF_ROB1_IMP_LER_RESP_LVIX)[17] <- "Upper_2_EUR_ROB1"
colnames(g_COIRF_ROB1_IMP_LER_RESP_LVIX)[19] <- "Lower_2_EUR_ROB1"
colnames(g_COIRF_ROB1_IMP_LER_RESP_LVIX)[20] <- "Upper_2_JPY_ROB1"
colnames(g_COIRF_ROB1_IMP_LER_RESP_LVIX)[22] <- "Lower_2_JPY_ROB1"
colnames(g_COIRF_ROB1_IMP_LER_RESP_LVIX)[23] <- "Upper_2_GBP_ROB1"
colnames(g_COIRF_ROB1_IMP_LER_RESP_LVIX)[25] <- "Lower_2_GBP_ROB1"

g1_COIRF_ROB1_IMP_LER_RESP_LVIX <-
  ggplot(g_COIRF_ROB1_IMP_LER_RESP_LVIX, aes(x = Steps)) + 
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
  geom_line(aes(y = Upper_2_USD_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LVIX_USD_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_2_USD_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_2_EUR_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LVIX_EUR_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_2_EUR_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_2_JPY_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LVIX_JPY_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_2_JPY_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_2_GBP_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LVIX_GBP_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_2_GBP_ROB1, color = "black"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_2_USD_ROB1, ymax = Upper_2_USD_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_2_EUR_ROB1, ymax = Upper_2_EUR_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_2_JPY_ROB1, ymax = Upper_2_JPY_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_2_GBP_ROB1, ymax = Upper_2_GBP_ROB1), fill = "black", alpha = 1/30) +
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
                                 "USD_ROB1", "USD_ROB1", "USD_ROB1", "EUR_ROB1", "EUR_ROB1", "EUR_ROB1",
                                 "JPY_ROB1", "JPY_ROB1", "JPY_ROB1", "GBP_ROB1", "GBP_ROB1", "GBP_ROB1")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10", size = 15),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 15)) + 
  ggtitle(expression(paste("Market sentiment (", italic("VIX"), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# RESPONSE LFSM ####

g_COIRF_ROB1_IMP_LER_RESP_LFSM <- cbind(dplyr::select(COIRF_USD_IMP_LUSDCHF, Steps, Upper_5_USD, LSMUSD_USD, Lower_5_USD),
                                        dplyr::select(COIRF_EUR_IMP_LEURCHF, Upper_5_EUR, LSMEUR_EUR, Lower_5_EUR),
                                        dplyr::select(COIRF_JPY_IMP_LJPYCHF, Upper_5_JPY, LSMJPY_JPY, Lower_5_JPY),
                                        dplyr::select(COIRF_GBP_IMP_LGBPCHF, Upper_5_GBP, LSMGBP_GBP, Lower_5_GBP),
                                        dplyr::select(COIRF_ROB1_USD_IMP_LUSDCHF, Upper_4_USD, LSMUSD_USD, Lower_4_USD),
                                        dplyr::select(COIRF_ROB1_EUR_IMP_LEURCHF, Upper_4_EUR, LSMEUR_EUR, Lower_4_EUR),
                                        dplyr::select(COIRF_ROB1_JPY_IMP_LJPYCHF, Upper_4_JPY, LSMJPY_JPY, Lower_4_JPY),
                                        dplyr::select(COIRF_ROB1_GBP_IMP_LGBPCHF, Upper_4_GBP, LSMGBP_GBP, Lower_4_GBP))

colnames(g_COIRF_ROB1_IMP_LER_RESP_LFSM)[15] <- "LSMUSD_USD_ROB1"
colnames(g_COIRF_ROB1_IMP_LER_RESP_LFSM)[18] <- "LSMEUR_EUR_ROB1"
colnames(g_COIRF_ROB1_IMP_LER_RESP_LFSM)[21] <- "LSMJPY_JPY_ROB1"
colnames(g_COIRF_ROB1_IMP_LER_RESP_LFSM)[24] <- "LSMGBP_GBP_ROB1"

g1_COIRF_ROB1_IMP_LER_RESP_LFSM <-
  ggplot(g_COIRF_ROB1_IMP_LER_RESP_LFSM, aes(x = Steps)) + 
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
  geom_line(aes(y = Upper_4_USD, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSMUSD_USD_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_4_USD, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_4_EUR, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSMEUR_EUR_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_4_EUR, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_4_JPY, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSMJPY_JPY_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_4_JPY, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_4_GBP, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSMGBP_GBP_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_4_GBP, color = "black"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_4_USD, ymax = Upper_4_USD), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_4_EUR, ymax = Upper_4_EUR), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_4_JPY, ymax = Upper_4_JPY), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_4_GBP, ymax = Upper_4_GBP), fill = "black", alpha = 1/30) +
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
                                 "USD_ROB1", "USD_ROB1", "USD_ROB1", "EUR_ROB1", "EUR_ROB1", "EUR_ROB1",
                                 "JPY_ROB1", "JPY_ROB1", "JPY_ROB1", "GBP_ROB1", "GBP_ROB1", "GBP_ROB1")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10", size = 15),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 15)) + 
  ggtitle(expression(paste("Foreign stock market (", italic("FSM"[i]), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# RESPONSE LSM ####

g_COIRF_ROB1_IMP_LER_RESP_LSM <- cbind(dplyr::select(COIRF_USD_IMP_LUSDCHF, Steps, Upper_6_USD, LSM_USD, Lower_6_USD),
                                       dplyr::select(COIRF_EUR_IMP_LEURCHF, Upper_6_EUR, LSM_EUR, Lower_6_EUR),
                                       dplyr::select(COIRF_JPY_IMP_LJPYCHF, Upper_6_JPY, LSM_JPY, Lower_6_JPY),
                                       dplyr::select(COIRF_GBP_IMP_LGBPCHF, Upper_6_GBP, LSM_GBP, Lower_6_GBP),
                                       dplyr::select(COIRF_ROB1_USD_IMP_LUSDCHF, Upper_5_USD, LSM_USD, Lower_5_USD),
                                       dplyr::select(COIRF_ROB1_EUR_IMP_LEURCHF, Upper_5_EUR, LSM_EUR, Lower_5_EUR),
                                       dplyr::select(COIRF_ROB1_JPY_IMP_LJPYCHF, Upper_5_JPY, LSM_JPY, Lower_5_JPY),
                                       dplyr::select(COIRF_ROB1_GBP_IMP_LGBPCHF, Upper_5_GBP, LSM_GBP, Lower_5_GBP))

colnames(g_COIRF_ROB1_IMP_LER_RESP_LSM)[15] <- "LSM_USD_ROB1"
colnames(g_COIRF_ROB1_IMP_LER_RESP_LSM)[18] <- "LSM_EUR_ROB1"
colnames(g_COIRF_ROB1_IMP_LER_RESP_LSM)[21] <- "LSM_JPY_ROB1"
colnames(g_COIRF_ROB1_IMP_LER_RESP_LSM)[24] <- "LSM_GBP_ROB1"
colnames(g_COIRF_ROB1_IMP_LER_RESP_LSM)[14] <- "Upper_5_USD_ROB1"
colnames(g_COIRF_ROB1_IMP_LER_RESP_LSM)[16] <- "Lower_5_USD_ROB1"
colnames(g_COIRF_ROB1_IMP_LER_RESP_LSM)[17] <- "Upper_5_EUR_ROB1"
colnames(g_COIRF_ROB1_IMP_LER_RESP_LSM)[19] <- "Lower_5_EUR_ROB1"
colnames(g_COIRF_ROB1_IMP_LER_RESP_LSM)[20] <- "Upper_5_JPY_ROB1"
colnames(g_COIRF_ROB1_IMP_LER_RESP_LSM)[22] <- "Lower_5_JPY_ROB1"
colnames(g_COIRF_ROB1_IMP_LER_RESP_LSM)[23] <- "Upper_5_GBP_ROB1"
colnames(g_COIRF_ROB1_IMP_LER_RESP_LSM)[25] <- "Lower_5_GBP_ROB1"

g1_COIRF_ROB1_IMP_LER_RESP_LSM <-
  ggplot(g_COIRF_ROB1_IMP_LER_RESP_LSM, aes(x = Steps)) + 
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
  geom_line(aes(y = Upper_5_USD_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSM_USD_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_5_USD_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_5_EUR_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSM_EUR_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_5_EUR_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_5_JPY_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSM_JPY_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_5_JPY_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_5_GBP_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSM_GBP_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_5_GBP_ROB1, color = "black"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_5_USD_ROB1, ymax = Upper_5_USD_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_5_EUR_ROB1, ymax = Upper_5_EUR_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_5_JPY_ROB1, ymax = Upper_5_JPY_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_5_GBP_ROB1, ymax = Upper_5_GBP_ROB1), fill = "black", alpha = 1/30) +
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
                                 "USD_ROB1", "USD_ROB1", "USD_ROB1", "EUR_ROB1", "EUR_ROB1", "EUR_ROB1",
                                 "JPY_ROB1", "JPY_ROB1", "JPY_ROB1", "GBP_ROB1", "GBP_ROB1", "GBP_ROB1")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10", size = 15),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 15)) + 
  ggtitle(expression(paste("Swiss stock market (", italic("SM"), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# EXTRACT LEGEND ####

gCOIRF_ROB1_LER_legend <- 
  ggplot(g_COIRF_ROB1_IMP_LER_RESP_LSM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_6_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LSM_USD, color = "black"), size = 1) +
  scale_colour_manual("", values = c("red", "black"),
                      breaks = c("red", "black"),
                      labels = c(expression(paste("With ", italic("CT"))), 
                                 expression(paste("Without ", italic("CT"))))) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  theme(text = element_text(family = "LM Roman 10", size = 15),
        legend.position = "bottom", legend.direction = "horizontal",
        legend.background = element_blank(),
        legend.margin = margin(t = 0, unit='cm'),
        panel.grid.minor = element_blank(),
        axis.title = element_blank(),
        legend.text = element_text(size = 15),
        plot.title = element_text(hjust = 0.5, size = 15)) + 
  ggtitle(expression(paste("Foreign stock market (", italic("FSM"[i]), ")")))

gCOIRF_ROB1_LER_legend <- get_legend(gCOIRF_ROB1_LER_legend)

# MERGE PLOTS ####

gCOIRF_ROB1_LER_temp1 <- plot_grid(g1_COIRF_ROB1_IMP_LER_RESP_IRD, g1_COIRF_ROB1_IMP_LER_RESP_LVIX, ncol = 2, align = "hv")
gCOIRF_ROB1_LER_temp2 <- plot_grid(g1_COIRF_ROB1_IMP_LER_RESP_LFSM, g1_COIRF_ROB1_IMP_LER_RESP_LSM, ncol = 2, align = "hv")
gCOIRF_ROB1_LER_NL <- plot_grid(gCOIRF_ROB1_LER_temp1, gCOIRF_ROB1_LER_temp2, ncol = 1)
gCOIRF_ROB1_LER <- plot_grid(gCOIRF_ROB1_LER_NL, gCOIRF_ROB1_LER_legend, ncol = 1, rel_heights = c(1, 0.05))
title <- ggdraw() + draw_label(substitute(paste(bold("Impulse = "), italic("ER"[i]))), size = 15, 
                               fontfamily = "LM Roman 10", x = 0.51)
gCOIRF_ROB1_LER <- plot_grid(title, gCOIRF_ROB1_LER, ncol = 1, rel_heights = c(0.05, 1))
gCOIRF_ROB1_LER_NL <- plot_grid(title, gCOIRF_ROB1_LER_NL, ncol = 1, rel_heights = c(0.05, 1))
print(gCOIRF_ROB1_LER)
ggsave(filename = "gCOIRF_ROB1_LER.png", gCOIRF_ROB1_LER,
       width = 10, height = 5, dpi = 600, units = "in", device='png')

gCOIRF_ROB1_LER_GL <- plot_grid(g1_COIRF_ROB1_IMP_LER_RESP_IRD, g1_COIRF_ROB1_IMP_LER_RESP_LVIX, 
                                g1_COIRF_ROB1_IMP_LER_RESP_LFSM, g1_COIRF_ROB1_IMP_LER_RESP_LSM,
                                ncol = 1, align = "hv")
gCOIRF_ROB1_LER_GL_NL <- gCOIRF_ROB1_LER_GL
gCOIRF_ROB1_LER_GL <- plot_grid(gCOIRF_ROB1_LER_GL, gCOIRF_ROB1_LER_legend, ncol = 1, rel_heights = c(1, 0.05))
gCOIRF_ROB1_LER_GL <- plot_grid(title, gCOIRF_ROB1_LER_GL, ncol = 1, rel_heights = c(0.05, 1))
gCOIRF_ROB1_LER_GL_NL <- plot_grid(title, gCOIRF_ROB1_LER_GL_NL, ncol = 1, rel_heights = c(0.05, 1))
print(gCOIRF_ROB1_LER_GL)
ggsave(filename = "gCOIRF_ROB1_LER_GL.png", gCOIRF_ROB1_LER_GL,
       width = 5, height = 10, dpi = 600, units = "in", device='png')

## IMPULSE LFSM ####
## WITH AND WITHOUT LCTR ####
# RESPONSE IRD ####

g_COIRF_ROB1_IMP_LFSM_RESP_IRD <- cbind(dplyr::select(COIRF_USD_IMP_LSMUSD, Steps, Upper_1_USD, IRDUSDSPOT, Lower_1_USD),
                                        dplyr::select(COIRF_EUR_IMP_LSMEUR, Upper_1_EUR, IRDEURSPOT, Lower_1_EUR),
                                        dplyr::select(COIRF_JPY_IMP_LSMJPY, Upper_1_JPY, IRDJPYSPOT, Lower_1_JPY),
                                        dplyr::select(COIRF_GBP_IMP_LSMGBP, Upper_1_GBP, IRDGBPSPOT, Lower_1_GBP),
                                        dplyr::select(COIRF_ROB1_USD_IMP_LSMUSD, Upper_1_USD, IRDUSDSPOT, Lower_1_USD),
                                        dplyr::select(COIRF_ROB1_EUR_IMP_LSMEUR, Upper_1_EUR, IRDEURSPOT, Lower_1_EUR),
                                        dplyr::select(COIRF_ROB1_JPY_IMP_LSMJPY, Upper_1_JPY, IRDJPYSPOT, Lower_1_JPY),
                                        dplyr::select(COIRF_ROB1_GBP_IMP_LSMGBP, Upper_1_GBP, IRDGBPSPOT, Lower_1_GBP))

colnames(g_COIRF_ROB1_IMP_LFSM_RESP_IRD)[15] <- "IRDUSDSPOT_ROB1"
colnames(g_COIRF_ROB1_IMP_LFSM_RESP_IRD)[18] <- "IRDEURSPOT_ROB1"
colnames(g_COIRF_ROB1_IMP_LFSM_RESP_IRD)[21] <- "IRDJPYSPOT_ROB1"
colnames(g_COIRF_ROB1_IMP_LFSM_RESP_IRD)[24] <- "IRDGBPSPOT_ROB1"
colnames(g_COIRF_ROB1_IMP_LFSM_RESP_IRD)[14] <- "Upper_1_USD_ROB1"
colnames(g_COIRF_ROB1_IMP_LFSM_RESP_IRD)[16] <- "Lower_1_USD_ROB1"
colnames(g_COIRF_ROB1_IMP_LFSM_RESP_IRD)[17] <- "Upper_1_EUR_ROB1"
colnames(g_COIRF_ROB1_IMP_LFSM_RESP_IRD)[19] <- "Lower_1_EUR_ROB1"
colnames(g_COIRF_ROB1_IMP_LFSM_RESP_IRD)[20] <- "Upper_1_JPY_ROB1"
colnames(g_COIRF_ROB1_IMP_LFSM_RESP_IRD)[22] <- "Lower_1_JPY_ROB1"
colnames(g_COIRF_ROB1_IMP_LFSM_RESP_IRD)[23] <- "Upper_1_GBP_ROB1"
colnames(g_COIRF_ROB1_IMP_LFSM_RESP_IRD)[25] <- "Lower_1_GBP_ROB1"

g1_COIRF_ROB1_IMP_LFSM_RESP_IRD <-
  ggplot(g_COIRF_ROB1_IMP_LFSM_RESP_IRD, aes(x = Steps)) + 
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
  geom_line(aes(y = Upper_1_USD_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = IRDUSDSPOT_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_1_USD_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_1_EUR_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = IRDEURSPOT_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_1_EUR_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_1_JPY_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = IRDJPYSPOT_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_1_JPY_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_1_GBP_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = IRDGBPSPOT_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_1_GBP_ROB1, color = "black"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_1_USD_ROB1, ymax = Upper_1_USD_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_1_EUR_ROB1, ymax = Upper_1_EUR_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_1_JPY_ROB1, ymax = Upper_1_JPY_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_1_GBP_ROB1, ymax = Upper_1_GBP_ROB1), fill = "black", alpha = 1/30) +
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
                                 "USD_ROB1", "USD_ROB1", "USD_ROB1", "EUR_ROB1", "EUR_ROB1", "EUR_ROB1",
                                 "JPY_ROB1", "JPY_ROB1", "JPY_ROB1", "GBP_ROB1", "GBP_ROB1", "GBP_ROB1")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10", size = 15),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 15)) + 
  ggtitle(expression(paste("Interest rate differential (", italic("IRD"[i]), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# RESPONSE LVIX ####

g_COIRF_ROB1_IMP_LFSM_RESP_LVIX <- cbind(dplyr::select(COIRF_USD_IMP_LSMUSD, Steps, Upper_2_USD, LVIX_USD, Lower_2_USD),
                                        dplyr::select(COIRF_EUR_IMP_LSMEUR, Upper_2_EUR, LVIX_EUR, Lower_2_EUR),
                                        dplyr::select(COIRF_JPY_IMP_LSMJPY, Upper_2_JPY, LVIX_JPY, Lower_2_JPY),
                                        dplyr::select(COIRF_GBP_IMP_LSMGBP, Upper_2_GBP, LVIX_GBP, Lower_2_GBP),
                                        dplyr::select(COIRF_ROB1_USD_IMP_LSMUSD, Upper_2_USD, LVIX_USD, Lower_2_USD),
                                        dplyr::select(COIRF_ROB1_EUR_IMP_LSMEUR, Upper_2_EUR, LVIX_EUR, Lower_2_EUR),
                                        dplyr::select(COIRF_ROB1_JPY_IMP_LSMJPY, Upper_2_JPY, LVIX_JPY, Lower_2_JPY),
                                        dplyr::select(COIRF_ROB1_GBP_IMP_LSMGBP, Upper_2_GBP, LVIX_GBP, Lower_2_GBP))

colnames(g_COIRF_ROB1_IMP_LFSM_RESP_LVIX)[15] <- "LVIX_USD_ROB1"
colnames(g_COIRF_ROB1_IMP_LFSM_RESP_LVIX)[18] <- "LVIX_EUR_ROB1"
colnames(g_COIRF_ROB1_IMP_LFSM_RESP_LVIX)[21] <- "LVIX_JPY_ROB1"
colnames(g_COIRF_ROB1_IMP_LFSM_RESP_LVIX)[24] <- "LVIX_GBP_ROB1"
colnames(g_COIRF_ROB1_IMP_LFSM_RESP_LVIX)[14] <- "Upper_2_USD_ROB1"
colnames(g_COIRF_ROB1_IMP_LFSM_RESP_LVIX)[16] <- "Lower_2_USD_ROB1"
colnames(g_COIRF_ROB1_IMP_LFSM_RESP_LVIX)[17] <- "Upper_2_EUR_ROB1"
colnames(g_COIRF_ROB1_IMP_LFSM_RESP_LVIX)[19] <- "Lower_2_EUR_ROB1"
colnames(g_COIRF_ROB1_IMP_LFSM_RESP_LVIX)[20] <- "Upper_2_JPY_ROB1"
colnames(g_COIRF_ROB1_IMP_LFSM_RESP_LVIX)[22] <- "Lower_2_JPY_ROB1"
colnames(g_COIRF_ROB1_IMP_LFSM_RESP_LVIX)[23] <- "Upper_2_GBP_ROB1"
colnames(g_COIRF_ROB1_IMP_LFSM_RESP_LVIX)[25] <- "Lower_2_GBP_ROB1"

g1_COIRF_ROB1_IMP_LFSM_RESP_LVIX <-
  ggplot(g_COIRF_ROB1_IMP_LFSM_RESP_LVIX, aes(x = Steps)) + 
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
  geom_line(aes(y = Upper_2_USD_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LVIX_USD_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_2_USD_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_2_EUR_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LVIX_EUR_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_2_EUR_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_2_JPY_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LVIX_JPY_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_2_JPY_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_2_GBP_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LVIX_GBP_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_2_GBP_ROB1, color = "black"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_2_USD_ROB1, ymax = Upper_2_USD_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_2_EUR_ROB1, ymax = Upper_2_EUR_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_2_JPY_ROB1, ymax = Upper_2_JPY_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_2_GBP_ROB1, ymax = Upper_2_GBP_ROB1), fill = "black", alpha = 1/30) +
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
                                 "USD_ROB1", "USD_ROB1", "USD_ROB1", "EUR_ROB1", "EUR_ROB1", "EUR_ROB1",
                                 "JPY_ROB1", "JPY_ROB1", "JPY_ROB1", "GBP_ROB1", "GBP_ROB1", "GBP_ROB1")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10", size = 15),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 15)) + 
  ggtitle(expression(paste("Market sentiment (", italic("VIX"), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# RESPONSE LER ####

g_COIRF_ROB1_IMP_LFSM_RESP_LER <- cbind(dplyr::select(COIRF_USD_IMP_LSMUSD, Steps, Upper_4_USD, LUSDCHF, Lower_4_USD),
                                        dplyr::select(COIRF_EUR_IMP_LSMEUR, Upper_4_EUR, LEURCHF, Lower_4_EUR),
                                        dplyr::select(COIRF_JPY_IMP_LSMJPY, Upper_4_JPY, LJPYCHF, Lower_4_JPY),
                                        dplyr::select(COIRF_GBP_IMP_LSMGBP, Upper_4_GBP, LGBPCHF, Lower_4_GBP),
                                        dplyr::select(COIRF_ROB1_USD_IMP_LSMUSD, Upper_3_USD, LUSDCHF, Lower_3_USD),
                                        dplyr::select(COIRF_ROB1_EUR_IMP_LSMEUR, Upper_3_EUR, LEURCHF, Lower_3_EUR),
                                        dplyr::select(COIRF_ROB1_JPY_IMP_LSMJPY, Upper_3_JPY, LJPYCHF, Lower_3_JPY),
                                        dplyr::select(COIRF_ROB1_GBP_IMP_LSMGBP, Upper_3_GBP, LGBPCHF, Lower_3_GBP))

colnames(g_COIRF_ROB1_IMP_LFSM_RESP_LER)[15] <- "LUSDCHF_ROB1"
colnames(g_COIRF_ROB1_IMP_LFSM_RESP_LER)[18] <- "LEURCHF_ROB1"
colnames(g_COIRF_ROB1_IMP_LFSM_RESP_LER)[21] <- "LJPYCHF_ROB1"
colnames(g_COIRF_ROB1_IMP_LFSM_RESP_LER)[24] <- "LGBPCHF_ROB1"

g1_COIRF_ROB1_IMP_LFSM_RESP_LER <-
  ggplot(g_COIRF_ROB1_IMP_LFSM_RESP_LER, aes(x = Steps)) + 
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
  geom_line(aes(y = Upper_3_USD, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LUSDCHF_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_USD, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_EUR, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LEURCHF_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_EUR, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_JPY, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LJPYCHF_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_JPY, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_GBP, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LGBPCHF_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_GBP, color = "black"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_USD, ymax = Upper_3_USD), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_EUR, ymax = Upper_3_EUR), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_JPY, ymax = Upper_3_JPY), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_GBP, ymax = Upper_3_GBP), fill = "black", alpha = 1/30) +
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
                                 "USD_ROB1", "USD_ROB1", "USD_ROB1", "EUR_ROB1", "EUR_ROB1", "EUR_ROB1",
                                 "JPY_ROB1", "JPY_ROB1", "JPY_ROB1", "GBP_ROB1", "GBP_ROB1", "GBP_ROB1")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10", size = 15),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 15)) + 
  ggtitle(expression(paste("Exchange rate (", italic("ER"[i]), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# RESPONSE LSM ####

g_COIRF_ROB1_IMP_LFSM_RESP_LSM <- cbind(dplyr::select(COIRF_USD_IMP_LSMUSD, Steps, Upper_6_USD, LSM_USD, Lower_6_USD),
                                        dplyr::select(COIRF_EUR_IMP_LSMEUR, Upper_6_EUR, LSM_EUR, Lower_6_EUR),
                                        dplyr::select(COIRF_JPY_IMP_LSMJPY, Upper_6_JPY, LSM_JPY, Lower_6_JPY),
                                        dplyr::select(COIRF_GBP_IMP_LSMGBP, Upper_6_GBP, LSM_GBP, Lower_6_GBP),
                                        dplyr::select(COIRF_ROB1_USD_IMP_LSMUSD, Upper_5_USD, LSM_USD, Lower_5_USD),
                                        dplyr::select(COIRF_ROB1_EUR_IMP_LSMEUR, Upper_5_EUR, LSM_EUR, Lower_5_EUR),
                                        dplyr::select(COIRF_ROB1_JPY_IMP_LSMJPY, Upper_5_JPY, LSM_JPY, Lower_5_JPY),
                                        dplyr::select(COIRF_ROB1_GBP_IMP_LSMGBP, Upper_5_GBP, LSM_GBP, Lower_5_GBP))

colnames(g_COIRF_ROB1_IMP_LFSM_RESP_LSM)[15] <- "LSM_USD_ROB1"
colnames(g_COIRF_ROB1_IMP_LFSM_RESP_LSM)[18] <- "LSM_EUR_ROB1"
colnames(g_COIRF_ROB1_IMP_LFSM_RESP_LSM)[21] <- "LSM_JPY_ROB1"
colnames(g_COIRF_ROB1_IMP_LFSM_RESP_LSM)[24] <- "LSM_GBP_ROB1"
colnames(g_COIRF_ROB1_IMP_LFSM_RESP_LSM)[14] <- "Upper_5_USD_ROB1"
colnames(g_COIRF_ROB1_IMP_LFSM_RESP_LSM)[16] <- "Lower_5_USD_ROB1"
colnames(g_COIRF_ROB1_IMP_LFSM_RESP_LSM)[17] <- "Upper_5_EUR_ROB1"
colnames(g_COIRF_ROB1_IMP_LFSM_RESP_LSM)[19] <- "Lower_5_EUR_ROB1"
colnames(g_COIRF_ROB1_IMP_LFSM_RESP_LSM)[20] <- "Upper_5_JPY_ROB1"
colnames(g_COIRF_ROB1_IMP_LFSM_RESP_LSM)[22] <- "Lower_5_JPY_ROB1"
colnames(g_COIRF_ROB1_IMP_LFSM_RESP_LSM)[23] <- "Upper_5_GBP_ROB1"
colnames(g_COIRF_ROB1_IMP_LFSM_RESP_LSM)[25] <- "Lower_5_GBP_ROB1"

g1_COIRF_ROB1_IMP_LFSM_RESP_LSM <-
  ggplot(g_COIRF_ROB1_IMP_LFSM_RESP_LSM, aes(x = Steps)) + 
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
  geom_line(aes(y = Upper_5_USD_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSM_USD_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_5_USD_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_5_EUR_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSM_EUR_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_5_EUR_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_5_JPY_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSM_JPY_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_5_JPY_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_5_GBP_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSM_GBP_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_5_GBP_ROB1, color = "black"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_5_USD_ROB1, ymax = Upper_5_USD_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_5_EUR_ROB1, ymax = Upper_5_EUR_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_5_JPY_ROB1, ymax = Upper_5_JPY_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_5_GBP_ROB1, ymax = Upper_5_GBP_ROB1), fill = "black", alpha = 1/30) +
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
                                 "USD_ROB1", "USD_ROB1", "USD_ROB1", "EUR_ROB1", "EUR_ROB1", "EUR_ROB1",
                                 "JPY_ROB1", "JPY_ROB1", "JPY_ROB1", "GBP_ROB1", "GBP_ROB1", "GBP_ROB1")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10", size = 15),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 15)) + 
  ggtitle(expression(paste("Swiss stock market (", italic("SM"), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# EXTRACT LEGEND ####

gCOIRF_ROB1_LFSM_legend <- 
  ggplot(g_COIRF_ROB1_IMP_LFSM_RESP_LSM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_6_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LSM_USD, color = "black"), size = 1) +
  scale_colour_manual("", values = c("red", "black"),
                      breaks = c("red", "black"),
                      labels = c(expression(paste("With ", italic("CT"))), 
                                 expression(paste("Without ", italic("CT"))))) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  theme(text = element_text(family = "LM Roman 10", size = 15),
        legend.position = "bottom", legend.direction = "horizontal",
        legend.background = element_blank(),
        legend.margin = margin(t = 0, unit='cm'),
        panel.grid.minor = element_blank(),
        axis.title = element_blank(),
        legend.text = element_text(size = 15),
        plot.title = element_text(hjust = 0.5, size = 15)) + 
  ggtitle(expression(paste("Foreign stock market (", italic("FSM"[i]), ")")))

gCOIRF_ROB1_LFSM_legend <- get_legend(gCOIRF_ROB1_LFSM_legend)

# MERGE PLOTS ####

gCOIRF_ROB1_LFSM_temp1 <- plot_grid(g1_COIRF_ROB1_IMP_LFSM_RESP_IRD, g1_COIRF_ROB1_IMP_LFSM_RESP_LVIX, ncol = 2, align = "hv")
gCOIRF_ROB1_LFSM_temp2 <- plot_grid(g1_COIRF_ROB1_IMP_LFSM_RESP_LER, g1_COIRF_ROB1_IMP_LFSM_RESP_LSM, ncol = 2, align = "hv")
gCOIRF_ROB1_LFSM_NL <- plot_grid(gCOIRF_ROB1_LFSM_temp1, gCOIRF_ROB1_LFSM_temp2, ncol = 1)
gCOIRF_ROB1_LFSM <- plot_grid(gCOIRF_ROB1_LFSM_NL, gCOIRF_ROB1_LFSM_legend, ncol = 1, rel_heights = c(1, 0.05))
title <- ggdraw() + draw_label(substitute(paste(bold("Impulse = "), italic("FSM"[i]))), size = 15, 
                               fontfamily = "LM Roman 10", x = 0.53)
gCOIRF_ROB1_LFSM <- plot_grid(title, gCOIRF_ROB1_LFSM, ncol = 1, rel_heights = c(0.05, 1))
gCOIRF_ROB1_LFSM_NL <- plot_grid(title, gCOIRF_ROB1_LFSM_NL, ncol = 1, rel_heights = c(0.05, 1))
print(gCOIRF_ROB1_LFSM)
ggsave(filename = "gCOIRF_ROB1_LFSM.png", gCOIRF_ROB1_LFSM,
       width = 10, height = 5, dpi = 600, units = "in", device='png')

gCOIRF_ROB1_LFSM_GL <- plot_grid(g1_COIRF_ROB1_IMP_LFSM_RESP_IRD, g1_COIRF_ROB1_IMP_LFSM_RESP_LVIX, 
                                g1_COIRF_ROB1_IMP_LFSM_RESP_LER, g1_COIRF_ROB1_IMP_LFSM_RESP_LSM,
                                ncol = 1, align = "hv")
gCOIRF_ROB1_LFSM_GL_NL <- gCOIRF_ROB1_LFSM_GL
gCOIRF_ROB1_LFSM_GL <- plot_grid(gCOIRF_ROB1_LFSM_GL, gCOIRF_ROB1_LFSM_legend, ncol = 1, rel_heights = c(1, 0.05))
gCOIRF_ROB1_LFSM_GL <- plot_grid(title, gCOIRF_ROB1_LFSM_GL, ncol = 1, rel_heights = c(0.05, 1))
gCOIRF_ROB1_LFSM_GL_NL <- plot_grid(title, gCOIRF_ROB1_LFSM_GL_NL, ncol = 1, rel_heights = c(0.05, 1))
print(gCOIRF_ROB1_LFSM_GL)
ggsave(filename = "gCOIRF_ROB1_LFSM_GL.png", gCOIRF_ROB1_LFSM_GL,
       width = 5, height = 10, dpi = 600, units = "in", device='png')

## IMPULSE LSM ####
## WITH AND WITHOUT LCTR ####
# RESPONSE IRD ####

g_COIRF_ROB1_IMP_LSM_RESP_IRD <- cbind(dplyr::select(COIRF_USD_IMP_LSM, Steps, Upper_1_USD, IRDUSDSPOT, Lower_1_USD),
                                        dplyr::select(COIRF_EUR_IMP_LSM, Upper_1_EUR, IRDEURSPOT, Lower_1_EUR),
                                        dplyr::select(COIRF_JPY_IMP_LSM, Upper_1_JPY, IRDJPYSPOT, Lower_1_JPY),
                                        dplyr::select(COIRF_GBP_IMP_LSM, Upper_1_GBP, IRDGBPSPOT, Lower_1_GBP),
                                        dplyr::select(COIRF_ROB1_USD_IMP_LSM, Upper_1_USD, IRDUSDSPOT, Lower_1_USD),
                                        dplyr::select(COIRF_ROB1_EUR_IMP_LSM, Upper_1_EUR, IRDEURSPOT, Lower_1_EUR),
                                        dplyr::select(COIRF_ROB1_JPY_IMP_LSM, Upper_1_JPY, IRDJPYSPOT, Lower_1_JPY),
                                        dplyr::select(COIRF_ROB1_GBP_IMP_LSM, Upper_1_GBP, IRDGBPSPOT, Lower_1_GBP))

colnames(g_COIRF_ROB1_IMP_LSM_RESP_IRD)[15] <- "IRDUSDSPOT_ROB1"
colnames(g_COIRF_ROB1_IMP_LSM_RESP_IRD)[18] <- "IRDEURSPOT_ROB1"
colnames(g_COIRF_ROB1_IMP_LSM_RESP_IRD)[21] <- "IRDJPYSPOT_ROB1"
colnames(g_COIRF_ROB1_IMP_LSM_RESP_IRD)[24] <- "IRDGBPSPOT_ROB1"
colnames(g_COIRF_ROB1_IMP_LSM_RESP_IRD)[14] <- "Upper_1_USD_ROB1"
colnames(g_COIRF_ROB1_IMP_LSM_RESP_IRD)[16] <- "Lower_1_USD_ROB1"
colnames(g_COIRF_ROB1_IMP_LSM_RESP_IRD)[17] <- "Upper_1_EUR_ROB1"
colnames(g_COIRF_ROB1_IMP_LSM_RESP_IRD)[19] <- "Lower_1_EUR_ROB1"
colnames(g_COIRF_ROB1_IMP_LSM_RESP_IRD)[20] <- "Upper_1_JPY_ROB1"
colnames(g_COIRF_ROB1_IMP_LSM_RESP_IRD)[22] <- "Lower_1_JPY_ROB1"
colnames(g_COIRF_ROB1_IMP_LSM_RESP_IRD)[23] <- "Upper_1_GBP_ROB1"
colnames(g_COIRF_ROB1_IMP_LSM_RESP_IRD)[25] <- "Lower_1_GBP_ROB1"

g1_COIRF_ROB1_IMP_LSM_RESP_IRD <-
  ggplot(g_COIRF_ROB1_IMP_LSM_RESP_IRD, aes(x = Steps)) + 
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
  geom_line(aes(y = Upper_1_USD_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = IRDUSDSPOT_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_1_USD_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_1_EUR_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = IRDEURSPOT_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_1_EUR_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_1_JPY_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = IRDJPYSPOT_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_1_JPY_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_1_GBP_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = IRDGBPSPOT_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_1_GBP_ROB1, color = "black"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_1_USD_ROB1, ymax = Upper_1_USD_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_1_EUR_ROB1, ymax = Upper_1_EUR_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_1_JPY_ROB1, ymax = Upper_1_JPY_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_1_GBP_ROB1, ymax = Upper_1_GBP_ROB1), fill = "black", alpha = 1/30) +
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
                                 "USD_ROB1", "USD_ROB1", "USD_ROB1", "EUR_ROB1", "EUR_ROB1", "EUR_ROB1",
                                 "JPY_ROB1", "JPY_ROB1", "JPY_ROB1", "GBP_ROB1", "GBP_ROB1", "GBP_ROB1")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10", size = 15),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 15)) + 
  ggtitle(expression(paste("Interest rate differential (", italic("IRD"[i]), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# RESPONSE LVIX ####

g_COIRF_ROB1_IMP_LSM_RESP_LVIX <- cbind(dplyr::select(COIRF_USD_IMP_LSM, Steps, Upper_2_USD, LVIX_USD, Lower_2_USD),
                                         dplyr::select(COIRF_EUR_IMP_LSM, Upper_2_EUR, LVIX_EUR, Lower_2_EUR),
                                         dplyr::select(COIRF_JPY_IMP_LSM, Upper_2_JPY, LVIX_JPY, Lower_2_JPY),
                                         dplyr::select(COIRF_GBP_IMP_LSM, Upper_2_GBP, LVIX_GBP, Lower_2_GBP),
                                         dplyr::select(COIRF_ROB1_USD_IMP_LSM, Upper_2_USD, LVIX_USD, Lower_2_USD),
                                         dplyr::select(COIRF_ROB1_EUR_IMP_LSM, Upper_2_EUR, LVIX_EUR, Lower_2_EUR),
                                         dplyr::select(COIRF_ROB1_JPY_IMP_LSM, Upper_2_JPY, LVIX_JPY, Lower_2_JPY),
                                         dplyr::select(COIRF_ROB1_GBP_IMP_LSM, Upper_2_GBP, LVIX_GBP, Lower_2_GBP))

colnames(g_COIRF_ROB1_IMP_LSM_RESP_LVIX)[15] <- "LVIX_USD_ROB1"
colnames(g_COIRF_ROB1_IMP_LSM_RESP_LVIX)[18] <- "LVIX_EUR_ROB1"
colnames(g_COIRF_ROB1_IMP_LSM_RESP_LVIX)[21] <- "LVIX_JPY_ROB1"
colnames(g_COIRF_ROB1_IMP_LSM_RESP_LVIX)[24] <- "LVIX_GBP_ROB1"
colnames(g_COIRF_ROB1_IMP_LSM_RESP_LVIX)[14] <- "Upper_2_USD_ROB1"
colnames(g_COIRF_ROB1_IMP_LSM_RESP_LVIX)[16] <- "Lower_2_USD_ROB1"
colnames(g_COIRF_ROB1_IMP_LSM_RESP_LVIX)[17] <- "Upper_2_EUR_ROB1"
colnames(g_COIRF_ROB1_IMP_LSM_RESP_LVIX)[19] <- "Lower_2_EUR_ROB1"
colnames(g_COIRF_ROB1_IMP_LSM_RESP_LVIX)[20] <- "Upper_2_JPY_ROB1"
colnames(g_COIRF_ROB1_IMP_LSM_RESP_LVIX)[22] <- "Lower_2_JPY_ROB1"
colnames(g_COIRF_ROB1_IMP_LSM_RESP_LVIX)[23] <- "Upper_2_GBP_ROB1"
colnames(g_COIRF_ROB1_IMP_LSM_RESP_LVIX)[25] <- "Lower_2_GBP_ROB1"

g1_COIRF_ROB1_IMP_LSM_RESP_LVIX <-
  ggplot(g_COIRF_ROB1_IMP_LSM_RESP_LVIX, aes(x = Steps)) + 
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
  geom_line(aes(y = Upper_2_USD_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LVIX_USD_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_2_USD_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_2_EUR_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LVIX_EUR_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_2_EUR_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_2_JPY_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LVIX_JPY_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_2_JPY_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_2_GBP_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LVIX_GBP_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_2_GBP_ROB1, color = "black"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_2_USD_ROB1, ymax = Upper_2_USD_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_2_EUR_ROB1, ymax = Upper_2_EUR_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_2_JPY_ROB1, ymax = Upper_2_JPY_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_2_GBP_ROB1, ymax = Upper_2_GBP_ROB1), fill = "black", alpha = 1/30) +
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
                                 "USD_ROB1", "USD_ROB1", "USD_ROB1", "EUR_ROB1", "EUR_ROB1", "EUR_ROB1",
                                 "JPY_ROB1", "JPY_ROB1", "JPY_ROB1", "GBP_ROB1", "GBP_ROB1", "GBP_ROB1")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10", size = 15),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 15)) + 
  ggtitle(expression(paste("Market sentiment (", italic("VIX"), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# RESPONSE LER ####

g_COIRF_ROB1_IMP_LSM_RESP_LER <- cbind(dplyr::select(COIRF_USD_IMP_LSM, Steps, Upper_4_USD, LUSDCHF, Lower_4_USD),
                                        dplyr::select(COIRF_EUR_IMP_LSM, Upper_4_EUR, LEURCHF, Lower_4_EUR),
                                        dplyr::select(COIRF_JPY_IMP_LSM, Upper_4_JPY, LJPYCHF, Lower_4_JPY),
                                        dplyr::select(COIRF_GBP_IMP_LSM, Upper_4_GBP, LGBPCHF, Lower_4_GBP),
                                        dplyr::select(COIRF_ROB1_USD_IMP_LSM, Upper_3_USD, LUSDCHF, Lower_3_USD),
                                        dplyr::select(COIRF_ROB1_EUR_IMP_LSM, Upper_3_EUR, LEURCHF, Lower_3_EUR),
                                        dplyr::select(COIRF_ROB1_JPY_IMP_LSM, Upper_3_JPY, LJPYCHF, Lower_3_JPY),
                                        dplyr::select(COIRF_ROB1_GBP_IMP_LSM, Upper_3_GBP, LGBPCHF, Lower_3_GBP))

colnames(g_COIRF_ROB1_IMP_LSM_RESP_LER)[15] <- "LUSDCHF_ROB1"
colnames(g_COIRF_ROB1_IMP_LSM_RESP_LER)[18] <- "LEURCHF_ROB1"
colnames(g_COIRF_ROB1_IMP_LSM_RESP_LER)[21] <- "LJPYCHF_ROB1"
colnames(g_COIRF_ROB1_IMP_LSM_RESP_LER)[24] <- "LGBPCHF_ROB1"

g1_COIRF_ROB1_IMP_LSM_RESP_LER <-
  ggplot(g_COIRF_ROB1_IMP_LSM_RESP_LER, aes(x = Steps)) + 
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
  geom_line(aes(y = Upper_3_USD, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LUSDCHF_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_USD, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_EUR, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LEURCHF_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_EUR, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_JPY, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LJPYCHF_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_JPY, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_GBP, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LGBPCHF_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_GBP, color = "black"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_USD, ymax = Upper_3_USD), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_EUR, ymax = Upper_3_EUR), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_JPY, ymax = Upper_3_JPY), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_GBP, ymax = Upper_3_GBP), fill = "black", alpha = 1/30) +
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
                                 "USD_ROB1", "USD_ROB1", "USD_ROB1", "EUR_ROB1", "EUR_ROB1", "EUR_ROB1",
                                 "JPY_ROB1", "JPY_ROB1", "JPY_ROB1", "GBP_ROB1", "GBP_ROB1", "GBP_ROB1")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10", size = 15),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 15)) + 
  ggtitle(expression(paste("Exchange rate (", italic("ER"[i]), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# RESPONSE LFSM ####

g_COIRF_ROB1_IMP_LSM_RESP_LFSM <- cbind(dplyr::select(COIRF_USD_IMP_LSM, Steps, Upper_5_USD, LSMUSD_USD, Lower_5_USD),
                                        dplyr::select(COIRF_EUR_IMP_LSM, Upper_5_EUR, LSMEUR_EUR, Lower_5_EUR),
                                        dplyr::select(COIRF_JPY_IMP_LSM, Upper_5_JPY, LSMJPY_JPY, Lower_5_JPY),
                                        dplyr::select(COIRF_GBP_IMP_LSM, Upper_5_GBP, LSMGBP_GBP, Lower_5_GBP),
                                        dplyr::select(COIRF_ROB1_USD_IMP_LSM, Upper_4_USD, LSMUSD_USD, Lower_4_USD),
                                        dplyr::select(COIRF_ROB1_EUR_IMP_LSM, Upper_4_EUR, LSMEUR_EUR, Lower_4_EUR),
                                        dplyr::select(COIRF_ROB1_JPY_IMP_LSM, Upper_4_JPY, LSMJPY_JPY, Lower_4_JPY),
                                        dplyr::select(COIRF_ROB1_GBP_IMP_LSM, Upper_4_GBP, LSMGBP_GBP, Lower_4_GBP))

colnames(g_COIRF_ROB1_IMP_LSM_RESP_LFSM)[15] <- "LSMUSD_USD_ROB1"
colnames(g_COIRF_ROB1_IMP_LSM_RESP_LFSM)[18] <- "LSMEUR_EUR_ROB1"
colnames(g_COIRF_ROB1_IMP_LSM_RESP_LFSM)[21] <- "LSMJPY_JPY_ROB1"
colnames(g_COIRF_ROB1_IMP_LSM_RESP_LFSM)[24] <- "LSMGBP_GBP_ROB1"

g1_COIRF_ROB1_IMP_LSM_RESP_LFSM <-
  ggplot(g_COIRF_ROB1_IMP_LSM_RESP_LFSM, aes(x = Steps)) + 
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
  geom_line(aes(y = Upper_4_USD, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSMUSD_USD_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_4_USD, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_4_EUR, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSMEUR_EUR_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_4_EUR, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_4_JPY, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSMJPY_JPY_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_4_JPY, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_4_GBP, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSMGBP_GBP_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_4_GBP, color = "black"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_4_USD, ymax = Upper_4_USD), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_4_EUR, ymax = Upper_4_EUR), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_4_JPY, ymax = Upper_4_JPY), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_4_GBP, ymax = Upper_4_GBP), fill = "black", alpha = 1/30) +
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
                                 "USD_ROB1", "USD_ROB1", "USD_ROB1", "EUR_ROB1", "EUR_ROB1", "EUR_ROB1",
                                 "JPY_ROB1", "JPY_ROB1", "JPY_ROB1", "GBP_ROB1", "GBP_ROB1", "GBP_ROB1")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10", size = 15),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 15)) + 
  ggtitle(expression(paste("Foreign stock market (", italic("FSM"[i]), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# EXTRACT LEGEND ####

gCOIRF_ROB1_LSM_legend <- 
  ggplot(g_COIRF_ROB1_IMP_LFSM_RESP_LSM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_6_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LSM_USD, color = "black"), size = 1) +
  scale_colour_manual("", values = c("red", "black"),
                      breaks = c("red", "black"),
                      labels = c(expression(paste("With ", italic("CT"))), 
                                 expression(paste("Without ", italic("CT"))))) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  theme(text = element_text(family = "LM Roman 10", size = 15),
        legend.position = "bottom", legend.direction = "horizontal",
        legend.background = element_blank(),
        legend.margin = margin(t = 0, unit='cm'),
        panel.grid.minor = element_blank(),
        axis.title = element_blank(),
        legend.text = element_text(size = 15),
        plot.title = element_text(hjust = 0.5, size = 15)) + 
  ggtitle(expression(paste("Foreign stock market (", italic("FSM"[i]), ")")))

gCOIRF_ROB1_LSM_legend <- get_legend(gCOIRF_ROB1_LSM_legend)

# MERGE PLOTS ####

gCOIRF_ROB1_LSM_temp1 <- plot_grid(g1_COIRF_ROB1_IMP_LSM_RESP_IRD, g1_COIRF_ROB1_IMP_LSM_RESP_LVIX, ncol = 2, align = "hv")
gCOIRF_ROB1_LSM_temp2 <- plot_grid(g1_COIRF_ROB1_IMP_LSM_RESP_LER, g1_COIRF_ROB1_IMP_LSM_RESP_LFSM, ncol = 2, align = "hv")
gCOIRF_ROB1_LSM_NL <- plot_grid(gCOIRF_ROB1_LSM_temp1, gCOIRF_ROB1_LSM_temp2, ncol = 1)
gCOIRF_ROB1_LSM <- plot_grid(gCOIRF_ROB1_LSM_NL, gCOIRF_ROB1_LSM_legend, ncol = 1, rel_heights = c(1, 0.05))
title <- ggdraw() + draw_label(substitute(paste(bold("Impulse = "), italic("SM"))), size = 15, 
                               fontfamily = "LM Roman 10", x = 0.53)
gCOIRF_ROB1_LSM <- plot_grid(title, gCOIRF_ROB1_LSM, ncol = 1, rel_heights = c(0.05, 1))
gCOIRF_ROB1_LSM_NL <- plot_grid(title, gCOIRF_ROB1_LSM_NL, ncol = 1, rel_heights = c(0.05, 1))
print(gCOIRF_ROB1_LSM)
ggsave(filename = "gCOIRF_ROB1_LSM.png", gCOIRF_ROB1_LSM,
       width = 10, height = 5, dpi = 600, units = "in", device='png')

gCOIRF_ROB1_LSM_GL <- plot_grid(g1_COIRF_ROB1_IMP_LSM_RESP_IRD, g1_COIRF_ROB1_IMP_LSM_RESP_LVIX, 
                                g1_COIRF_ROB1_IMP_LSM_RESP_LER, g1_COIRF_ROB1_IMP_LSM_RESP_LFSM,
                                ncol = 1, align = "hv")
gCOIRF_ROB1_LSM_GL_NL <- gCOIRF_ROB1_LSM_GL
gCOIRF_ROB1_LSM_GL <- plot_grid(gCOIRF_ROB1_LSM_GL, gCOIRF_ROB1_LSM_legend, ncol = 1, rel_heights = c(1, 0.05))
gCOIRF_ROB1_LSM_GL <- plot_grid(title, gCOIRF_ROB1_LSM_GL, ncol = 1, rel_heights = c(0.05, 1))
gCOIRF_ROB1_LSM_GL_NL <- plot_grid(title, gCOIRF_ROB1_LSM_GL_NL, ncol = 1, rel_heights = c(0.05, 1))
print(gCOIRF_ROB1_LSM_GL)
ggsave(filename = "gCOIRF_ROB1_LSM_GL.png", gCOIRF_ROB1_LSM_GL,
       width = 5, height = 10, dpi = 600, units = "in", device='png')

# MERGE THEM ALL ####

gCOIRF_ROB1_ALL_temp1 <- plot_grid(gCOIRF_ROB1_LVIX_NL, gCOIRF_ROB1_IRD_NL, gCOIRF_ROB1_LER_NL, ncol = 3, align = "hv")
gCOIRF_ROB1_ALL_temp2 <- plot_grid(NULL, gCOIRF_ROB1_LFSM_NL, gCOIRF_ROB1_LSM_NL, NULL, ncol = 4, rel_widths = c(0.17,0.33,0.33,0.17))
gCOIRF_ROB1_ALL <- plot_grid(gCOIRF_ROB1_ALL_temp1, gCOIRF_ROB1_ALL_temp2, ncol = 1)
gCOIRF_ROB1_ALL <- plot_grid(gCOIRF_ROB1_ALL, gCOIRF_ROB1_LSM_legend, ncol = 1, rel_heights = c(1, 0.05))
ggsave(filename = "gCOIRF_ROB1_ALL.png", gCOIRF_ROB1_ALL,
       width = 30, height = 10, dpi = 600, units = "in", device='png')

gCOIRF_ROB1_ALL_v2_temp1 <- plot_grid(gCOIRF_ROB1_LVIX_NL, gCOIRF_ROB1_IRD_NL, ncol = 2, align = "hv")
gCOIRF_ROB1_ALL_v2_temp2 <- plot_grid(gCOIRF_ROB1_LER_NL, gCOIRF_ROB1_LFSM_NL, ncol = 2, align = "hv")
gCOIRF_ROB1_ALL_v2_temp3 <- plot_grid(NULL, gCOIRF_ROB1_LSM_NL, NULL, ncol = 3, rel_widths = c(0.25,0.5,0.25))
gCOIRF_ROB1_ALL_v2 <- plot_grid(gCOIRF_ROB1_ALL_v2_temp1, gCOIRF_ROB1_ALL_v2_temp2, gCOIRF_ROB1_ALL_v2_temp3, ncol = 1)
gCOIRF_ROB1_ALL_v2 <- plot_grid(gCOIRF_ROB1_ALL_v2, gCOIRF_ROB1_LSM_legend, ncol = 1, rel_heights = c(1, 0.05))
ggsave(filename = "gCOIRF_ROB1_ALL_v2.png", gCOIRF_ROB1_ALL_v2,
       width = 20, height = 15, dpi = 600, units = "in", device='png')

gCOIRF_ROB1_ALL_v3 <- plot_grid(gCOIRF_ROB1_LVIX_NL, gCOIRF_ROB1_IRD_NL, gCOIRF_ROB1_LER_NL, 
                               gCOIRF_ROB1_LFSM_NL, gCOIRF_ROB1_LSM_NL, ncol = 1, align = "hv")
gCOIRF_ROB1_ALL_v3 <- plot_grid(gCOIRF_ROB1_ALL_v3, gCOIRF_ROB1_LSM_legend, ncol = 1, rel_heights = c(1, 0.01))
ggsave(filename = "gCOIRF_ROB1_ALL_v3.png", gCOIRF_ROB1_ALL_v3,
       width = 10, height = 25, dpi = 600, units = "in", device='png')

gCOIRF_ROB1_ALL_FINAL_temp1 <- plot_grid(gCOIRF_ROB1_LVIX_GL_NL, gCOIRF_ROB1_IRD_GL_NL, gCOIRF_ROB1_LER_GL_NL, ncol = 3, align = "hv")
gCOIRF_ROB1_ALL_FINAL_temp2 <- plot_grid(NULL, gCOIRF_ROB1_LFSM_GL_NL, NULL, gCOIRF_ROB1_LSM_GL_NL, NULL, ncol = 5, rel_widths = c(0.16,0.33,0.02,0.33,0.16))
gCOIRF_ROB1_ALL_FINAL <- plot_grid(gCOIRF_ROB1_ALL_FINAL_temp1, gCOIRF_ROB1_ALL_FINAL_temp2, ncol = 1)
gCOIRF_ROB1_ALL_FINAL <- plot_grid(gCOIRF_ROB1_ALL_FINAL, gCOIRF_ROB1_LSM_legend, ncol = 1, rel_heights = c(1, 0.05))
ggsave(filename = "gCOIRF_ROB1_ALL_FINAL.png", gCOIRF_ROB1_ALL_FINAL,
       width = 10, height = 20, dpi = 600, units = "in", device='png')

############################# SIRF_ROB1 ####
## IMPULSE IRD ####
## WITH AND WITHOUT LCTR ####
# RESPONSE LVIX ####

g_SIRF_ROB1_IMP_IRD_RESP_LVIX <- cbind(dplyr::select(SIRF_USD_IMP_IRDUSDSPOT, Steps, Upper_2_USD, LVIX_USD, Lower_2_USD),
                                        dplyr::select(SIRF_EUR_IMP_IRDEURSPOT, Upper_2_EUR, LVIX_EUR, Lower_2_EUR),
                                        dplyr::select(SIRF_JPY_IMP_IRDJPYSPOT, Upper_2_JPY, LVIX_JPY, Lower_2_JPY),
                                        dplyr::select(SIRF_GBP_IMP_IRDGBPSPOT, Upper_2_GBP, LVIX_GBP, Lower_2_GBP),
                                        dplyr::select(SIRF_ROB1_USD_IMP_IRDUSDSPOT, Upper_2_USD, LVIX_USD, Lower_2_USD),
                                        dplyr::select(SIRF_ROB1_EUR_IMP_IRDEURSPOT, Upper_2_EUR, LVIX_EUR, Lower_2_EUR),
                                        dplyr::select(SIRF_ROB1_JPY_IMP_IRDJPYSPOT, Upper_2_JPY, LVIX_JPY, Lower_2_JPY),
                                        dplyr::select(SIRF_ROB1_GBP_IMP_IRDGBPSPOT, Upper_2_GBP, LVIX_GBP, Lower_2_GBP))

colnames(g_SIRF_ROB1_IMP_IRD_RESP_LVIX)[15] <- "LVIX_USD_ROB1"
colnames(g_SIRF_ROB1_IMP_IRD_RESP_LVIX)[18] <- "LVIX_EUR_ROB1"
colnames(g_SIRF_ROB1_IMP_IRD_RESP_LVIX)[21] <- "LVIX_JPY_ROB1"
colnames(g_SIRF_ROB1_IMP_IRD_RESP_LVIX)[24] <- "LVIX_GBP_ROB1"
colnames(g_SIRF_ROB1_IMP_IRD_RESP_LVIX)[14] <- "Upper_2_USD_ROB1"
colnames(g_SIRF_ROB1_IMP_IRD_RESP_LVIX)[16] <- "Lower_2_USD_ROB1"
colnames(g_SIRF_ROB1_IMP_IRD_RESP_LVIX)[17] <- "Upper_2_EUR_ROB1"
colnames(g_SIRF_ROB1_IMP_IRD_RESP_LVIX)[19] <- "Lower_2_EUR_ROB1"
colnames(g_SIRF_ROB1_IMP_IRD_RESP_LVIX)[20] <- "Upper_2_JPY_ROB1"
colnames(g_SIRF_ROB1_IMP_IRD_RESP_LVIX)[22] <- "Lower_2_JPY_ROB1"
colnames(g_SIRF_ROB1_IMP_IRD_RESP_LVIX)[23] <- "Upper_2_GBP_ROB1"
colnames(g_SIRF_ROB1_IMP_IRD_RESP_LVIX)[25] <- "Lower_2_GBP_ROB1"

g1_SIRF_ROB1_IMP_IRD_RESP_LVIX <-
  ggplot(g_SIRF_ROB1_IMP_IRD_RESP_LVIX, aes(x = Steps)) + 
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
  geom_line(aes(y = Upper_2_USD_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LVIX_USD_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_2_USD_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_2_EUR_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LVIX_EUR_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_2_EUR_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_2_JPY_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LVIX_JPY_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_2_JPY_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_2_GBP_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LVIX_GBP_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_2_GBP_ROB1, color = "black"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_2_USD_ROB1, ymax = Upper_2_USD_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_2_EUR_ROB1, ymax = Upper_2_EUR_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_2_JPY_ROB1, ymax = Upper_2_JPY_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_2_GBP_ROB1, ymax = Upper_2_GBP_ROB1), fill = "black", alpha = 1/30) +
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
                                 "USD_ROB1", "USD_ROB1", "USD_ROB1", "EUR_ROB1", "EUR_ROB1", "EUR_ROB1",
                                 "JPY_ROB1", "JPY_ROB1", "JPY_ROB1", "GBP_ROB1", "GBP_ROB1", "GBP_ROB1")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10", size = 15),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 15)) + 
  ggtitle(expression(paste("Market sentiment (", italic("VIX"), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# RESPONSE LER ####

g_SIRF_ROB1_IMP_IRD_RESP_LER <- cbind(dplyr::select(SIRF_USD_IMP_IRDUSDSPOT, Steps, Upper_4_USD, LUSDCHF, Lower_4_USD),
                                       dplyr::select(SIRF_EUR_IMP_IRDEURSPOT, Upper_4_EUR, LEURCHF, Lower_4_EUR),
                                       dplyr::select(SIRF_JPY_IMP_IRDJPYSPOT, Upper_4_JPY, LJPYCHF, Lower_4_JPY),
                                       dplyr::select(SIRF_GBP_IMP_IRDGBPSPOT, Upper_4_GBP, LGBPCHF, Lower_4_GBP),
                                       dplyr::select(SIRF_ROB1_USD_IMP_IRDUSDSPOT, Upper_3_USD, LUSDCHF, Lower_3_USD),
                                       dplyr::select(SIRF_ROB1_EUR_IMP_IRDEURSPOT, Upper_3_EUR, LEURCHF, Lower_3_EUR),
                                       dplyr::select(SIRF_ROB1_JPY_IMP_IRDJPYSPOT, Upper_3_JPY, LJPYCHF, Lower_3_JPY),
                                       dplyr::select(SIRF_ROB1_GBP_IMP_IRDGBPSPOT, Upper_3_GBP, LGBPCHF, Lower_3_GBP))

colnames(g_SIRF_ROB1_IMP_IRD_RESP_LER)[15] <- "LUSDCHF_ROB1"
colnames(g_SIRF_ROB1_IMP_IRD_RESP_LER)[18] <- "LEURCHF_ROB1"
colnames(g_SIRF_ROB1_IMP_IRD_RESP_LER)[21] <- "LJPYCHF_ROB1"
colnames(g_SIRF_ROB1_IMP_IRD_RESP_LER)[24] <- "LGBPCHF_ROB1"

g1_SIRF_ROB1_IMP_IRD_RESP_LER <-
  ggplot(g_SIRF_ROB1_IMP_IRD_RESP_LER, aes(x = Steps)) + 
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
  geom_line(aes(y = Upper_3_USD, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LUSDCHF_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_USD, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_EUR, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LEURCHF_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_EUR, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_JPY, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LJPYCHF_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_JPY, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_GBP, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LGBPCHF_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_GBP, color = "black"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_USD, ymax = Upper_3_USD), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_EUR, ymax = Upper_3_EUR), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_JPY, ymax = Upper_3_JPY), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_GBP, ymax = Upper_3_GBP), fill = "black", alpha = 1/30) +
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
                                 "USD_ROB1", "USD_ROB1", "USD_ROB1", "EUR_ROB1", "EUR_ROB1", "EUR_ROB1",
                                 "JPY_ROB1", "JPY_ROB1", "JPY_ROB1", "GBP_ROB1", "GBP_ROB1", "GBP_ROB1")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10", size = 15),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 15)) + 
  ggtitle(expression(paste("Exchange rate (", italic("ER"[i]), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# RESPONSE LFSM ####

g_SIRF_ROB1_IMP_IRD_RESP_LFSM <- cbind(dplyr::select(SIRF_USD_IMP_IRDUSDSPOT, Steps, Upper_5_USD, LSMUSD_USD, Lower_5_USD),
                                        dplyr::select(SIRF_EUR_IMP_IRDEURSPOT, Upper_5_EUR, LSMEUR_EUR, Lower_5_EUR),
                                        dplyr::select(SIRF_JPY_IMP_IRDJPYSPOT, Upper_5_JPY, LSMJPY_JPY, Lower_5_JPY),
                                        dplyr::select(SIRF_GBP_IMP_IRDGBPSPOT, Upper_5_GBP, LSMGBP_GBP, Lower_5_GBP),
                                        dplyr::select(SIRF_ROB1_USD_IMP_IRDUSDSPOT, Upper_4_USD, LSMUSD_USD, Lower_4_USD),
                                        dplyr::select(SIRF_ROB1_EUR_IMP_IRDEURSPOT, Upper_4_EUR, LSMEUR_EUR, Lower_4_EUR),
                                        dplyr::select(SIRF_ROB1_JPY_IMP_IRDJPYSPOT, Upper_4_JPY, LSMJPY_JPY, Lower_4_JPY),
                                        dplyr::select(SIRF_ROB1_GBP_IMP_IRDGBPSPOT, Upper_4_GBP, LSMGBP_GBP, Lower_4_GBP))

colnames(g_SIRF_ROB1_IMP_IRD_RESP_LFSM)[15] <- "LSMUSD_USD_ROB1"
colnames(g_SIRF_ROB1_IMP_IRD_RESP_LFSM)[18] <- "LSMEUR_EUR_ROB1"
colnames(g_SIRF_ROB1_IMP_IRD_RESP_LFSM)[21] <- "LSMJPY_JPY_ROB1"
colnames(g_SIRF_ROB1_IMP_IRD_RESP_LFSM)[24] <- "LSMGBP_GBP_ROB1"

g1_SIRF_ROB1_IMP_IRD_RESP_LFSM <-
  ggplot(g_SIRF_ROB1_IMP_IRD_RESP_LFSM, aes(x = Steps)) + 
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
  geom_line(aes(y = Upper_4_USD, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSMUSD_USD_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_4_USD, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_4_EUR, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSMEUR_EUR_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_4_EUR, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_4_JPY, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSMJPY_JPY_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_4_JPY, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_4_GBP, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSMGBP_GBP_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_4_GBP, color = "black"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_4_USD, ymax = Upper_4_USD), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_4_EUR, ymax = Upper_4_EUR), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_4_JPY, ymax = Upper_4_JPY), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_4_GBP, ymax = Upper_4_GBP), fill = "black", alpha = 1/30) +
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
                                 "USD_ROB1", "USD_ROB1", "USD_ROB1", "EUR_ROB1", "EUR_ROB1", "EUR_ROB1",
                                 "JPY_ROB1", "JPY_ROB1", "JPY_ROB1", "GBP_ROB1", "GBP_ROB1", "GBP_ROB1")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10", size = 15),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 15)) + 
  ggtitle(expression(paste("Foreign stock market (", italic("FSM"[i]), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# RESPONSE LSM ####

g_SIRF_ROB1_IMP_IRD_RESP_LSM <- cbind(dplyr::select(SIRF_USD_IMP_IRDUSDSPOT, Steps, Upper_6_USD, LSM_USD, Lower_6_USD),
                                       dplyr::select(SIRF_EUR_IMP_IRDEURSPOT, Upper_6_EUR, LSM_EUR, Lower_6_EUR),
                                       dplyr::select(SIRF_JPY_IMP_IRDJPYSPOT, Upper_6_JPY, LSM_JPY, Lower_6_JPY),
                                       dplyr::select(SIRF_GBP_IMP_IRDGBPSPOT, Upper_6_GBP, LSM_GBP, Lower_6_GBP),
                                       dplyr::select(SIRF_ROB1_USD_IMP_IRDUSDSPOT, Upper_5_USD, LSM_USD, Lower_5_USD),
                                       dplyr::select(SIRF_ROB1_EUR_IMP_IRDEURSPOT, Upper_5_EUR, LSM_EUR, Lower_5_EUR),
                                       dplyr::select(SIRF_ROB1_JPY_IMP_IRDJPYSPOT, Upper_5_JPY, LSM_JPY, Lower_5_JPY),
                                       dplyr::select(SIRF_ROB1_GBP_IMP_IRDGBPSPOT, Upper_5_GBP, LSM_GBP, Lower_5_GBP))

colnames(g_SIRF_ROB1_IMP_IRD_RESP_LSM)[15] <- "LSM_USD_ROB1"
colnames(g_SIRF_ROB1_IMP_IRD_RESP_LSM)[18] <- "LSM_EUR_ROB1"
colnames(g_SIRF_ROB1_IMP_IRD_RESP_LSM)[21] <- "LSM_JPY_ROB1"
colnames(g_SIRF_ROB1_IMP_IRD_RESP_LSM)[24] <- "LSM_GBP_ROB1"
colnames(g_SIRF_ROB1_IMP_IRD_RESP_LSM)[14] <- "Upper_5_USD_ROB1"
colnames(g_SIRF_ROB1_IMP_IRD_RESP_LSM)[16] <- "Lower_5_USD_ROB1"
colnames(g_SIRF_ROB1_IMP_IRD_RESP_LSM)[17] <- "Upper_5_EUR_ROB1"
colnames(g_SIRF_ROB1_IMP_IRD_RESP_LSM)[19] <- "Lower_5_EUR_ROB1"
colnames(g_SIRF_ROB1_IMP_IRD_RESP_LSM)[20] <- "Upper_5_JPY_ROB1"
colnames(g_SIRF_ROB1_IMP_IRD_RESP_LSM)[22] <- "Lower_5_JPY_ROB1"
colnames(g_SIRF_ROB1_IMP_IRD_RESP_LSM)[23] <- "Upper_5_GBP_ROB1"
colnames(g_SIRF_ROB1_IMP_IRD_RESP_LSM)[25] <- "Lower_5_GBP_ROB1"

g1_SIRF_ROB1_IMP_IRD_RESP_LSM <-
  ggplot(g_SIRF_ROB1_IMP_IRD_RESP_LSM, aes(x = Steps)) + 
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
  geom_line(aes(y = Upper_5_USD_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSM_USD_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_5_USD_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_5_EUR_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSM_EUR_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_5_EUR_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_5_JPY_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSM_JPY_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_5_JPY_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_5_GBP_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSM_GBP_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_5_GBP_ROB1, color = "black"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_5_USD_ROB1, ymax = Upper_5_USD_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_5_EUR_ROB1, ymax = Upper_5_EUR_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_5_JPY_ROB1, ymax = Upper_5_JPY_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_5_GBP_ROB1, ymax = Upper_5_GBP_ROB1), fill = "black", alpha = 1/30) +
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
                                 "USD_ROB1", "USD_ROB1", "USD_ROB1", "EUR_ROB1", "EUR_ROB1", "EUR_ROB1",
                                 "JPY_ROB1", "JPY_ROB1", "JPY_ROB1", "GBP_ROB1", "GBP_ROB1", "GBP_ROB1")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10", size = 15),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 15)) + 
  ggtitle(expression(paste("Swiss stock market (", italic("SM"), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# EXTRACT LEGEND ####

gSIRF_ROB1_IRD_legend <- 
  ggplot(g_SIRF_ROB1_IMP_IRD_RESP_LSM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_6_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LSM_USD, color = "black"), size = 1) +
  scale_colour_manual("", values = c("red", "black"),
                      breaks = c("red", "black"),
                      labels = c(expression(paste("With ", italic("CT"))), 
                                 expression(paste("Without ", italic("CT"))))) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  theme(text = element_text(family = "LM Roman 10", size = 15),
        legend.position = "bottom", legend.direction = "horizontal",
        legend.background = element_blank(),
        legend.margin = margin(t = 0, unit='cm'),
        panel.grid.minor = element_blank(),
        axis.title = element_blank(),
        legend.text = element_text(size = 15),
        plot.title = element_text(hjust = 0.5, size = 15)) + 
  ggtitle(expression(paste("Foreign stock market (", italic("FSM"[i]), ")")))

gSIRF_ROB1_IRD_legend <- get_legend(gSIRF_ROB1_IRD_legend)

# MERGE PLOTS ####

gSIRF_ROB1_IRD_temp1 <- plot_grid(g1_SIRF_ROB1_IMP_IRD_RESP_LVIX, g1_SIRF_ROB1_IMP_IRD_RESP_LER, ncol = 2, align = "hv")
gSIRF_ROB1_IRD_temp2 <- plot_grid(g1_SIRF_ROB1_IMP_IRD_RESP_LFSM, g1_SIRF_ROB1_IMP_IRD_RESP_LSM, ncol = 2, align = "hv")
gSIRF_ROB1_IRD_NL <- plot_grid(gSIRF_ROB1_IRD_temp1, gSIRF_ROB1_IRD_temp2, ncol = 1)
gSIRF_ROB1_IRD <- plot_grid(gSIRF_ROB1_IRD_NL, gSIRF_ROB1_IRD_legend, ncol = 1, rel_heights = c(1, 0.05))
title <- ggdraw() + draw_label(substitute(paste(bold("Impulse = "), italic("IRD"[i]))), size = 15, 
                               fontfamily = "LM Roman 10", x = 0.53)
gSIRF_ROB1_IRD <- plot_grid(title, gSIRF_ROB1_IRD, ncol = 1, rel_heights = c(0.05, 1))
gSIRF_ROB1_IRD_NL <- plot_grid(title, gSIRF_ROB1_IRD_NL, ncol = 1, rel_heights = c(0.05, 1))
print(gSIRF_ROB1_IRD)
ggsave(filename = "gSIRF_ROB1_IRD.png", gSIRF_ROB1_IRD,
       width = 10, height = 5, dpi = 600, units = "in", device='png')

gSIRF_ROB1_IRD_GL <- plot_grid(g1_SIRF_ROB1_IMP_IRD_RESP_LVIX, g1_SIRF_ROB1_IMP_IRD_RESP_LER, 
                                g1_SIRF_ROB1_IMP_IRD_RESP_LFSM, g1_SIRF_ROB1_IMP_IRD_RESP_LSM,
                                ncol = 1, align = "hv")
gSIRF_ROB1_IRD_GL_NL <- gSIRF_ROB1_IRD_GL
gSIRF_ROB1_IRD_GL <- plot_grid(gSIRF_ROB1_IRD_GL, gSIRF_ROB1_IRD_legend, ncol = 1, rel_heights = c(1, 0.05))
title <- ggdraw() + draw_label(substitute(paste(bold("Impulse = "), italic("IRD"[i]))), size = 15, 
                               fontfamily = "LM Roman 10", x = 0.53)
gSIRF_ROB1_IRD_GL <- plot_grid(title, gSIRF_ROB1_IRD_GL, ncol = 1, rel_heights = c(0.05, 1))
gSIRF_ROB1_IRD_GL_NL <- plot_grid(title, gSIRF_ROB1_IRD_GL_NL, ncol = 1, rel_heights = c(0.05, 1))
print(gSIRF_ROB1_IRD_GL)
ggsave(filename = "gSIRF_ROB1_IRD_GL.png", gSIRF_ROB1_IRD_GL,
       width = 5, height = 10, dpi = 600, units = "in", device='png')

## IMPULSE LVIX ####
## WITH AND WITHOUT LCTR ####
# RESPONSE IRD ####

g_SIRF_ROB1_IMP_LVIX_RESP_IRD <- cbind(dplyr::select(SIRF_USD_IMP_LVIX, Steps, Upper_1_USD, IRDUSDSPOT, Lower_1_USD),
                                        dplyr::select(SIRF_EUR_IMP_LVIX, Upper_1_EUR, IRDEURSPOT, Lower_1_EUR),
                                        dplyr::select(SIRF_JPY_IMP_LVIX, Upper_1_JPY, IRDJPYSPOT, Lower_1_JPY),
                                        dplyr::select(SIRF_GBP_IMP_LVIX, Upper_1_GBP, IRDGBPSPOT, Lower_1_GBP),
                                        dplyr::select(SIRF_ROB1_USD_IMP_LVIX, Upper_1_USD, IRDUSDSPOT, Lower_1_USD),
                                        dplyr::select(SIRF_ROB1_EUR_IMP_LVIX, Upper_1_EUR, IRDEURSPOT, Lower_1_EUR),
                                        dplyr::select(SIRF_ROB1_JPY_IMP_LVIX, Upper_1_JPY, IRDJPYSPOT, Lower_1_JPY),
                                        dplyr::select(SIRF_ROB1_GBP_IMP_LVIX, Upper_1_GBP, IRDGBPSPOT, Lower_1_GBP))

colnames(g_SIRF_ROB1_IMP_LVIX_RESP_IRD)[15] <- "IRDUSDSPOT_ROB1"
colnames(g_SIRF_ROB1_IMP_LVIX_RESP_IRD)[18] <- "IRDEURSPOT_ROB1"
colnames(g_SIRF_ROB1_IMP_LVIX_RESP_IRD)[21] <- "IRDJPYSPOT_ROB1"
colnames(g_SIRF_ROB1_IMP_LVIX_RESP_IRD)[24] <- "IRDGBPSPOT_ROB1"
colnames(g_SIRF_ROB1_IMP_LVIX_RESP_IRD)[14] <- "Upper_1_USD_ROB1"
colnames(g_SIRF_ROB1_IMP_LVIX_RESP_IRD)[16] <- "Lower_1_USD_ROB1"
colnames(g_SIRF_ROB1_IMP_LVIX_RESP_IRD)[17] <- "Upper_1_EUR_ROB1"
colnames(g_SIRF_ROB1_IMP_LVIX_RESP_IRD)[19] <- "Lower_1_EUR_ROB1"
colnames(g_SIRF_ROB1_IMP_LVIX_RESP_IRD)[20] <- "Upper_1_JPY_ROB1"
colnames(g_SIRF_ROB1_IMP_LVIX_RESP_IRD)[22] <- "Lower_1_JPY_ROB1"
colnames(g_SIRF_ROB1_IMP_LVIX_RESP_IRD)[23] <- "Upper_1_GBP_ROB1"
colnames(g_SIRF_ROB1_IMP_LVIX_RESP_IRD)[25] <- "Lower_1_GBP_ROB1"

g1_SIRF_ROB1_IMP_LVIX_RESP_IRD <-
  ggplot(g_SIRF_ROB1_IMP_LVIX_RESP_IRD, aes(x = Steps)) + 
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
  geom_line(aes(y = Upper_1_USD_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = IRDUSDSPOT_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_1_USD_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_1_EUR_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = IRDEURSPOT_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_1_EUR_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_1_JPY_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = IRDJPYSPOT_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_1_JPY_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_1_GBP_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = IRDGBPSPOT_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_1_GBP_ROB1, color = "black"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_1_USD_ROB1, ymax = Upper_1_USD_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_1_EUR_ROB1, ymax = Upper_1_EUR_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_1_JPY_ROB1, ymax = Upper_1_JPY_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_1_GBP_ROB1, ymax = Upper_1_GBP_ROB1), fill = "black", alpha = 1/30) +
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
                                 "USD_ROB1", "USD_ROB1", "USD_ROB1", "EUR_ROB1", "EUR_ROB1", "EUR_ROB1",
                                 "JPY_ROB1", "JPY_ROB1", "JPY_ROB1", "GBP_ROB1", "GBP_ROB1", "GBP_ROB1")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10", size = 15),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 15)) + 
  ggtitle(expression(paste("Interest rate differential (", italic("IRD"[i]), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# RESPONSE LER ####

g_SIRF_ROB1_IMP_LVIX_RESP_LER <- cbind(dplyr::select(SIRF_USD_IMP_LVIX, Steps, Upper_4_USD, LUSDCHF, Lower_4_USD),
                                        dplyr::select(SIRF_EUR_IMP_LVIX, Upper_4_EUR, LEURCHF, Lower_4_EUR),
                                        dplyr::select(SIRF_JPY_IMP_LVIX, Upper_4_JPY, LJPYCHF, Lower_4_JPY),
                                        dplyr::select(SIRF_GBP_IMP_LVIX, Upper_4_GBP, LGBPCHF, Lower_4_GBP),
                                        dplyr::select(SIRF_ROB1_USD_IMP_LVIX, Upper_3_USD, LUSDCHF, Lower_3_USD),
                                        dplyr::select(SIRF_ROB1_EUR_IMP_LVIX, Upper_3_EUR, LEURCHF, Lower_3_EUR),
                                        dplyr::select(SIRF_ROB1_JPY_IMP_LVIX, Upper_3_JPY, LJPYCHF, Lower_3_JPY),
                                        dplyr::select(SIRF_ROB1_GBP_IMP_LVIX, Upper_3_GBP, LGBPCHF, Lower_3_GBP))

colnames(g_SIRF_ROB1_IMP_LVIX_RESP_LER)[15] <- "LUSDCHF_ROB1"
colnames(g_SIRF_ROB1_IMP_LVIX_RESP_LER)[18] <- "LEURCHF_ROB1"
colnames(g_SIRF_ROB1_IMP_LVIX_RESP_LER)[21] <- "LJPYCHF_ROB1"
colnames(g_SIRF_ROB1_IMP_LVIX_RESP_LER)[24] <- "LGBPCHF_ROB1"

g1_SIRF_ROB1_IMP_LVIX_RESP_LER <-
  ggplot(g_SIRF_ROB1_IMP_LVIX_RESP_LER, aes(x = Steps)) + 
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
  geom_line(aes(y = Upper_3_USD, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LUSDCHF_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_USD, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_EUR, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LEURCHF_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_EUR, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_JPY, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LJPYCHF_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_JPY, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_GBP, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LGBPCHF_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_GBP, color = "black"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_USD, ymax = Upper_3_USD), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_EUR, ymax = Upper_3_EUR), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_JPY, ymax = Upper_3_JPY), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_GBP, ymax = Upper_3_GBP), fill = "black", alpha = 1/30) +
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
                                 "USD_ROB1", "USD_ROB1", "USD_ROB1", "EUR_ROB1", "EUR_ROB1", "EUR_ROB1",
                                 "JPY_ROB1", "JPY_ROB1", "JPY_ROB1", "GBP_ROB1", "GBP_ROB1", "GBP_ROB1")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10", size = 15),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 15)) + 
  ggtitle(expression(paste("Exchange rate (", italic("ER"[i]), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# RESPONSE LFSM ####

g_SIRF_ROB1_IMP_LVIX_RESP_LFSM <- cbind(dplyr::select(SIRF_USD_IMP_LVIX, Steps, Upper_5_USD, LSMUSD_USD, Lower_5_USD),
                                         dplyr::select(SIRF_EUR_IMP_LVIX, Upper_5_EUR, LSMEUR_EUR, Lower_5_EUR),
                                         dplyr::select(SIRF_JPY_IMP_LVIX, Upper_5_JPY, LSMJPY_JPY, Lower_5_JPY),
                                         dplyr::select(SIRF_GBP_IMP_LVIX, Upper_5_GBP, LSMGBP_GBP, Lower_5_GBP),
                                         dplyr::select(SIRF_ROB1_USD_IMP_LVIX, Upper_4_USD, LSMUSD_USD, Lower_4_USD),
                                         dplyr::select(SIRF_ROB1_EUR_IMP_LVIX, Upper_4_EUR, LSMEUR_EUR, Lower_4_EUR),
                                         dplyr::select(SIRF_ROB1_JPY_IMP_LVIX, Upper_4_JPY, LSMJPY_JPY, Lower_4_JPY),
                                         dplyr::select(SIRF_ROB1_GBP_IMP_LVIX, Upper_4_GBP, LSMGBP_GBP, Lower_4_GBP))

colnames(g_SIRF_ROB1_IMP_LVIX_RESP_LFSM)[15] <- "LSMUSD_USD_ROB1"
colnames(g_SIRF_ROB1_IMP_LVIX_RESP_LFSM)[18] <- "LSMEUR_EUR_ROB1"
colnames(g_SIRF_ROB1_IMP_LVIX_RESP_LFSM)[21] <- "LSMJPY_JPY_ROB1"
colnames(g_SIRF_ROB1_IMP_LVIX_RESP_LFSM)[24] <- "LSMGBP_GBP_ROB1"

g1_SIRF_ROB1_IMP_LVIX_RESP_LFSM <-
  ggplot(g_SIRF_ROB1_IMP_LVIX_RESP_LFSM, aes(x = Steps)) + 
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
  geom_line(aes(y = Upper_4_USD, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSMUSD_USD_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_4_USD, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_4_EUR, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSMEUR_EUR_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_4_EUR, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_4_JPY, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSMJPY_JPY_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_4_JPY, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_4_GBP, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSMGBP_GBP_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_4_GBP, color = "black"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_4_USD, ymax = Upper_4_USD), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_4_EUR, ymax = Upper_4_EUR), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_4_JPY, ymax = Upper_4_JPY), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_4_GBP, ymax = Upper_4_GBP), fill = "black", alpha = 1/30) +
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
                                 "USD_ROB1", "USD_ROB1", "USD_ROB1", "EUR_ROB1", "EUR_ROB1", "EUR_ROB1",
                                 "JPY_ROB1", "JPY_ROB1", "JPY_ROB1", "GBP_ROB1", "GBP_ROB1", "GBP_ROB1")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10", size = 15),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 15)) + 
  ggtitle(expression(paste("Foreign stock market (", italic("FSM"[i]), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# RESPONSE LSM ####

g_SIRF_ROB1_IMP_LVIX_RESP_LSM <- cbind(dplyr::select(SIRF_USD_IMP_LVIX, Steps, Upper_6_USD, LSM_USD, Lower_6_USD),
                                        dplyr::select(SIRF_EUR_IMP_LVIX, Upper_6_EUR, LSM_EUR, Lower_6_EUR),
                                        dplyr::select(SIRF_JPY_IMP_LVIX, Upper_6_JPY, LSM_JPY, Lower_6_JPY),
                                        dplyr::select(SIRF_GBP_IMP_LVIX, Upper_6_GBP, LSM_GBP, Lower_6_GBP),
                                        dplyr::select(SIRF_ROB1_USD_IMP_LVIX, Upper_5_USD, LSM_USD, Lower_5_USD),
                                        dplyr::select(SIRF_ROB1_EUR_IMP_LVIX, Upper_5_EUR, LSM_EUR, Lower_5_EUR),
                                        dplyr::select(SIRF_ROB1_JPY_IMP_LVIX, Upper_5_JPY, LSM_JPY, Lower_5_JPY),
                                        dplyr::select(SIRF_ROB1_GBP_IMP_LVIX, Upper_5_GBP, LSM_GBP, Lower_5_GBP))

colnames(g_SIRF_ROB1_IMP_LVIX_RESP_LSM)[15] <- "LSM_USD_ROB1"
colnames(g_SIRF_ROB1_IMP_LVIX_RESP_LSM)[18] <- "LSM_EUR_ROB1"
colnames(g_SIRF_ROB1_IMP_LVIX_RESP_LSM)[21] <- "LSM_JPY_ROB1"
colnames(g_SIRF_ROB1_IMP_LVIX_RESP_LSM)[24] <- "LSM_GBP_ROB1"
colnames(g_SIRF_ROB1_IMP_LVIX_RESP_LSM)[14] <- "Upper_5_USD_ROB1"
colnames(g_SIRF_ROB1_IMP_LVIX_RESP_LSM)[16] <- "Lower_5_USD_ROB1"
colnames(g_SIRF_ROB1_IMP_LVIX_RESP_LSM)[17] <- "Upper_5_EUR_ROB1"
colnames(g_SIRF_ROB1_IMP_LVIX_RESP_LSM)[19] <- "Lower_5_EUR_ROB1"
colnames(g_SIRF_ROB1_IMP_LVIX_RESP_LSM)[20] <- "Upper_5_JPY_ROB1"
colnames(g_SIRF_ROB1_IMP_LVIX_RESP_LSM)[22] <- "Lower_5_JPY_ROB1"
colnames(g_SIRF_ROB1_IMP_LVIX_RESP_LSM)[23] <- "Upper_5_GBP_ROB1"
colnames(g_SIRF_ROB1_IMP_LVIX_RESP_LSM)[25] <- "Lower_5_GBP_ROB1"

g1_SIRF_ROB1_IMP_LVIX_RESP_LSM <-
  ggplot(g_SIRF_ROB1_IMP_LVIX_RESP_LSM, aes(x = Steps)) + 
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
  geom_line(aes(y = Upper_5_USD_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSM_USD_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_5_USD_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_5_EUR_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSM_EUR_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_5_EUR_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_5_JPY_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSM_JPY_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_5_JPY_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_5_GBP_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSM_GBP_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_5_GBP_ROB1, color = "black"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_5_USD_ROB1, ymax = Upper_5_USD_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_5_EUR_ROB1, ymax = Upper_5_EUR_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_5_JPY_ROB1, ymax = Upper_5_JPY_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_5_GBP_ROB1, ymax = Upper_5_GBP_ROB1), fill = "black", alpha = 1/30) +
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
                                 "USD_ROB1", "USD_ROB1", "USD_ROB1", "EUR_ROB1", "EUR_ROB1", "EUR_ROB1",
                                 "JPY_ROB1", "JPY_ROB1", "JPY_ROB1", "GBP_ROB1", "GBP_ROB1", "GBP_ROB1")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10", size = 15),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 15)) + 
  ggtitle(expression(paste("Swiss stock market (", italic("SM"), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# EXTRACT LEGEND ####

gSIRF_ROB1_LVIX_legend <- 
  ggplot(g_SIRF_ROB1_IMP_LVIX_RESP_LSM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_6_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LSM_USD, color = "black"), size = 1) +
  scale_colour_manual("", values = c("red", "black"),
                      breaks = c("red", "black"),
                      labels = c(expression(paste("With ", italic("CT"))), 
                                 expression(paste("Without ", italic("CT"))))) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  theme(text = element_text(family = "LM Roman 10", size = 15),
        legend.position = "bottom", legend.direction = "horizontal",
        legend.background = element_blank(),
        legend.margin = margin(t = 0, unit='cm'),
        panel.grid.minor = element_blank(),
        axis.title = element_blank(),
        legend.text = element_text(size = 15),
        plot.title = element_text(hjust = 0.5, size = 15)) + 
  ggtitle(expression(paste("Foreign stock market (", italic("FSM"[i]), ")")))

gSIRF_ROB1_LVIX_legend <- get_legend(gSIRF_ROB1_LVIX_legend)

# MERGE PLOTS ####

gSIRF_ROB1_LVIX_temp1 <- plot_grid(g1_SIRF_ROB1_IMP_LVIX_RESP_IRD, g1_SIRF_ROB1_IMP_LVIX_RESP_LER, ncol = 2, align = "hv")
gSIRF_ROB1_LVIX_temp2 <- plot_grid(g1_SIRF_ROB1_IMP_LVIX_RESP_LFSM, g1_SIRF_ROB1_IMP_LVIX_RESP_LSM, ncol = 2, align = "hv")
gSIRF_ROB1_LVIX_NL <- plot_grid(gSIRF_ROB1_LVIX_temp1, gSIRF_ROB1_LVIX_temp2, ncol = 1)
gSIRF_ROB1_LVIX <- plot_grid(gSIRF_ROB1_LVIX_NL, gSIRF_ROB1_LVIX_legend, ncol = 1, rel_heights = c(1, 0.05))
title <- ggdraw() + draw_label(substitute(paste(bold("Impulse = "), italic("VIX"))), size = 15, 
                               fontfamily = "LM Roman 10", x = 0.53)
gSIRF_ROB1_LVIX <- plot_grid(title, gSIRF_ROB1_LVIX, ncol = 1, rel_heights = c(0.05, 1))
gSIRF_ROB1_LVIX_NL <- plot_grid(title, gSIRF_ROB1_LVIX_NL, ncol = 1, rel_heights = c(0.05, 1))
print(gSIRF_ROB1_LVIX)
ggsave(filename = "gSIRF_ROB1_LVIX.png", gSIRF_ROB1_LVIX,
       width = 10, height = 5, dpi = 600, units = "in", device='png')

gSIRF_ROB1_LVIX_GL <- plot_grid(g1_SIRF_ROB1_IMP_LVIX_RESP_IRD, g1_SIRF_ROB1_IMP_LVIX_RESP_LER, 
                                 g1_SIRF_ROB1_IMP_LVIX_RESP_LFSM, g1_SIRF_ROB1_IMP_LVIX_RESP_LSM,
                                 ncol = 1, align = "hv")
gSIRF_ROB1_LVIX_GL_NL <- gSIRF_ROB1_LVIX_GL
gSIRF_ROB1_LVIX_GL <- plot_grid(gSIRF_ROB1_LVIX_GL, gSIRF_ROB1_LVIX_legend, ncol = 1, rel_heights = c(1, 0.05))
gSIRF_ROB1_LVIX_GL <- plot_grid(title, gSIRF_ROB1_LVIX_GL, ncol = 1, rel_heights = c(0.05, 1))
gSIRF_ROB1_LVIX_GL_NL <- plot_grid(title, gSIRF_ROB1_LVIX_GL_NL, ncol = 1, rel_heights = c(0.05, 1))
print(gSIRF_ROB1_LVIX_GL)
ggsave(filename = "gSIRF_ROB1_LVIX_GL.png", gSIRF_ROB1_LVIX_GL,
       width = 5, height = 10, dpi = 600, units = "in", device='png')

## IMPULSE LER ####
## WITH AND WITHOUT LCTR ####
# RESPONSE IRD ####

g_SIRF_ROB1_IMP_LER_RESP_IRD <- cbind(dplyr::select(SIRF_USD_IMP_LUSDCHF, Steps, Upper_1_USD, IRDUSDSPOT, Lower_1_USD),
                                       dplyr::select(SIRF_EUR_IMP_LEURCHF, Upper_1_EUR, IRDEURSPOT, Lower_1_EUR),
                                       dplyr::select(SIRF_JPY_IMP_LJPYCHF, Upper_1_JPY, IRDJPYSPOT, Lower_1_JPY),
                                       dplyr::select(SIRF_GBP_IMP_LGBPCHF, Upper_1_GBP, IRDGBPSPOT, Lower_1_GBP),
                                       dplyr::select(SIRF_ROB1_USD_IMP_LUSDCHF, Upper_1_USD, IRDUSDSPOT, Lower_1_USD),
                                       dplyr::select(SIRF_ROB1_EUR_IMP_LEURCHF, Upper_1_EUR, IRDEURSPOT, Lower_1_EUR),
                                       dplyr::select(SIRF_ROB1_JPY_IMP_LJPYCHF, Upper_1_JPY, IRDJPYSPOT, Lower_1_JPY),
                                       dplyr::select(SIRF_ROB1_GBP_IMP_LGBPCHF, Upper_1_GBP, IRDGBPSPOT, Lower_1_GBP))

colnames(g_SIRF_ROB1_IMP_LER_RESP_IRD)[15] <- "IRDUSDSPOT_ROB1"
colnames(g_SIRF_ROB1_IMP_LER_RESP_IRD)[18] <- "IRDEURSPOT_ROB1"
colnames(g_SIRF_ROB1_IMP_LER_RESP_IRD)[21] <- "IRDJPYSPOT_ROB1"
colnames(g_SIRF_ROB1_IMP_LER_RESP_IRD)[24] <- "IRDGBPSPOT_ROB1"
colnames(g_SIRF_ROB1_IMP_LER_RESP_IRD)[14] <- "Upper_1_USD_ROB1"
colnames(g_SIRF_ROB1_IMP_LER_RESP_IRD)[16] <- "Lower_1_USD_ROB1"
colnames(g_SIRF_ROB1_IMP_LER_RESP_IRD)[17] <- "Upper_1_EUR_ROB1"
colnames(g_SIRF_ROB1_IMP_LER_RESP_IRD)[19] <- "Lower_1_EUR_ROB1"
colnames(g_SIRF_ROB1_IMP_LER_RESP_IRD)[20] <- "Upper_1_JPY_ROB1"
colnames(g_SIRF_ROB1_IMP_LER_RESP_IRD)[22] <- "Lower_1_JPY_ROB1"
colnames(g_SIRF_ROB1_IMP_LER_RESP_IRD)[23] <- "Upper_1_GBP_ROB1"
colnames(g_SIRF_ROB1_IMP_LER_RESP_IRD)[25] <- "Lower_1_GBP_ROB1"

g1_SIRF_ROB1_IMP_LER_RESP_IRD <-
  ggplot(g_SIRF_ROB1_IMP_LER_RESP_IRD, aes(x = Steps)) + 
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
  geom_line(aes(y = Upper_1_USD_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = IRDUSDSPOT_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_1_USD_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_1_EUR_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = IRDEURSPOT_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_1_EUR_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_1_JPY_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = IRDJPYSPOT_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_1_JPY_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_1_GBP_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = IRDGBPSPOT_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_1_GBP_ROB1, color = "black"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_1_USD_ROB1, ymax = Upper_1_USD_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_1_EUR_ROB1, ymax = Upper_1_EUR_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_1_JPY_ROB1, ymax = Upper_1_JPY_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_1_GBP_ROB1, ymax = Upper_1_GBP_ROB1), fill = "black", alpha = 1/30) +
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
                                 "USD_ROB1", "USD_ROB1", "USD_ROB1", "EUR_ROB1", "EUR_ROB1", "EUR_ROB1",
                                 "JPY_ROB1", "JPY_ROB1", "JPY_ROB1", "GBP_ROB1", "GBP_ROB1", "GBP_ROB1")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10", size = 15),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 15)) + 
  ggtitle(expression(paste("Interest rate differential (", italic("IRD"[i]), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# RESPONSE LVIX ####

g_SIRF_ROB1_IMP_LER_RESP_LVIX <- cbind(dplyr::select(SIRF_USD_IMP_LUSDCHF, Steps, Upper_2_USD, LVIX_USD, Lower_2_USD),
                                        dplyr::select(SIRF_EUR_IMP_LEURCHF, Upper_2_EUR, LVIX_EUR, Lower_2_EUR),
                                        dplyr::select(SIRF_JPY_IMP_LJPYCHF, Upper_2_JPY, LVIX_JPY, Lower_2_JPY),
                                        dplyr::select(SIRF_GBP_IMP_LGBPCHF, Upper_2_GBP, LVIX_GBP, Lower_2_GBP),
                                        dplyr::select(SIRF_ROB1_USD_IMP_LUSDCHF, Upper_2_USD, LVIX_USD, Lower_2_USD),
                                        dplyr::select(SIRF_ROB1_EUR_IMP_LEURCHF, Upper_2_EUR, LVIX_EUR, Lower_2_EUR),
                                        dplyr::select(SIRF_ROB1_JPY_IMP_LJPYCHF, Upper_2_JPY, LVIX_JPY, Lower_2_JPY),
                                        dplyr::select(SIRF_ROB1_GBP_IMP_LGBPCHF, Upper_2_GBP, LVIX_GBP, Lower_2_GBP))

colnames(g_SIRF_ROB1_IMP_LER_RESP_LVIX)[15] <- "LVIX_USD_ROB1"
colnames(g_SIRF_ROB1_IMP_LER_RESP_LVIX)[18] <- "LVIX_EUR_ROB1"
colnames(g_SIRF_ROB1_IMP_LER_RESP_LVIX)[21] <- "LVIX_JPY_ROB1"
colnames(g_SIRF_ROB1_IMP_LER_RESP_LVIX)[24] <- "LVIX_GBP_ROB1"
colnames(g_SIRF_ROB1_IMP_LER_RESP_LVIX)[14] <- "Upper_2_USD_ROB1"
colnames(g_SIRF_ROB1_IMP_LER_RESP_LVIX)[16] <- "Lower_2_USD_ROB1"
colnames(g_SIRF_ROB1_IMP_LER_RESP_LVIX)[17] <- "Upper_2_EUR_ROB1"
colnames(g_SIRF_ROB1_IMP_LER_RESP_LVIX)[19] <- "Lower_2_EUR_ROB1"
colnames(g_SIRF_ROB1_IMP_LER_RESP_LVIX)[20] <- "Upper_2_JPY_ROB1"
colnames(g_SIRF_ROB1_IMP_LER_RESP_LVIX)[22] <- "Lower_2_JPY_ROB1"
colnames(g_SIRF_ROB1_IMP_LER_RESP_LVIX)[23] <- "Upper_2_GBP_ROB1"
colnames(g_SIRF_ROB1_IMP_LER_RESP_LVIX)[25] <- "Lower_2_GBP_ROB1"

g1_SIRF_ROB1_IMP_LER_RESP_LVIX <-
  ggplot(g_SIRF_ROB1_IMP_LER_RESP_LVIX, aes(x = Steps)) + 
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
  geom_line(aes(y = Upper_2_USD_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LVIX_USD_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_2_USD_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_2_EUR_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LVIX_EUR_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_2_EUR_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_2_JPY_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LVIX_JPY_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_2_JPY_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_2_GBP_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LVIX_GBP_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_2_GBP_ROB1, color = "black"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_2_USD_ROB1, ymax = Upper_2_USD_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_2_EUR_ROB1, ymax = Upper_2_EUR_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_2_JPY_ROB1, ymax = Upper_2_JPY_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_2_GBP_ROB1, ymax = Upper_2_GBP_ROB1), fill = "black", alpha = 1/30) +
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
                                 "USD_ROB1", "USD_ROB1", "USD_ROB1", "EUR_ROB1", "EUR_ROB1", "EUR_ROB1",
                                 "JPY_ROB1", "JPY_ROB1", "JPY_ROB1", "GBP_ROB1", "GBP_ROB1", "GBP_ROB1")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10", size = 15),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 15)) + 
  ggtitle(expression(paste("Market sentiment (", italic("VIX"), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# RESPONSE LFSM ####

g_SIRF_ROB1_IMP_LER_RESP_LFSM <- cbind(dplyr::select(SIRF_USD_IMP_LUSDCHF, Steps, Upper_5_USD, LSMUSD_USD, Lower_5_USD),
                                        dplyr::select(SIRF_EUR_IMP_LEURCHF, Upper_5_EUR, LSMEUR_EUR, Lower_5_EUR),
                                        dplyr::select(SIRF_JPY_IMP_LJPYCHF, Upper_5_JPY, LSMJPY_JPY, Lower_5_JPY),
                                        dplyr::select(SIRF_GBP_IMP_LGBPCHF, Upper_5_GBP, LSMGBP_GBP, Lower_5_GBP),
                                        dplyr::select(SIRF_ROB1_USD_IMP_LUSDCHF, Upper_4_USD, LSMUSD_USD, Lower_4_USD),
                                        dplyr::select(SIRF_ROB1_EUR_IMP_LEURCHF, Upper_4_EUR, LSMEUR_EUR, Lower_4_EUR),
                                        dplyr::select(SIRF_ROB1_JPY_IMP_LJPYCHF, Upper_4_JPY, LSMJPY_JPY, Lower_4_JPY),
                                        dplyr::select(SIRF_ROB1_GBP_IMP_LGBPCHF, Upper_4_GBP, LSMGBP_GBP, Lower_4_GBP))

colnames(g_SIRF_ROB1_IMP_LER_RESP_LFSM)[15] <- "LSMUSD_USD_ROB1"
colnames(g_SIRF_ROB1_IMP_LER_RESP_LFSM)[18] <- "LSMEUR_EUR_ROB1"
colnames(g_SIRF_ROB1_IMP_LER_RESP_LFSM)[21] <- "LSMJPY_JPY_ROB1"
colnames(g_SIRF_ROB1_IMP_LER_RESP_LFSM)[24] <- "LSMGBP_GBP_ROB1"

g1_SIRF_ROB1_IMP_LER_RESP_LFSM <-
  ggplot(g_SIRF_ROB1_IMP_LER_RESP_LFSM, aes(x = Steps)) + 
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
  geom_line(aes(y = Upper_4_USD, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSMUSD_USD_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_4_USD, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_4_EUR, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSMEUR_EUR_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_4_EUR, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_4_JPY, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSMJPY_JPY_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_4_JPY, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_4_GBP, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSMGBP_GBP_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_4_GBP, color = "black"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_4_USD, ymax = Upper_4_USD), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_4_EUR, ymax = Upper_4_EUR), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_4_JPY, ymax = Upper_4_JPY), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_4_GBP, ymax = Upper_4_GBP), fill = "black", alpha = 1/30) +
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
                                 "USD_ROB1", "USD_ROB1", "USD_ROB1", "EUR_ROB1", "EUR_ROB1", "EUR_ROB1",
                                 "JPY_ROB1", "JPY_ROB1", "JPY_ROB1", "GBP_ROB1", "GBP_ROB1", "GBP_ROB1")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10", size = 15),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 15)) + 
  ggtitle(expression(paste("Foreign stock market (", italic("FSM"[i]), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# RESPONSE LSM ####

g_SIRF_ROB1_IMP_LER_RESP_LSM <- cbind(dplyr::select(SIRF_USD_IMP_LUSDCHF, Steps, Upper_6_USD, LSM_USD, Lower_6_USD),
                                       dplyr::select(SIRF_EUR_IMP_LEURCHF, Upper_6_EUR, LSM_EUR, Lower_6_EUR),
                                       dplyr::select(SIRF_JPY_IMP_LJPYCHF, Upper_6_JPY, LSM_JPY, Lower_6_JPY),
                                       dplyr::select(SIRF_GBP_IMP_LGBPCHF, Upper_6_GBP, LSM_GBP, Lower_6_GBP),
                                       dplyr::select(SIRF_ROB1_USD_IMP_LUSDCHF, Upper_5_USD, LSM_USD, Lower_5_USD),
                                       dplyr::select(SIRF_ROB1_EUR_IMP_LEURCHF, Upper_5_EUR, LSM_EUR, Lower_5_EUR),
                                       dplyr::select(SIRF_ROB1_JPY_IMP_LJPYCHF, Upper_5_JPY, LSM_JPY, Lower_5_JPY),
                                       dplyr::select(SIRF_ROB1_GBP_IMP_LGBPCHF, Upper_5_GBP, LSM_GBP, Lower_5_GBP))

colnames(g_SIRF_ROB1_IMP_LER_RESP_LSM)[15] <- "LSM_USD_ROB1"
colnames(g_SIRF_ROB1_IMP_LER_RESP_LSM)[18] <- "LSM_EUR_ROB1"
colnames(g_SIRF_ROB1_IMP_LER_RESP_LSM)[21] <- "LSM_JPY_ROB1"
colnames(g_SIRF_ROB1_IMP_LER_RESP_LSM)[24] <- "LSM_GBP_ROB1"
colnames(g_SIRF_ROB1_IMP_LER_RESP_LSM)[14] <- "Upper_5_USD_ROB1"
colnames(g_SIRF_ROB1_IMP_LER_RESP_LSM)[16] <- "Lower_5_USD_ROB1"
colnames(g_SIRF_ROB1_IMP_LER_RESP_LSM)[17] <- "Upper_5_EUR_ROB1"
colnames(g_SIRF_ROB1_IMP_LER_RESP_LSM)[19] <- "Lower_5_EUR_ROB1"
colnames(g_SIRF_ROB1_IMP_LER_RESP_LSM)[20] <- "Upper_5_JPY_ROB1"
colnames(g_SIRF_ROB1_IMP_LER_RESP_LSM)[22] <- "Lower_5_JPY_ROB1"
colnames(g_SIRF_ROB1_IMP_LER_RESP_LSM)[23] <- "Upper_5_GBP_ROB1"
colnames(g_SIRF_ROB1_IMP_LER_RESP_LSM)[25] <- "Lower_5_GBP_ROB1"

g1_SIRF_ROB1_IMP_LER_RESP_LSM <-
  ggplot(g_SIRF_ROB1_IMP_LER_RESP_LSM, aes(x = Steps)) + 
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
  geom_line(aes(y = Upper_5_USD_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSM_USD_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_5_USD_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_5_EUR_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSM_EUR_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_5_EUR_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_5_JPY_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSM_JPY_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_5_JPY_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_5_GBP_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSM_GBP_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_5_GBP_ROB1, color = "black"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_5_USD_ROB1, ymax = Upper_5_USD_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_5_EUR_ROB1, ymax = Upper_5_EUR_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_5_JPY_ROB1, ymax = Upper_5_JPY_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_5_GBP_ROB1, ymax = Upper_5_GBP_ROB1), fill = "black", alpha = 1/30) +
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
                                 "USD_ROB1", "USD_ROB1", "USD_ROB1", "EUR_ROB1", "EUR_ROB1", "EUR_ROB1",
                                 "JPY_ROB1", "JPY_ROB1", "JPY_ROB1", "GBP_ROB1", "GBP_ROB1", "GBP_ROB1")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10", size = 15),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 15)) + 
  ggtitle(expression(paste("Swiss stock market (", italic("SM"), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# EXTRACT LEGEND ####

gSIRF_ROB1_LER_legend <- 
  ggplot(g_SIRF_ROB1_IMP_LER_RESP_LSM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_6_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LSM_USD, color = "black"), size = 1) +
  scale_colour_manual("", values = c("red", "black"),
                      breaks = c("red", "black"),
                      labels = c(expression(paste("With ", italic("CT"))), 
                                 expression(paste("Without ", italic("CT"))))) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  theme(text = element_text(family = "LM Roman 10", size = 15),
        legend.position = "bottom", legend.direction = "horizontal",
        legend.background = element_blank(),
        legend.margin = margin(t = 0, unit='cm'),
        panel.grid.minor = element_blank(),
        axis.title = element_blank(),
        legend.text = element_text(size = 15),
        plot.title = element_text(hjust = 0.5, size = 15)) + 
  ggtitle(expression(paste("Foreign stock market (", italic("FSM"[i]), ")")))

gSIRF_ROB1_LER_legend <- get_legend(gSIRF_ROB1_LER_legend)

# MERGE PLOTS ####

gSIRF_ROB1_LER_temp1 <- plot_grid(g1_SIRF_ROB1_IMP_LER_RESP_IRD, g1_SIRF_ROB1_IMP_LER_RESP_LVIX, ncol = 2, align = "hv")
gSIRF_ROB1_LER_temp2 <- plot_grid(g1_SIRF_ROB1_IMP_LER_RESP_LFSM, g1_SIRF_ROB1_IMP_LER_RESP_LSM, ncol = 2, align = "hv")
gSIRF_ROB1_LER_NL <- plot_grid(gSIRF_ROB1_LER_temp1, gSIRF_ROB1_LER_temp2, ncol = 1)
gSIRF_ROB1_LER <- plot_grid(gSIRF_ROB1_LER_NL, gSIRF_ROB1_LER_legend, ncol = 1, rel_heights = c(1, 0.05))
title <- ggdraw() + draw_label(substitute(paste(bold("Impulse = "), italic("ER"[i]))), size = 15, 
                               fontfamily = "LM Roman 10", x = 0.51)
gSIRF_ROB1_LER <- plot_grid(title, gSIRF_ROB1_LER, ncol = 1, rel_heights = c(0.05, 1))
gSIRF_ROB1_LER_NL <- plot_grid(title, gSIRF_ROB1_LER_NL, ncol = 1, rel_heights = c(0.05, 1))
print(gSIRF_ROB1_LER)
ggsave(filename = "gSIRF_ROB1_LER.png", gSIRF_ROB1_LER,
       width = 10, height = 5, dpi = 600, units = "in", device='png')

gSIRF_ROB1_LER_GL <- plot_grid(g1_SIRF_ROB1_IMP_LER_RESP_IRD, g1_SIRF_ROB1_IMP_LER_RESP_LVIX, 
                                g1_SIRF_ROB1_IMP_LER_RESP_LFSM, g1_SIRF_ROB1_IMP_LER_RESP_LSM,
                                ncol = 1, align = "hv")
gSIRF_ROB1_LER_GL_NL <- gSIRF_ROB1_LER_GL
gSIRF_ROB1_LER_GL <- plot_grid(gSIRF_ROB1_LER_GL, gSIRF_ROB1_LER_legend, ncol = 1, rel_heights = c(1, 0.05))
gSIRF_ROB1_LER_GL <- plot_grid(title, gSIRF_ROB1_LER_GL, ncol = 1, rel_heights = c(0.05, 1))
gSIRF_ROB1_LER_GL_NL <- plot_grid(title, gSIRF_ROB1_LER_GL_NL, ncol = 1, rel_heights = c(0.05, 1))
print(gSIRF_ROB1_LER_GL)
ggsave(filename = "gSIRF_ROB1_LER_GL.png", gSIRF_ROB1_LER_GL,
       width = 5, height = 10, dpi = 600, units = "in", device='png')

## IMPULSE LFSM ####
## WITH AND WITHOUT LCTR ####
# RESPONSE IRD ####

g_SIRF_ROB1_IMP_LFSM_RESP_IRD <- cbind(dplyr::select(SIRF_USD_IMP_LSMUSD, Steps, Upper_1_USD, IRDUSDSPOT, Lower_1_USD),
                                        dplyr::select(SIRF_EUR_IMP_LSMEUR, Upper_1_EUR, IRDEURSPOT, Lower_1_EUR),
                                        dplyr::select(SIRF_JPY_IMP_LSMJPY, Upper_1_JPY, IRDJPYSPOT, Lower_1_JPY),
                                        dplyr::select(SIRF_GBP_IMP_LSMGBP, Upper_1_GBP, IRDGBPSPOT, Lower_1_GBP),
                                        dplyr::select(SIRF_ROB1_USD_IMP_LSMUSD, Upper_1_USD, IRDUSDSPOT, Lower_1_USD),
                                        dplyr::select(SIRF_ROB1_EUR_IMP_LSMEUR, Upper_1_EUR, IRDEURSPOT, Lower_1_EUR),
                                        dplyr::select(SIRF_ROB1_JPY_IMP_LSMJPY, Upper_1_JPY, IRDJPYSPOT, Lower_1_JPY),
                                        dplyr::select(SIRF_ROB1_GBP_IMP_LSMGBP, Upper_1_GBP, IRDGBPSPOT, Lower_1_GBP))

colnames(g_SIRF_ROB1_IMP_LFSM_RESP_IRD)[15] <- "IRDUSDSPOT_ROB1"
colnames(g_SIRF_ROB1_IMP_LFSM_RESP_IRD)[18] <- "IRDEURSPOT_ROB1"
colnames(g_SIRF_ROB1_IMP_LFSM_RESP_IRD)[21] <- "IRDJPYSPOT_ROB1"
colnames(g_SIRF_ROB1_IMP_LFSM_RESP_IRD)[24] <- "IRDGBPSPOT_ROB1"
colnames(g_SIRF_ROB1_IMP_LFSM_RESP_IRD)[14] <- "Upper_1_USD_ROB1"
colnames(g_SIRF_ROB1_IMP_LFSM_RESP_IRD)[16] <- "Lower_1_USD_ROB1"
colnames(g_SIRF_ROB1_IMP_LFSM_RESP_IRD)[17] <- "Upper_1_EUR_ROB1"
colnames(g_SIRF_ROB1_IMP_LFSM_RESP_IRD)[19] <- "Lower_1_EUR_ROB1"
colnames(g_SIRF_ROB1_IMP_LFSM_RESP_IRD)[20] <- "Upper_1_JPY_ROB1"
colnames(g_SIRF_ROB1_IMP_LFSM_RESP_IRD)[22] <- "Lower_1_JPY_ROB1"
colnames(g_SIRF_ROB1_IMP_LFSM_RESP_IRD)[23] <- "Upper_1_GBP_ROB1"
colnames(g_SIRF_ROB1_IMP_LFSM_RESP_IRD)[25] <- "Lower_1_GBP_ROB1"

g1_SIRF_ROB1_IMP_LFSM_RESP_IRD <-
  ggplot(g_SIRF_ROB1_IMP_LFSM_RESP_IRD, aes(x = Steps)) + 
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
  geom_line(aes(y = Upper_1_USD_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = IRDUSDSPOT_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_1_USD_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_1_EUR_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = IRDEURSPOT_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_1_EUR_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_1_JPY_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = IRDJPYSPOT_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_1_JPY_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_1_GBP_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = IRDGBPSPOT_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_1_GBP_ROB1, color = "black"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_1_USD_ROB1, ymax = Upper_1_USD_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_1_EUR_ROB1, ymax = Upper_1_EUR_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_1_JPY_ROB1, ymax = Upper_1_JPY_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_1_GBP_ROB1, ymax = Upper_1_GBP_ROB1), fill = "black", alpha = 1/30) +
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
                                 "USD_ROB1", "USD_ROB1", "USD_ROB1", "EUR_ROB1", "EUR_ROB1", "EUR_ROB1",
                                 "JPY_ROB1", "JPY_ROB1", "JPY_ROB1", "GBP_ROB1", "GBP_ROB1", "GBP_ROB1")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10", size = 15),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 15)) + 
  ggtitle(expression(paste("Interest rate differential (", italic("IRD"[i]), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# RESPONSE LVIX ####

g_SIRF_ROB1_IMP_LFSM_RESP_LVIX <- cbind(dplyr::select(SIRF_USD_IMP_LSMUSD, Steps, Upper_2_USD, LVIX_USD, Lower_2_USD),
                                         dplyr::select(SIRF_EUR_IMP_LSMEUR, Upper_2_EUR, LVIX_EUR, Lower_2_EUR),
                                         dplyr::select(SIRF_JPY_IMP_LSMJPY, Upper_2_JPY, LVIX_JPY, Lower_2_JPY),
                                         dplyr::select(SIRF_GBP_IMP_LSMGBP, Upper_2_GBP, LVIX_GBP, Lower_2_GBP),
                                         dplyr::select(SIRF_ROB1_USD_IMP_LSMUSD, Upper_2_USD, LVIX_USD, Lower_2_USD),
                                         dplyr::select(SIRF_ROB1_EUR_IMP_LSMEUR, Upper_2_EUR, LVIX_EUR, Lower_2_EUR),
                                         dplyr::select(SIRF_ROB1_JPY_IMP_LSMJPY, Upper_2_JPY, LVIX_JPY, Lower_2_JPY),
                                         dplyr::select(SIRF_ROB1_GBP_IMP_LSMGBP, Upper_2_GBP, LVIX_GBP, Lower_2_GBP))

colnames(g_SIRF_ROB1_IMP_LFSM_RESP_LVIX)[15] <- "LVIX_USD_ROB1"
colnames(g_SIRF_ROB1_IMP_LFSM_RESP_LVIX)[18] <- "LVIX_EUR_ROB1"
colnames(g_SIRF_ROB1_IMP_LFSM_RESP_LVIX)[21] <- "LVIX_JPY_ROB1"
colnames(g_SIRF_ROB1_IMP_LFSM_RESP_LVIX)[24] <- "LVIX_GBP_ROB1"
colnames(g_SIRF_ROB1_IMP_LFSM_RESP_LVIX)[14] <- "Upper_2_USD_ROB1"
colnames(g_SIRF_ROB1_IMP_LFSM_RESP_LVIX)[16] <- "Lower_2_USD_ROB1"
colnames(g_SIRF_ROB1_IMP_LFSM_RESP_LVIX)[17] <- "Upper_2_EUR_ROB1"
colnames(g_SIRF_ROB1_IMP_LFSM_RESP_LVIX)[19] <- "Lower_2_EUR_ROB1"
colnames(g_SIRF_ROB1_IMP_LFSM_RESP_LVIX)[20] <- "Upper_2_JPY_ROB1"
colnames(g_SIRF_ROB1_IMP_LFSM_RESP_LVIX)[22] <- "Lower_2_JPY_ROB1"
colnames(g_SIRF_ROB1_IMP_LFSM_RESP_LVIX)[23] <- "Upper_2_GBP_ROB1"
colnames(g_SIRF_ROB1_IMP_LFSM_RESP_LVIX)[25] <- "Lower_2_GBP_ROB1"

g1_SIRF_ROB1_IMP_LFSM_RESP_LVIX <-
  ggplot(g_SIRF_ROB1_IMP_LFSM_RESP_LVIX, aes(x = Steps)) + 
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
  geom_line(aes(y = Upper_2_USD_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LVIX_USD_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_2_USD_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_2_EUR_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LVIX_EUR_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_2_EUR_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_2_JPY_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LVIX_JPY_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_2_JPY_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_2_GBP_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LVIX_GBP_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_2_GBP_ROB1, color = "black"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_2_USD_ROB1, ymax = Upper_2_USD_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_2_EUR_ROB1, ymax = Upper_2_EUR_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_2_JPY_ROB1, ymax = Upper_2_JPY_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_2_GBP_ROB1, ymax = Upper_2_GBP_ROB1), fill = "black", alpha = 1/30) +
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
                                 "USD_ROB1", "USD_ROB1", "USD_ROB1", "EUR_ROB1", "EUR_ROB1", "EUR_ROB1",
                                 "JPY_ROB1", "JPY_ROB1", "JPY_ROB1", "GBP_ROB1", "GBP_ROB1", "GBP_ROB1")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10", size = 15),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 15)) + 
  ggtitle(expression(paste("Market sentiment (", italic("VIX"), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# RESPONSE LER ####

g_SIRF_ROB1_IMP_LFSM_RESP_LER <- cbind(dplyr::select(SIRF_USD_IMP_LSMUSD, Steps, Upper_4_USD, LUSDCHF, Lower_4_USD),
                                        dplyr::select(SIRF_EUR_IMP_LSMEUR, Upper_4_EUR, LEURCHF, Lower_4_EUR),
                                        dplyr::select(SIRF_JPY_IMP_LSMJPY, Upper_4_JPY, LJPYCHF, Lower_4_JPY),
                                        dplyr::select(SIRF_GBP_IMP_LSMGBP, Upper_4_GBP, LGBPCHF, Lower_4_GBP),
                                        dplyr::select(SIRF_ROB1_USD_IMP_LSMUSD, Upper_3_USD, LUSDCHF, Lower_3_USD),
                                        dplyr::select(SIRF_ROB1_EUR_IMP_LSMEUR, Upper_3_EUR, LEURCHF, Lower_3_EUR),
                                        dplyr::select(SIRF_ROB1_JPY_IMP_LSMJPY, Upper_3_JPY, LJPYCHF, Lower_3_JPY),
                                        dplyr::select(SIRF_ROB1_GBP_IMP_LSMGBP, Upper_3_GBP, LGBPCHF, Lower_3_GBP))

colnames(g_SIRF_ROB1_IMP_LFSM_RESP_LER)[15] <- "LUSDCHF_ROB1"
colnames(g_SIRF_ROB1_IMP_LFSM_RESP_LER)[18] <- "LEURCHF_ROB1"
colnames(g_SIRF_ROB1_IMP_LFSM_RESP_LER)[21] <- "LJPYCHF_ROB1"
colnames(g_SIRF_ROB1_IMP_LFSM_RESP_LER)[24] <- "LGBPCHF_ROB1"

g1_SIRF_ROB1_IMP_LFSM_RESP_LER <-
  ggplot(g_SIRF_ROB1_IMP_LFSM_RESP_LER, aes(x = Steps)) + 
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
  geom_line(aes(y = Upper_3_USD, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LUSDCHF_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_USD, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_EUR, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LEURCHF_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_EUR, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_JPY, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LJPYCHF_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_JPY, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_GBP, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LGBPCHF_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_GBP, color = "black"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_USD, ymax = Upper_3_USD), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_EUR, ymax = Upper_3_EUR), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_JPY, ymax = Upper_3_JPY), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_GBP, ymax = Upper_3_GBP), fill = "black", alpha = 1/30) +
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
                                 "USD_ROB1", "USD_ROB1", "USD_ROB1", "EUR_ROB1", "EUR_ROB1", "EUR_ROB1",
                                 "JPY_ROB1", "JPY_ROB1", "JPY_ROB1", "GBP_ROB1", "GBP_ROB1", "GBP_ROB1")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10", size = 15),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 15)) + 
  ggtitle(expression(paste("Exchange rate (", italic("ER"[i]), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# RESPONSE LSM ####

g_SIRF_ROB1_IMP_LFSM_RESP_LSM <- cbind(dplyr::select(SIRF_USD_IMP_LSMUSD, Steps, Upper_6_USD, LSM_USD, Lower_6_USD),
                                        dplyr::select(SIRF_EUR_IMP_LSMEUR, Upper_6_EUR, LSM_EUR, Lower_6_EUR),
                                        dplyr::select(SIRF_JPY_IMP_LSMJPY, Upper_6_JPY, LSM_JPY, Lower_6_JPY),
                                        dplyr::select(SIRF_GBP_IMP_LSMGBP, Upper_6_GBP, LSM_GBP, Lower_6_GBP),
                                        dplyr::select(SIRF_ROB1_USD_IMP_LSMUSD, Upper_5_USD, LSM_USD, Lower_5_USD),
                                        dplyr::select(SIRF_ROB1_EUR_IMP_LSMEUR, Upper_5_EUR, LSM_EUR, Lower_5_EUR),
                                        dplyr::select(SIRF_ROB1_JPY_IMP_LSMJPY, Upper_5_JPY, LSM_JPY, Lower_5_JPY),
                                        dplyr::select(SIRF_ROB1_GBP_IMP_LSMGBP, Upper_5_GBP, LSM_GBP, Lower_5_GBP))

colnames(g_SIRF_ROB1_IMP_LFSM_RESP_LSM)[15] <- "LSM_USD_ROB1"
colnames(g_SIRF_ROB1_IMP_LFSM_RESP_LSM)[18] <- "LSM_EUR_ROB1"
colnames(g_SIRF_ROB1_IMP_LFSM_RESP_LSM)[21] <- "LSM_JPY_ROB1"
colnames(g_SIRF_ROB1_IMP_LFSM_RESP_LSM)[24] <- "LSM_GBP_ROB1"
colnames(g_SIRF_ROB1_IMP_LFSM_RESP_LSM)[14] <- "Upper_5_USD_ROB1"
colnames(g_SIRF_ROB1_IMP_LFSM_RESP_LSM)[16] <- "Lower_5_USD_ROB1"
colnames(g_SIRF_ROB1_IMP_LFSM_RESP_LSM)[17] <- "Upper_5_EUR_ROB1"
colnames(g_SIRF_ROB1_IMP_LFSM_RESP_LSM)[19] <- "Lower_5_EUR_ROB1"
colnames(g_SIRF_ROB1_IMP_LFSM_RESP_LSM)[20] <- "Upper_5_JPY_ROB1"
colnames(g_SIRF_ROB1_IMP_LFSM_RESP_LSM)[22] <- "Lower_5_JPY_ROB1"
colnames(g_SIRF_ROB1_IMP_LFSM_RESP_LSM)[23] <- "Upper_5_GBP_ROB1"
colnames(g_SIRF_ROB1_IMP_LFSM_RESP_LSM)[25] <- "Lower_5_GBP_ROB1"

g1_SIRF_ROB1_IMP_LFSM_RESP_LSM <-
  ggplot(g_SIRF_ROB1_IMP_LFSM_RESP_LSM, aes(x = Steps)) + 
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
  geom_line(aes(y = Upper_5_USD_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSM_USD_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_5_USD_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_5_EUR_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSM_EUR_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_5_EUR_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_5_JPY_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSM_JPY_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_5_JPY_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_5_GBP_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSM_GBP_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_5_GBP_ROB1, color = "black"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_5_USD_ROB1, ymax = Upper_5_USD_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_5_EUR_ROB1, ymax = Upper_5_EUR_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_5_JPY_ROB1, ymax = Upper_5_JPY_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_5_GBP_ROB1, ymax = Upper_5_GBP_ROB1), fill = "black", alpha = 1/30) +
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
                                 "USD_ROB1", "USD_ROB1", "USD_ROB1", "EUR_ROB1", "EUR_ROB1", "EUR_ROB1",
                                 "JPY_ROB1", "JPY_ROB1", "JPY_ROB1", "GBP_ROB1", "GBP_ROB1", "GBP_ROB1")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10", size = 15),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 15)) + 
  ggtitle(expression(paste("Swiss stock market (", italic("SM"), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# EXTRACT LEGEND ####

gSIRF_ROB1_LFSM_legend <- 
  ggplot(g_SIRF_ROB1_IMP_LFSM_RESP_LSM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_6_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LSM_USD, color = "black"), size = 1) +
  scale_colour_manual("", values = c("red", "black"),
                      breaks = c("red", "black"),
                      labels = c(expression(paste("With ", italic("CT"))), 
                                 expression(paste("Without ", italic("CT"))))) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  theme(text = element_text(family = "LM Roman 10", size = 15),
        legend.position = "bottom", legend.direction = "horizontal",
        legend.background = element_blank(),
        legend.margin = margin(t = 0, unit='cm'),
        panel.grid.minor = element_blank(),
        axis.title = element_blank(),
        legend.text = element_text(size = 15),
        plot.title = element_text(hjust = 0.5, size = 15)) + 
  ggtitle(expression(paste("Foreign stock market (", italic("FSM"[i]), ")")))

gSIRF_ROB1_LFSM_legend <- get_legend(gSIRF_ROB1_LFSM_legend)

# MERGE PLOTS ####

gSIRF_ROB1_LFSM_temp1 <- plot_grid(g1_SIRF_ROB1_IMP_LFSM_RESP_IRD, g1_SIRF_ROB1_IMP_LFSM_RESP_LVIX, ncol = 2, align = "hv")
gSIRF_ROB1_LFSM_temp2 <- plot_grid(g1_SIRF_ROB1_IMP_LFSM_RESP_LER, g1_SIRF_ROB1_IMP_LFSM_RESP_LSM, ncol = 2, align = "hv")
gSIRF_ROB1_LFSM_NL <- plot_grid(gSIRF_ROB1_LFSM_temp1, gSIRF_ROB1_LFSM_temp2, ncol = 1)
gSIRF_ROB1_LFSM <- plot_grid(gSIRF_ROB1_LFSM_NL, gSIRF_ROB1_LFSM_legend, ncol = 1, rel_heights = c(1, 0.05))
title <- ggdraw() + draw_label(substitute(paste(bold("Impulse = "), italic("FSM"[i]))), size = 15, 
                               fontfamily = "LM Roman 10", x = 0.53)
gSIRF_ROB1_LFSM <- plot_grid(title, gSIRF_ROB1_LFSM, ncol = 1, rel_heights = c(0.05, 1))
gSIRF_ROB1_LFSM_NL <- plot_grid(title, gSIRF_ROB1_LFSM_NL, ncol = 1, rel_heights = c(0.05, 1))
print(gSIRF_ROB1_LFSM)
ggsave(filename = "gSIRF_ROB1_LFSM.png", gSIRF_ROB1_LFSM,
       width = 10, height = 5, dpi = 600, units = "in", device='png')

gSIRF_ROB1_LFSM_GL <- plot_grid(g1_SIRF_ROB1_IMP_LFSM_RESP_IRD, g1_SIRF_ROB1_IMP_LFSM_RESP_LVIX, 
                                 g1_SIRF_ROB1_IMP_LFSM_RESP_LER, g1_SIRF_ROB1_IMP_LFSM_RESP_LSM,
                                 ncol = 1, align = "hv")
gSIRF_ROB1_LFSM_GL_NL <- gSIRF_ROB1_LFSM_GL
gSIRF_ROB1_LFSM_GL <- plot_grid(gSIRF_ROB1_LFSM_GL, gSIRF_ROB1_LFSM_legend, ncol = 1, rel_heights = c(1, 0.05))
gSIRF_ROB1_LFSM_GL <- plot_grid(title, gSIRF_ROB1_LFSM_GL, ncol = 1, rel_heights = c(0.05, 1))
gSIRF_ROB1_LFSM_GL_NL <- plot_grid(title, gSIRF_ROB1_LFSM_GL_NL, ncol = 1, rel_heights = c(0.05, 1))
print(gSIRF_ROB1_LFSM_GL)
ggsave(filename = "gSIRF_ROB1_LFSM_GL.png", gSIRF_ROB1_LFSM_GL,
       width = 5, height = 10, dpi = 600, units = "in", device='png')

## IMPULSE LSM ####
## WITH AND WITHOUT LCTR ####
# RESPONSE IRD ####

g_SIRF_ROB1_IMP_LSM_RESP_IRD <- cbind(dplyr::select(SIRF_USD_IMP_LSM, Steps, Upper_1_USD, IRDUSDSPOT, Lower_1_USD),
                                       dplyr::select(SIRF_EUR_IMP_LSM, Upper_1_EUR, IRDEURSPOT, Lower_1_EUR),
                                       dplyr::select(SIRF_JPY_IMP_LSM, Upper_1_JPY, IRDJPYSPOT, Lower_1_JPY),
                                       dplyr::select(SIRF_GBP_IMP_LSM, Upper_1_GBP, IRDGBPSPOT, Lower_1_GBP),
                                       dplyr::select(SIRF_ROB1_USD_IMP_LSM, Upper_1_USD, IRDUSDSPOT, Lower_1_USD),
                                       dplyr::select(SIRF_ROB1_EUR_IMP_LSM, Upper_1_EUR, IRDEURSPOT, Lower_1_EUR),
                                       dplyr::select(SIRF_ROB1_JPY_IMP_LSM, Upper_1_JPY, IRDJPYSPOT, Lower_1_JPY),
                                       dplyr::select(SIRF_ROB1_GBP_IMP_LSM, Upper_1_GBP, IRDGBPSPOT, Lower_1_GBP))

colnames(g_SIRF_ROB1_IMP_LSM_RESP_IRD)[15] <- "IRDUSDSPOT_ROB1"
colnames(g_SIRF_ROB1_IMP_LSM_RESP_IRD)[18] <- "IRDEURSPOT_ROB1"
colnames(g_SIRF_ROB1_IMP_LSM_RESP_IRD)[21] <- "IRDJPYSPOT_ROB1"
colnames(g_SIRF_ROB1_IMP_LSM_RESP_IRD)[24] <- "IRDGBPSPOT_ROB1"
colnames(g_SIRF_ROB1_IMP_LSM_RESP_IRD)[14] <- "Upper_1_USD_ROB1"
colnames(g_SIRF_ROB1_IMP_LSM_RESP_IRD)[16] <- "Lower_1_USD_ROB1"
colnames(g_SIRF_ROB1_IMP_LSM_RESP_IRD)[17] <- "Upper_1_EUR_ROB1"
colnames(g_SIRF_ROB1_IMP_LSM_RESP_IRD)[19] <- "Lower_1_EUR_ROB1"
colnames(g_SIRF_ROB1_IMP_LSM_RESP_IRD)[20] <- "Upper_1_JPY_ROB1"
colnames(g_SIRF_ROB1_IMP_LSM_RESP_IRD)[22] <- "Lower_1_JPY_ROB1"
colnames(g_SIRF_ROB1_IMP_LSM_RESP_IRD)[23] <- "Upper_1_GBP_ROB1"
colnames(g_SIRF_ROB1_IMP_LSM_RESP_IRD)[25] <- "Lower_1_GBP_ROB1"

g1_SIRF_ROB1_IMP_LSM_RESP_IRD <-
  ggplot(g_SIRF_ROB1_IMP_LSM_RESP_IRD, aes(x = Steps)) + 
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
  geom_line(aes(y = Upper_1_USD_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = IRDUSDSPOT_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_1_USD_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_1_EUR_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = IRDEURSPOT_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_1_EUR_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_1_JPY_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = IRDJPYSPOT_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_1_JPY_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_1_GBP_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = IRDGBPSPOT_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_1_GBP_ROB1, color = "black"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_1_USD_ROB1, ymax = Upper_1_USD_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_1_EUR_ROB1, ymax = Upper_1_EUR_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_1_JPY_ROB1, ymax = Upper_1_JPY_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_1_GBP_ROB1, ymax = Upper_1_GBP_ROB1), fill = "black", alpha = 1/30) +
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
                                 "USD_ROB1", "USD_ROB1", "USD_ROB1", "EUR_ROB1", "EUR_ROB1", "EUR_ROB1",
                                 "JPY_ROB1", "JPY_ROB1", "JPY_ROB1", "GBP_ROB1", "GBP_ROB1", "GBP_ROB1")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10", size = 15),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 15)) + 
  ggtitle(expression(paste("Interest rate differential (", italic("IRD"[i]), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# RESPONSE LVIX ####

g_SIRF_ROB1_IMP_LSM_RESP_LVIX <- cbind(dplyr::select(SIRF_USD_IMP_LSM, Steps, Upper_2_USD, LVIX_USD, Lower_2_USD),
                                        dplyr::select(SIRF_EUR_IMP_LSM, Upper_2_EUR, LVIX_EUR, Lower_2_EUR),
                                        dplyr::select(SIRF_JPY_IMP_LSM, Upper_2_JPY, LVIX_JPY, Lower_2_JPY),
                                        dplyr::select(SIRF_GBP_IMP_LSM, Upper_2_GBP, LVIX_GBP, Lower_2_GBP),
                                        dplyr::select(SIRF_ROB1_USD_IMP_LSM, Upper_2_USD, LVIX_USD, Lower_2_USD),
                                        dplyr::select(SIRF_ROB1_EUR_IMP_LSM, Upper_2_EUR, LVIX_EUR, Lower_2_EUR),
                                        dplyr::select(SIRF_ROB1_JPY_IMP_LSM, Upper_2_JPY, LVIX_JPY, Lower_2_JPY),
                                        dplyr::select(SIRF_ROB1_GBP_IMP_LSM, Upper_2_GBP, LVIX_GBP, Lower_2_GBP))

colnames(g_SIRF_ROB1_IMP_LSM_RESP_LVIX)[15] <- "LVIX_USD_ROB1"
colnames(g_SIRF_ROB1_IMP_LSM_RESP_LVIX)[18] <- "LVIX_EUR_ROB1"
colnames(g_SIRF_ROB1_IMP_LSM_RESP_LVIX)[21] <- "LVIX_JPY_ROB1"
colnames(g_SIRF_ROB1_IMP_LSM_RESP_LVIX)[24] <- "LVIX_GBP_ROB1"
colnames(g_SIRF_ROB1_IMP_LSM_RESP_LVIX)[14] <- "Upper_2_USD_ROB1"
colnames(g_SIRF_ROB1_IMP_LSM_RESP_LVIX)[16] <- "Lower_2_USD_ROB1"
colnames(g_SIRF_ROB1_IMP_LSM_RESP_LVIX)[17] <- "Upper_2_EUR_ROB1"
colnames(g_SIRF_ROB1_IMP_LSM_RESP_LVIX)[19] <- "Lower_2_EUR_ROB1"
colnames(g_SIRF_ROB1_IMP_LSM_RESP_LVIX)[20] <- "Upper_2_JPY_ROB1"
colnames(g_SIRF_ROB1_IMP_LSM_RESP_LVIX)[22] <- "Lower_2_JPY_ROB1"
colnames(g_SIRF_ROB1_IMP_LSM_RESP_LVIX)[23] <- "Upper_2_GBP_ROB1"
colnames(g_SIRF_ROB1_IMP_LSM_RESP_LVIX)[25] <- "Lower_2_GBP_ROB1"

g1_SIRF_ROB1_IMP_LSM_RESP_LVIX <-
  ggplot(g_SIRF_ROB1_IMP_LSM_RESP_LVIX, aes(x = Steps)) + 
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
  geom_line(aes(y = Upper_2_USD_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LVIX_USD_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_2_USD_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_2_EUR_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LVIX_EUR_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_2_EUR_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_2_JPY_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LVIX_JPY_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_2_JPY_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_2_GBP_ROB1, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LVIX_GBP_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_2_GBP_ROB1, color = "black"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_2_USD_ROB1, ymax = Upper_2_USD_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_2_EUR_ROB1, ymax = Upper_2_EUR_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_2_JPY_ROB1, ymax = Upper_2_JPY_ROB1), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_2_GBP_ROB1, ymax = Upper_2_GBP_ROB1), fill = "black", alpha = 1/30) +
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
                                 "USD_ROB1", "USD_ROB1", "USD_ROB1", "EUR_ROB1", "EUR_ROB1", "EUR_ROB1",
                                 "JPY_ROB1", "JPY_ROB1", "JPY_ROB1", "GBP_ROB1", "GBP_ROB1", "GBP_ROB1")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10", size = 15),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 15)) + 
  ggtitle(expression(paste("Market sentiment (", italic("VIX"), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# RESPONSE LER ####

g_SIRF_ROB1_IMP_LSM_RESP_LER <- cbind(dplyr::select(SIRF_USD_IMP_LSM, Steps, Upper_4_USD, LUSDCHF, Lower_4_USD),
                                       dplyr::select(SIRF_EUR_IMP_LSM, Upper_4_EUR, LEURCHF, Lower_4_EUR),
                                       dplyr::select(SIRF_JPY_IMP_LSM, Upper_4_JPY, LJPYCHF, Lower_4_JPY),
                                       dplyr::select(SIRF_GBP_IMP_LSM, Upper_4_GBP, LGBPCHF, Lower_4_GBP),
                                       dplyr::select(SIRF_ROB1_USD_IMP_LSM, Upper_3_USD, LUSDCHF, Lower_3_USD),
                                       dplyr::select(SIRF_ROB1_EUR_IMP_LSM, Upper_3_EUR, LEURCHF, Lower_3_EUR),
                                       dplyr::select(SIRF_ROB1_JPY_IMP_LSM, Upper_3_JPY, LJPYCHF, Lower_3_JPY),
                                       dplyr::select(SIRF_ROB1_GBP_IMP_LSM, Upper_3_GBP, LGBPCHF, Lower_3_GBP))

colnames(g_SIRF_ROB1_IMP_LSM_RESP_LER)[15] <- "LUSDCHF_ROB1"
colnames(g_SIRF_ROB1_IMP_LSM_RESP_LER)[18] <- "LEURCHF_ROB1"
colnames(g_SIRF_ROB1_IMP_LSM_RESP_LER)[21] <- "LJPYCHF_ROB1"
colnames(g_SIRF_ROB1_IMP_LSM_RESP_LER)[24] <- "LGBPCHF_ROB1"

g1_SIRF_ROB1_IMP_LSM_RESP_LER <-
  ggplot(g_SIRF_ROB1_IMP_LSM_RESP_LER, aes(x = Steps)) + 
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
  geom_line(aes(y = Upper_3_USD, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LUSDCHF_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_USD, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_EUR, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LEURCHF_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_EUR, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_JPY, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LJPYCHF_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_JPY, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_3_GBP, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LGBPCHF_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_3_GBP, color = "black"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_3_USD, ymax = Upper_3_USD), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_EUR, ymax = Upper_3_EUR), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_JPY, ymax = Upper_3_JPY), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_3_GBP, ymax = Upper_3_GBP), fill = "black", alpha = 1/30) +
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
                                 "USD_ROB1", "USD_ROB1", "USD_ROB1", "EUR_ROB1", "EUR_ROB1", "EUR_ROB1",
                                 "JPY_ROB1", "JPY_ROB1", "JPY_ROB1", "GBP_ROB1", "GBP_ROB1", "GBP_ROB1")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10", size = 15),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 15)) + 
  ggtitle(expression(paste("Exchange rate (", italic("ER"[i]), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# RESPONSE LFSM ####

g_SIRF_ROB1_IMP_LSM_RESP_LFSM <- cbind(dplyr::select(SIRF_USD_IMP_LSM, Steps, Upper_5_USD, LSMUSD_USD, Lower_5_USD),
                                        dplyr::select(SIRF_EUR_IMP_LSM, Upper_5_EUR, LSMEUR_EUR, Lower_5_EUR),
                                        dplyr::select(SIRF_JPY_IMP_LSM, Upper_5_JPY, LSMJPY_JPY, Lower_5_JPY),
                                        dplyr::select(SIRF_GBP_IMP_LSM, Upper_5_GBP, LSMGBP_GBP, Lower_5_GBP),
                                        dplyr::select(SIRF_ROB1_USD_IMP_LSM, Upper_4_USD, LSMUSD_USD, Lower_4_USD),
                                        dplyr::select(SIRF_ROB1_EUR_IMP_LSM, Upper_4_EUR, LSMEUR_EUR, Lower_4_EUR),
                                        dplyr::select(SIRF_ROB1_JPY_IMP_LSM, Upper_4_JPY, LSMJPY_JPY, Lower_4_JPY),
                                        dplyr::select(SIRF_ROB1_GBP_IMP_LSM, Upper_4_GBP, LSMGBP_GBP, Lower_4_GBP))

colnames(g_SIRF_ROB1_IMP_LSM_RESP_LFSM)[15] <- "LSMUSD_USD_ROB1"
colnames(g_SIRF_ROB1_IMP_LSM_RESP_LFSM)[18] <- "LSMEUR_EUR_ROB1"
colnames(g_SIRF_ROB1_IMP_LSM_RESP_LFSM)[21] <- "LSMJPY_JPY_ROB1"
colnames(g_SIRF_ROB1_IMP_LSM_RESP_LFSM)[24] <- "LSMGBP_GBP_ROB1"

g1_SIRF_ROB1_IMP_LSM_RESP_LFSM <-
  ggplot(g_SIRF_ROB1_IMP_LSM_RESP_LFSM, aes(x = Steps)) + 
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
  geom_line(aes(y = Upper_4_USD, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSMUSD_USD_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_4_USD, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_4_EUR, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSMEUR_EUR_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_4_EUR, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_4_JPY, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSMJPY_JPY_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_4_JPY, color = "black"), linetype = "dashed") +
  geom_line(aes(y = Upper_4_GBP, color = "black"), linetype = "dashed") +
  geom_line(aes(y = LSMGBP_GBP_ROB1, color = "black"), size = 1) +
  geom_line(aes(y = Lower_4_GBP, color = "black"), linetype = "dashed") +
  geom_ribbon(aes(ymin = Lower_4_USD, ymax = Upper_4_USD), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_4_EUR, ymax = Upper_4_EUR), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_4_JPY, ymax = Upper_4_JPY), fill = "black", alpha = 1/30) +
  geom_ribbon(aes(ymin = Lower_4_GBP, ymax = Upper_4_GBP), fill = "black", alpha = 1/30) +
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
                                 "USD_ROB1", "USD_ROB1", "USD_ROB1", "EUR_ROB1", "EUR_ROB1", "EUR_ROB1",
                                 "JPY_ROB1", "JPY_ROB1", "JPY_ROB1", "GBP_ROB1", "GBP_ROB1", "GBP_ROB1")) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  geom_hline(yintercept = 0, color = "grey") +
  theme(text = element_text(family = "LM Roman 10", size = 15),
        legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 15)) + 
  ggtitle(expression(paste("Foreign stock market (", italic("FSM"[i]), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.001))

# EXTRACT LEGEND ####

gSIRF_ROB1_LSM_legend <- 
  ggplot(g_SIRF_ROB1_IMP_LFSM_RESP_LSM, aes(x = Steps)) + 
  geom_line(aes(y = Upper_6_USD, color = "red"), linetype = "dashed") +
  geom_line(aes(y = LSM_USD, color = "black"), size = 1) +
  scale_colour_manual("", values = c("red", "black"),
                      breaks = c("red", "black"),
                      labels = c(expression(paste("With ", italic("CT"))), 
                                 expression(paste("Without ", italic("CT"))))) + 
  scale_x_continuous(expand = c(0, 0)) +
  theme_light() +
  theme(text = element_text(family = "LM Roman 10", size = 15),
        legend.position = "bottom", legend.direction = "horizontal",
        legend.background = element_blank(),
        legend.margin = margin(t = 0, unit='cm'),
        panel.grid.minor = element_blank(),
        axis.title = element_blank(),
        legend.text = element_text(size = 15),
        plot.title = element_text(hjust = 0.5, size = 15)) + 
  ggtitle(expression(paste("Foreign stock market (", italic("FSM"[i]), ")")))

gSIRF_ROB1_LSM_legend <- get_legend(gSIRF_ROB1_LSM_legend)

# MERGE PLOTS ####

gSIRF_ROB1_LSM_temp1 <- plot_grid(g1_SIRF_ROB1_IMP_LSM_RESP_IRD, g1_SIRF_ROB1_IMP_LSM_RESP_LVIX, ncol = 2, align = "hv")
gSIRF_ROB1_LSM_temp2 <- plot_grid(g1_SIRF_ROB1_IMP_LSM_RESP_LER, g1_SIRF_ROB1_IMP_LSM_RESP_LFSM, ncol = 2, align = "hv")
gSIRF_ROB1_LSM_NL <- plot_grid(gSIRF_ROB1_LSM_temp1, gSIRF_ROB1_LSM_temp2, ncol = 1)
gSIRF_ROB1_LSM <- plot_grid(gSIRF_ROB1_LSM_NL, gSIRF_ROB1_LSM_legend, ncol = 1, rel_heights = c(1, 0.05))
title <- ggdraw() + draw_label(substitute(paste(bold("Impulse = "), italic("SM"))), size = 15, 
                               fontfamily = "LM Roman 10", x = 0.51)
gSIRF_ROB1_LSM <- plot_grid(title, gSIRF_ROB1_LSM, ncol = 1, rel_heights = c(0.05, 1))
gSIRF_ROB1_LSM_NL <- plot_grid(title, gSIRF_ROB1_LSM_NL, ncol = 1, rel_heights = c(0.05, 1))
print(gSIRF_ROB1_LSM)
ggsave(filename = "gSIRF_ROB1_LSM.png", gSIRF_ROB1_LSM,
       width = 10, height = 5, dpi = 600, units = "in", device='png')

gSIRF_ROB1_LSM_GL <- plot_grid(g1_SIRF_ROB1_IMP_LSM_RESP_IRD, g1_SIRF_ROB1_IMP_LSM_RESP_LVIX, 
                                g1_SIRF_ROB1_IMP_LSM_RESP_LER, g1_SIRF_ROB1_IMP_LSM_RESP_LFSM,
                                ncol = 1, align = "hv")
gSIRF_ROB1_LSM_GL_NL <- gSIRF_ROB1_LSM_GL
gSIRF_ROB1_LSM_GL <- plot_grid(gSIRF_ROB1_LSM_GL, gSIRF_ROB1_LSM_legend, ncol = 1, rel_heights = c(1, 0.05))
gSIRF_ROB1_LSM_GL <- plot_grid(title, gSIRF_ROB1_LSM_GL, ncol = 1, rel_heights = c(0.05, 1))
gSIRF_ROB1_LSM_GL_NL <- plot_grid(title, gSIRF_ROB1_LSM_GL_NL, ncol = 1, rel_heights = c(0.05, 1))
print(gSIRF_ROB1_LSM_GL)
ggsave(filename = "gSIRF_ROB1_LSM_GL.png", gSIRF_ROB1_LSM_GL,
       width = 5, height = 10, dpi = 600, units = "in", device='png')

# MERGE THEM ALL ####

gSIRF_ROB1_ALL_temp1 <- plot_grid(gSIRF_ROB1_LVIX_NL, gSIRF_ROB1_IRD_NL, gSIRF_ROB1_LER_NL, ncol = 3, align = "hv")
gSIRF_ROB1_ALL_temp2 <- plot_grid(NULL, gSIRF_ROB1_LFSM_NL, gSIRF_ROB1_LSM_NL, NULL, ncol = 4, rel_widths = c(0.17,0.33,0.33,0.17))
gSIRF_ROB1_ALL <- plot_grid(gSIRF_ROB1_ALL_temp1, gSIRF_ROB1_ALL_temp2, ncol = 1)
gSIRF_ROB1_ALL <- plot_grid(gSIRF_ROB1_ALL, gSIRF_ROB1_LSM_legend, ncol = 1, rel_heights = c(1, 0.05))
ggsave(filename = "gSIRF_ROB1_ALL.png", gSIRF_ROB1_ALL,
       width = 30, height = 10, dpi = 600, units = "in", device='png')

gSIRF_ROB1_ALL_v2_temp1 <- plot_grid(gSIRF_ROB1_LVIX_NL, gSIRF_ROB1_IRD_NL, ncol = 2, align = "hv")
gSIRF_ROB1_ALL_v2_temp2 <- plot_grid(gSIRF_ROB1_LER_NL, gSIRF_ROB1_LFSM_NL, ncol = 2, align = "hv")
gSIRF_ROB1_ALL_v2_temp3 <- plot_grid(NULL, gSIRF_ROB1_LSM_NL, NULL, ncol = 3, rel_widths = c(0.25,0.5,0.25))
gSIRF_ROB1_ALL_v2 <- plot_grid(gSIRF_ROB1_ALL_v2_temp1, gSIRF_ROB1_ALL_v2_temp2, gSIRF_ROB1_ALL_v2_temp3, ncol = 1)
gSIRF_ROB1_ALL_v2 <- plot_grid(gSIRF_ROB1_ALL_v2, gSIRF_ROB1_LSM_legend, ncol = 1, rel_heights = c(1, 0.05))
ggsave(filename = "gSIRF_ROB1_ALL_v2.png", gSIRF_ROB1_ALL_v2,
       width = 20, height = 15, dpi = 600, units = "in", device='png')

gSIRF_ROB1_ALL_v3 <- plot_grid(gSIRF_ROB1_LVIX_NL, gSIRF_ROB1_IRD_NL, gSIRF_ROB1_LER_NL, 
                                gSIRF_ROB1_LFSM_NL, gSIRF_ROB1_LSM_NL, ncol = 1, align = "hv")
gSIRF_ROB1_ALL_v3 <- plot_grid(gSIRF_ROB1_ALL_v3, gSIRF_ROB1_LSM_legend, ncol = 1, rel_heights = c(1, 0.01))
ggsave(filename = "gSIRF_ROB1_ALL_v3.png", gSIRF_ROB1_ALL_v3,
       width = 10, height = 25, dpi = 600, units = "in", device='png')

gSIRF_ROB1_ALL_FINAL_temp1 <- plot_grid(gSIRF_ROB1_LVIX_GL_NL, gSIRF_ROB1_IRD_GL_NL, gSIRF_ROB1_LER_GL_NL, ncol = 3, align = "hv")
gSIRF_ROB1_ALL_FINAL_temp2 <- plot_grid(NULL, gSIRF_ROB1_LFSM_GL_NL, NULL, gSIRF_ROB1_LSM_GL_NL, NULL, ncol = 5, rel_widths = c(0.16,0.33,0.02,0.33,0.16))
gSIRF_ROB1_ALL_FINAL <- plot_grid(gSIRF_ROB1_ALL_FINAL_temp1, gSIRF_ROB1_ALL_FINAL_temp2, ncol = 1)
gSIRF_ROB1_ALL_FINAL <- plot_grid(gSIRF_ROB1_ALL_FINAL, gSIRF_ROB1_LSM_legend, ncol = 1, rel_heights = c(1, 0.05))
ggsave(filename = "gSIRF_ROB1_ALL_FINAL.png", gSIRF_ROB1_ALL_FINAL,
       width = 10, height = 20, dpi = 600, units = "in", device='png')
