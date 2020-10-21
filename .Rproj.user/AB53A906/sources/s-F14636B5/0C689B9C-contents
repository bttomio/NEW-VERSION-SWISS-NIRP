library(dplyr)
library(readxl)

#### GRANGER CAUSALITY ####

# USD ####

GC_USD <- read_excel("STATA/NEW ER (LOG)/resultsNIUSD.xlsx", sheet = "GRANGER_NIUSD", col_names = F)

GC_USD_IRD <- GC_USD[1:6, 6]
GC_USD_IRD[7,] <- NA
#GC_USD_IRD[7,] <- "IRDUSDSPOT"
GC_USD_IRD <- GC_USD_IRD[c(7,1:6),] %>%
  data.frame()
GC_USD_IRD$...6 <- as.numeric(format(round(as.numeric(GC_USD_IRD$...6), digits=4), nsmall = 4))

GC_USD_LVIX <- GC_USD[7:12, 6]
GC_USD_LVIX[7,] <- NA
#GC_USD_LVIX[7,1] <- "LVIX"
GC_USD_LVIX <- GC_USD_LVIX[c(1, 7, 2:6),] %>%
  data.frame()
GC_USD_LVIX$...6 <- as.numeric(format(round(as.numeric(GC_USD_LVIX$...6), digits=4), nsmall = 4))

GC_USD_LCTR <- GC_USD[13:18, 6]
GC_USD_LCTR[7,] <- NA
#GC_USD_LCTR[7,1] <- "LCTR"
GC_USD_LCTR <- GC_USD_LCTR[c(1, 2 , 7, 3:6),] %>%
  data.frame()
GC_USD_LCTR$...6 <- as.numeric(format(round(as.numeric(GC_USD_LCTR$...6), digits=4), nsmall = 4))

GC_USD_LUSDCHF <- GC_USD[19:24, 6]
GC_USD_LUSDCHF[7,] <- NA
#GC_USD_LUSDCHF[7,1] <- "LUSDCHF"
GC_USD_LUSDCHF <- GC_USD_LUSDCHF[c(1:3, 7, 4:6),] %>%
  data.frame()
GC_USD_LUSDCHF$...6 <- as.numeric(format(round(as.numeric(GC_USD_LUSDCHF$...6), digits=4), nsmall = 4))

GC_USD_LSMUSD <- GC_USD[25:30, 6]
GC_USD_LSMUSD[7,] <- NA
#GC_USD_LSMUSD[7,1] <- "LSMUSD"
GC_USD_LSMUSD <- GC_USD_LSMUSD[c(1:4, 7, 5:6),] %>%
  data.frame()
GC_USD_LSMUSD$...6 <- as.numeric(format(round(as.numeric(GC_USD_LSMUSD$...6), digits=4), nsmall = 4))

GC_USD_LSM <- GC_USD[31:36, 6]
GC_USD_LSM[7,] <- NA
#GC_USD_LSM[7,1] <- "LSM"
GC_USD_LSM <- GC_USD_LSM[c(1:5, 7, 6),] %>%
  data.frame()
GC_USD_LSM$...6 <- as.numeric(format(round(as.numeric(GC_USD_LSM$...6), digits=4), nsmall = 4))

ALL_VAR_USD_GC <- c("$IRD_{USD}$", "$VIX$", "$CT$", "$ER_{USD}$", "$FSM_{USD}$", "$SM$", "All")

GC_USD_DF <- cbind(ALL_VAR_USD_GC, GC_USD_IRD, GC_USD_LVIX, GC_USD_LCTR, GC_USD_LUSDCHF, GC_USD_LSMUSD, GC_USD_LSM)

colnames(GC_USD_DF) <- c("", "$IRD_{i}$", "$VIX$", "$CT$", "$ER_{i}$", "$FSM_{i}$", "$SM$")

# EUR ####

GC_EUR <- read_excel("STATA/NEW ER (LOG)/resultsNIEUR.xlsx", sheet = "GRANGER_NIEUR", col_names = F)

GC_EUR_IRD <- GC_EUR[1:6, 6]
GC_EUR_IRD[7,] <- NA
#GC_EUR_IRD[7,] <- "IRDEURSPOT"
GC_EUR_IRD <- GC_EUR_IRD[c(7,1:6),] %>%
  data.frame()
GC_EUR_IRD$...6 <- as.numeric(format(round(as.numeric(GC_EUR_IRD$...6), digits=4), nsmall = 4))

GC_EUR_LVIX <- GC_EUR[7:12, 6]
GC_EUR_LVIX[7,] <- NA
#GC_EUR_LVIX[7,1] <- "LVIX"
GC_EUR_LVIX <- GC_EUR_LVIX[c(1, 7, 2:6),] %>%
  data.frame()
GC_EUR_LVIX$...6 <- as.numeric(format(round(as.numeric(GC_EUR_LVIX$...6), digits=4), nsmall = 4))

GC_EUR_LCTR <- GC_EUR[13:18, 6]
GC_EUR_LCTR[7,] <- NA
#GC_EUR_LCTR[7,1] <- "LCTR"
GC_EUR_LCTR <- GC_EUR_LCTR[c(1, 2 , 7, 3:6),] %>%
  data.frame()
GC_EUR_LCTR$...6 <- as.numeric(format(round(as.numeric(GC_EUR_LCTR$...6), digits=4), nsmall = 4))

GC_EUR_LEURCHF <- GC_EUR[19:24, 6]
GC_EUR_LEURCHF[7,] <- NA
#GC_EUR_LEURCHF[7,1] <- "LEURCHF"
GC_EUR_LEURCHF <- GC_EUR_LEURCHF[c(1:3, 7, 4:6),] %>%
  data.frame()
GC_EUR_LEURCHF$...6 <- as.numeric(format(round(as.numeric(GC_EUR_LEURCHF$...6), digits=4), nsmall = 4))

GC_EUR_LSMEUR <- GC_EUR[25:30, 6]
GC_EUR_LSMEUR[7,] <- NA
#GC_EUR_LSMEUR[7,1] <- "LSMEUR"
GC_EUR_LSMEUR <- GC_EUR_LSMEUR[c(1:4, 7, 5:6),] %>%
  data.frame()
GC_EUR_LSMEUR$...6 <- as.numeric(format(round(as.numeric(GC_EUR_LSMEUR$...6), digits=4), nsmall = 4))

GC_EUR_LSM <- GC_EUR[31:36, 6]
GC_EUR_LSM[7,] <- NA
#GC_EUR_LSM[7,1] <- "LSM"
GC_EUR_LSM <- GC_EUR_LSM[c(1:5, 7, 6),] %>%
  data.frame()
GC_EUR_LSM$...6 <- as.numeric(format(round(as.numeric(GC_EUR_LSM$...6), digits=4), nsmall = 4))

ALL_VAR_EUR_GC <- c("$IRD_{EUR}$", "$VIX$", "$CT$", "$ER_{EUR}$", "$FSM_{EUR}$", "$SM$", "All")

GC_EUR_DF <- cbind(ALL_VAR_EUR_GC, GC_EUR_IRD, GC_EUR_LVIX, GC_EUR_LCTR, GC_EUR_LEURCHF, GC_EUR_LSMEUR, GC_EUR_LSM)

colnames(GC_EUR_DF) <- c("", "$IRD_{i}$", "$VIX$", "$CT$", "$ER_{i}$", "$FSM_{i}$", "$SM$")

# JPY ####

GC_JPY <- read_excel("STATA/NEW ER (LOG)/resultsNIJPY.xlsx", sheet = "GRANGER_NIJPY", col_names = F)

GC_JPY_IRD <- GC_JPY[1:6, 6]
GC_JPY_IRD[7,] <- NA
#GC_JPY_IRD[7,] <- "IRDJPYSPOT"
GC_JPY_IRD <- GC_JPY_IRD[c(7,1:6),] %>%
  data.frame()
GC_JPY_IRD$...6 <- as.numeric(format(round(as.numeric(GC_JPY_IRD$...6), digits=4), nsmall = 4))

GC_JPY_LVIX <- GC_JPY[7:12, 6]
GC_JPY_LVIX[7,] <- NA
#GC_JPY_LVIX[7,1] <- "LVIX"
GC_JPY_LVIX <- GC_JPY_LVIX[c(1, 7, 2:6),] %>%
  data.frame()
GC_JPY_LVIX$...6 <- as.numeric(format(round(as.numeric(GC_JPY_LVIX$...6), digits=4), nsmall = 4))

GC_JPY_LCTR <- GC_JPY[13:18, 6]
GC_JPY_LCTR[7,] <- NA
#GC_JPY_LCTR[7,1] <- "LCTR"
GC_JPY_LCTR <- GC_JPY_LCTR[c(1, 2 , 7, 3:6),] %>%
  data.frame()
GC_JPY_LCTR$...6 <- as.numeric(format(round(as.numeric(GC_JPY_LCTR$...6), digits=4), nsmall = 4))

GC_JPY_LJPYCHF <- GC_JPY[19:24, 6]
GC_JPY_LJPYCHF[7,] <- NA
#GC_JPY_LJPYCHF[7,1] <- "LJPYCHF"
GC_JPY_LJPYCHF <- GC_JPY_LJPYCHF[c(1:3, 7, 4:6),] %>%
  data.frame()
GC_JPY_LJPYCHF$...6 <- as.numeric(format(round(as.numeric(GC_JPY_LJPYCHF$...6), digits=4), nsmall = 4))

GC_JPY_LSMJPY <- GC_JPY[25:30, 6]
GC_JPY_LSMJPY[7,] <- NA
#GC_JPY_LSMJPY[7,1] <- "LSMJPY"
GC_JPY_LSMJPY <- GC_JPY_LSMJPY[c(1:4, 7, 5:6),] %>%
  data.frame()
GC_JPY_LSMJPY$...6 <- as.numeric(format(round(as.numeric(GC_JPY_LSMJPY$...6), digits=4), nsmall = 4))

GC_JPY_LSM <- GC_JPY[31:36, 6]
GC_JPY_LSM[7,] <- NA
#GC_JPY_LSM[7,1] <- "LSM"
GC_JPY_LSM <- GC_JPY_LSM[c(1:5, 7, 6),] %>%
  data.frame()
GC_JPY_LSM$...6 <- as.numeric(format(round(as.numeric(GC_JPY_LSM$...6), digits=4), nsmall = 4))

ALL_VAR_JPY_GC <- c("$IRD_{JPY}$", "$VIX$", "$CT$", "$ER_{JPY}$", "$FSM_{JPY}$", "$SM$", "All")

GC_JPY_DF <- cbind(ALL_VAR_JPY_GC, GC_JPY_IRD, GC_JPY_LVIX, GC_JPY_LCTR, GC_JPY_LJPYCHF, GC_JPY_LSMJPY, GC_JPY_LSM)

colnames(GC_JPY_DF) <- c("", "$IRD_{i}$", "$VIX$", "$CT$", "$ER_{i}$", "$FSM_{i}$", "$SM$")

# GBP ####

GC_GBP <- read_excel("STATA/NEW ER (LOG)/resultsNIGBP.xlsx", sheet = "GRANGER_NIGBP", col_names = F)

GC_GBP_IRD <- GC_GBP[1:6, 6]
GC_GBP_IRD[7,] <- NA
#GC_GBP_IRD[7,] <- "IRDGBPSPOT"
GC_GBP_IRD <- GC_GBP_IRD[c(7,1:6),] %>%
  data.frame()
GC_GBP_IRD$...6 <- as.numeric(format(round(as.numeric(GC_GBP_IRD$...6), digits=4), nsmall = 4))

GC_GBP_LVIX <- GC_GBP[7:12, 6]
GC_GBP_LVIX[7,] <- NA
#GC_GBP_LVIX[7,1] <- "LVIX"
GC_GBP_LVIX <- GC_GBP_LVIX[c(1, 7, 2:6),] %>%
  data.frame()
GC_GBP_LVIX$...6 <- as.numeric(format(round(as.numeric(GC_GBP_LVIX$...6), digits=4), nsmall = 4))

GC_GBP_LCTR <- GC_GBP[13:18, 6]
GC_GBP_LCTR[7,] <- NA
#GC_GBP_LCTR[7,1] <- "LCTR"
GC_GBP_LCTR <- GC_GBP_LCTR[c(1, 2 , 7, 3:6),] %>%
  data.frame()
GC_GBP_LCTR$...6 <- as.numeric(format(round(as.numeric(GC_GBP_LCTR$...6), digits=4), nsmall = 4))

GC_GBP_LGBPCHF <- GC_GBP[19:24, 6]
GC_GBP_LGBPCHF[7,] <- NA
#GC_GBP_LGBPCHF[7,1] <- "LGBPCHF"
GC_GBP_LGBPCHF <- GC_GBP_LGBPCHF[c(1:3, 7, 4:6),] %>%
  data.frame()
GC_GBP_LGBPCHF$...6 <- as.numeric(format(round(as.numeric(GC_GBP_LGBPCHF$...6), digits=4), nsmall = 4))

GC_GBP_LSMGBP <- GC_GBP[25:30, 6]
GC_GBP_LSMGBP[7,] <- NA
#GC_GBP_LSMGBP[7,1] <- "LSMGBP"
GC_GBP_LSMGBP <- GC_GBP_LSMGBP[c(1:4, 7, 5:6),] %>%
  data.frame()
GC_GBP_LSMGBP$...6 <- as.numeric(format(round(as.numeric(GC_GBP_LSMGBP$...6), digits=4), nsmall = 4))

GC_GBP_LSM <- GC_GBP[31:36, 6]
GC_GBP_LSM[7,] <- NA
#GC_GBP_LSM[7,1] <- "LSM"
GC_GBP_LSM <- GC_GBP_LSM[c(1:5, 7, 6),] %>%
  data.frame()
GC_GBP_LSM$...6 <- as.numeric(format(round(as.numeric(GC_GBP_LSM$...6), digits=4), nsmall = 4))

ALL_VAR_GBP_GC <- c("$IRD_{GBP}$", "$VIX$", "$CT$", "$ER_{GBP}$", "$FSM_{GBP}$", "$SM$", "All")

GC_GBP_DF <- cbind(ALL_VAR_GBP_GC, GC_GBP_IRD, GC_GBP_LVIX, GC_GBP_LCTR, GC_GBP_LGBPCHF, GC_GBP_LSMGBP, GC_USD_LSM)

colnames(GC_GBP_DF) <- c("", "$IRD_{i}$", "$VIX$", "$CT$", "$ER_{i}$", "$FSM_{i}$", "$SM$")

# MERGE THEM ALL ####

GC_ALL <- rbind(GC_USD_DF, GC_EUR_DF, GC_JPY_DF, GC_GBP_DF)

# ADD STARS

mystars <- ifelse(GC_ALL$`$IRD_{i}$` < .01, "*** ", 
                  ifelse(GC_ALL$`$IRD_{i}$` < .05, "**  ", 
                         ifelse(GC_ALL$`$IRD_{i}$` < .1, "*   ", "    ")))

GC_ALL$`$IRD_{i}$` <- paste(format(round(as.numeric(GC_ALL$`$IRD_{i}$`), digits=4), nsmall = 4), mystars, sep="")

mystars <- ifelse(GC_ALL$`$VIX$` < .01, "*** ", 
                  ifelse(GC_ALL$`$VIX$` < .05, "**  ", 
                         ifelse(GC_ALL$`$VIX$` < .1, "*   ", "    ")))

GC_ALL$`$VIX$` <- paste(format(round(as.numeric(GC_ALL$`$VIX$`), digits=4), nsmall = 4), mystars, sep="")

mystars <- ifelse(GC_ALL$`$CT$` < .01, "*** ", 
                  ifelse(GC_ALL$`$CT$` < .05, "**  ", 
                         ifelse(GC_ALL$`$CT$` < .1, "*   ", "    ")))

GC_ALL$`$CT$` <- paste(format(round(as.numeric(GC_ALL$`$CT$`), digits=4), nsmall = 4), mystars, sep="")

mystars <- ifelse(GC_ALL$`$ER_{i}$` < .01, "*** ", 
                  ifelse(GC_ALL$`$ER_{i}$` < .05, "**  ", 
                         ifelse(GC_ALL$`$ER_{i}$` < .1, "*   ", "    ")))

GC_ALL$`$ER_{i}$` <- paste(format(round(as.numeric(GC_ALL$`$ER_{i}$`), digits=4), nsmall = 4), mystars, sep="")

mystars <- ifelse(GC_ALL$`$FSM_{i}$` < .01, "*** ", 
                  ifelse(GC_ALL$`$FSM_{i}$` < .05, "**  ", 
                         ifelse(GC_ALL$`$FSM_{i}$` < .1, "*   ", "    ")))

GC_ALL$`$FSM_{i}$` <- paste(format(round(as.numeric(GC_ALL$`$FSM_{i}$`), digits=4), nsmall = 4), mystars, sep="")

mystars <- ifelse(GC_ALL$`$SM$` < .01, "*** ", 
                  ifelse(GC_ALL$`$SM$` < .05, "**  ", 
                         ifelse(GC_ALL$`$SM$` < .1, "*   ", "    ")))

GC_ALL$`$SM$` <- paste(format(round(as.numeric(GC_ALL$`$SM$`), digits=4), nsmall = 4), mystars, sep="")

GC_ALL[GC_ALL=="    NANA"] <- "-"

dput(GC_ALL)
