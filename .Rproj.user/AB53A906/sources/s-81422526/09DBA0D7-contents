# WEEKLY DATA
# SWIZTERLAND
# ARTICLE WITH GUILLAUME
# FIRST REVIEW AFTER OEP'S REPORTS

library(dplyr)
library(Quandl)
library(quantmod)
library(openxlsx)
library(tidyverse)

# CARRY TRADE - CFTC ####

Quandl.api_key("CzGHbKKu-jd4rczuZQdQ")

## FUTURES ONLY

CHFF <- Quandl("CFTC/092741_F_L_ALL", api_key="CzGHbKKu-jd4rczuZQdQ")

F.list <- lst(CHFF)
res <- lapply(
  F.list, 
  function(x)
  {
    names(x)[names(x) == "Open Interest"] <- "OI"
    names(x)[names(x) == "Noncommercial Long"] <- "Long"
    names(x)[names(x) == "Noncommercial Short"] <- "Short"
    names(x)[names(x) == "Commercial Long"] <- "CLong"
    names(x)[names(x) == "Commercial Short"] <- "CShort"
    select(x, "Date", "Long", "Short", "OI", "CLong", "CShort")
  }  
)

list2env(res, .GlobalEnv)

CHFF <- arrange(CHFF, Date)

## FUTURES AND OPTIONS

CHFFO <- Quandl("CFTC/092741_FO_L_ALL", api_key="CzGHbKKu-jd4rczuZQdQ")

F.list1 <- lst(CHFFO)
res1 <- lapply(
  F.list1, 
  function(x)
  {
    names(x)[names(x) == "Open Interest"] <- "OI"
    names(x)[names(x) == "Noncommercial Long"] <- "Long"
    names(x)[names(x) == "Noncommercial Short"] <- "Short"
    names(x)[names(x) == "Commercial Long"] <- "CLong"
    names(x)[names(x) == "Commercial Short"] <- "CShort"
    select(x, "Date", "Long", "Short", "OI", "CLong", "CShort")
    }  
)

list2env(res1, .GlobalEnv)

CHFFO <- arrange(CHFFO, Date)

## TYPE OF TRADER (HEDGE FUNDS)

CHFTT <- Quandl("CFTC/092741_F_ALL", api_key="CzGHbKKu-jd4rczuZQdQ")

F.list2 <- lst(CHFTT)
res2 <- lapply(
  F.list2, 
  function(x)
  {
    names(x)[names(x) == "Open Interest"] <- "OI"
    names(x)[names(x) == "Leveraged Funds Longs"] <- "Long"
    names(x)[names(x) == "Leveraged Funds Shorts"] <- "Short"
    select(x, "Date", "Long", "Short", "OI")
  }  
)

list2env(res2, .GlobalEnv)

CHFTT <- arrange(CHFTT, Date)

## TYPE OF TRADER, INCLUDING OPTIONS (HEDGE FUNDS)

CHFTTFO <- Quandl("CFTC/092741_FO_ALL", api_key="CzGHbKKu-jd4rczuZQdQ")

F.list3 <- tibble::lst(CHFTTFO)
res3 <- lapply(
  F.list3, 
  function(x)
  {
    names(x)[names(x) == "Open Interest"] <- "OI"
    names(x)[names(x) == "Leveraged Funds Longs"] <- "Long"
    names(x)[names(x) == "Leveraged Funds Shorts"] <- "Short"
    select(x, "Date", "Long", "Short", "OI")
  }  
)

list2env(res3, .GlobalEnv)

CHFTTFO <- arrange(CHFTTFO, Date)

# CENTRAL BANK POLICY RATE - BIS ####

temp <- tempfile()
download.file("https://www.bis.org/statistics/full_webstats_cbpol_d_dataflow_csv_row.zip",temp)
BISIR <- read.table(unz(temp, "WEBSTATS_CBPOL_D_DATAFLOW_csv_row.csv"), header = F, sep = ",", stringsAsFactors = FALSE, 
                    na.strings = "NaN")
unlink(temp)

my.names <- BISIR[3,]
colnames(BISIR) <- my.names

BISIR <- tail(BISIR, -3)

BISIR <- dplyr::select(BISIR, "Time Period", "D:CH", "D:US", "D:JP", "D:GB", "D:XM")

colnames(BISIR) <- c("Date", "CHFIR", "USDIR", "JPYIR", "GBPIR", "EURIR")
BISIR$Date <- as.Date(BISIR$Date, format = "%Y-%m-%d")

# INTEREST RATES (BETTER!) - FRED ####

# CHF

getSymbols("CHFONTD156N", src = "FRED", from = "1900-01-01")
SPOTIR.CHF <- data.frame(Date = index(CHFONTD156N), coredata(CHFONTD156N))

getSymbols("CHF12MD156N", src = "FRED", from = "1900-01-01")
LT12MIR.CHF <- data.frame(Date = index(CHF12MD156N), coredata(CHF12MD156N))

getSymbols("CHF1WKD156N", src = "FRED", from = "1900-01-01")
ONEWIR.CHF <- data.frame(Date = index(CHF1WKD156N), coredata(CHF1WKD156N))

getSymbols("CHF1MTD156N", src = "FRED", from = "1900-01-01")
ONEMIR.CHF <- data.frame(Date = index(CHF1MTD156N), coredata(CHF1MTD156N))

getSymbols("CHF2MTD156N", src = "FRED", from = "1900-01-01")
TWOMIR.CHF <- data.frame(Date = index(CHF2MTD156N), coredata(CHF2MTD156N))

getSymbols("CHF3MTD156N", src = "FRED", from = "1900-01-01")
THREEMIR.CHF <- data.frame(Date = index(CHF3MTD156N), coredata(CHF3MTD156N))

getSymbols("CHF6MTD156N", src = "FRED", from = "1900-01-01")
SIXMIR.CHF <- data.frame(Date = index(CHF6MTD156N), coredata(CHF6MTD156N))

# EUR

getSymbols("EURONTD156N", src = "FRED", from = "1900-01-01")
SPOTIR.EUR <- data.frame(Date = index(EURONTD156N), coredata(EURONTD156N))

getSymbols("EUR12MD156N", src = "FRED", from = "1900-01-01")
LT12MIR.EUR <- data.frame(Date = index(EUR12MD156N), coredata(EUR12MD156N))

getSymbols("EUR1WKD156N", src = "FRED", from = "1900-01-01")
ONEWIR.EUR <- data.frame(Date = index(EUR1WKD156N), coredata(EUR1WKD156N))

getSymbols("EUR1MTD156N", src = "FRED", from = "1900-01-01")
ONEMIR.EUR <- data.frame(Date = index(EUR1MTD156N), coredata(EUR1MTD156N))

getSymbols("EUR2MTD156N", src = "FRED", from = "1900-01-01")
TWOMIR.EUR <- data.frame(Date = index(EUR2MTD156N), coredata(EUR2MTD156N))

getSymbols("EUR3MTD156N", src = "FRED", from = "1900-01-01")
THREEMIR.EUR <- data.frame(Date = index(EUR3MTD156N), coredata(EUR3MTD156N))

getSymbols("EUR6MTD156N", src = "FRED", from = "1900-01-01")
SIXMIR.EUR <- data.frame(Date = index(EUR6MTD156N), coredata(EUR6MTD156N))

# USD

getSymbols("USDONTD156N", src = "FRED", from = "1900-01-01")
SPOTIR.USD <- data.frame(Date = index(USDONTD156N), coredata(USDONTD156N))

getSymbols("USD12MD156N", src = "FRED", from = "1900-01-01")
LT12MIR.USD <- data.frame(Date = index(USD12MD156N), coredata(USD12MD156N))

getSymbols("USD1WKD156N", src = "FRED", from = "1900-01-01")
ONEWIR.USD <- data.frame(Date = index(USD1WKD156N), coredata(USD1WKD156N))

getSymbols("USD1MTD156N", src = "FRED", from = "1900-01-01")
ONEMIR.USD <- data.frame(Date = index(USD1MTD156N), coredata(USD1MTD156N))

getSymbols("USD2MTD156N", src = "FRED", from = "1900-01-01")
TWOMIR.USD <- data.frame(Date = index(USD2MTD156N), coredata(USD2MTD156N))

getSymbols("USD3MTD156N", src = "FRED", from = "1900-01-01")
THREEMIR.USD <- data.frame(Date = index(USD3MTD156N), coredata(USD3MTD156N))

getSymbols("USD6MTD156N", src = "FRED", from = "1900-01-01")
SIXMIR.USD <- data.frame(Date = index(USD6MTD156N), coredata(USD6MTD156N))

# GBP

getSymbols("GBPONTD156N", src = "FRED", from = "1900-01-01")
SPOTIR.GBP <- data.frame(Date = index(GBPONTD156N), coredata(GBPONTD156N))

getSymbols("GBP12MD156N", src = "FRED", from = "1900-01-01")
LT12MIR.GBP <- data.frame(Date = index(GBP12MD156N), coredata(GBP12MD156N))

getSymbols("GBP1WKD156N", src = "FRED", from = "1900-01-01")
ONEWIR.GBP <- data.frame(Date = index(GBP1WKD156N), coredata(GBP1WKD156N))

getSymbols("GBP1MTD156N", src = "FRED", from = "1900-01-01")
ONEMIR.GBP <- data.frame(Date = index(GBP1MTD156N), coredata(GBP1MTD156N))

getSymbols("GBP2MTD156N", src = "FRED", from = "1900-01-01")
TWOMIR.GBP <- data.frame(Date = index(GBP2MTD156N), coredata(GBP2MTD156N))

getSymbols("GBP3MTD156N", src = "FRED", from = "1900-01-01")
THREEMIR.GBP <- data.frame(Date = index(GBP3MTD156N), coredata(GBP3MTD156N))

getSymbols("GBP6MTD156N", src = "FRED", from = "1900-01-01")
SIXMIR.GBP <- data.frame(Date = index(GBP6MTD156N), coredata(GBP6MTD156N))

# JPY

getSymbols("JPYONTD156N", src = "FRED", from = "1900-01-01")
SPOTIR.JPY <- data.frame(Date = index(JPYONTD156N), coredata(JPYONTD156N))

getSymbols("JPY12MD156N", src = "FRED", from = "1900-01-01")
LT12MIR.JPY <- data.frame(Date = index(JPY12MD156N), coredata(JPY12MD156N))

getSymbols("JPY1WKD156N", src = "FRED", from = "1900-01-01")
ONEWIR.JPY <- data.frame(Date = index(JPY1WKD156N), coredata(JPY1WKD156N))

getSymbols("JPY1MTD156N", src = "FRED", from = "1900-01-01")
ONEMIR.JPY <- data.frame(Date = index(JPY1MTD156N), coredata(JPY1MTD156N))

getSymbols("JPY2MTD156N", src = "FRED", from = "1900-01-01")
TWOMIR.JPY <- data.frame(Date = index(JPY2MTD156N), coredata(JPY2MTD156N))

getSymbols("JPY3MTD156N", src = "FRED", from = "1900-01-01")
THREEMIR.JPY <- data.frame(Date = index(JPY3MTD156N), coredata(JPY3MTD156N))

getSymbols("JPY6MTD156N", src = "FRED", from = "1900-01-01")
SIXMIR.JPY <- data.frame(Date = index(JPY6MTD156N), coredata(JPY6MTD156N))

# EXCHANGE RATE - BIS ####

temp <- tempfile()
download.file("https://www.bis.org/statistics/full_webstats_xru_current_d_dataflow_csv_row.zip",temp)
BISER <- read.table(unz(temp, "WEBSTATS_XRU_CURRENT_D_DATAFLOW_csv_row.csv"), header = F, sep = ",", stringsAsFactors = FALSE, 
                    na.strings = "NaN")
unlink(temp)

my.names <- BISER[5,]
colnames(BISER) <- my.names

BISER <- tail(BISER, -5)

BISER <- dplyr::select(BISER, "Time Period", "D:CH:CHF:A")

colnames(BISER) <- c("Date", "CHFER")
BISER$Date <- as.Date(BISER$Date, format = "%Y-%m-%d")

# EFFECTIVE EXCHANGE RATE INDICES - BIS ####

temp <- tempfile()
download.file("https://www.bis.org/statistics/full_webstats_eer_d_dataflow_csv_row.zip",temp)
BISEER <- read.table(unz(temp, "WEBSTATS_EER_D_DATAFLOW_csv_row.csv"), header = F, sep = ",", stringsAsFactors = FALSE, 
                     na.strings = "NaN")
unlink(temp)

BISEER <- as.data.frame(BISEER, stringsAsFactors = F)

my.names <- BISEER[5,]
colnames(BISEER) <- my.names

BISEER <- tail(BISEER, -5)

BISEER <- dplyr::select(BISEER, "Time Period", "D:N:B:CH")

colnames(BISEER) <- c("Date", "CHFEER")
BISEER$Date <- as.Date(BISEER$Date, format = "%Y-%m-%d")

# EXCHANGE RATE - YAHOO FINANCE ####

# USDCHF

getSymbols("CHF=X", src = "yahoo", from = "1900-01-01")
USDCHF.DF <- data.frame(Date = index(`CHF=X`), coredata(`CHF=X`))

# CHFJPY

getSymbols("CHFJPY=X", src = "yahoo", from = "1900-01-01")
CHFJPY.DF <- data.frame(Date = index(`CHFJPY=X`), coredata(`CHFJPY=X`))

# JPYCHF

getSymbols("JPYCHF=X", src = "yahoo", from = "1900-01-01")
JPYCHF.DF <- data.frame(Date = index(`JPYCHF=X`), coredata(`JPYCHF=X`))

# EURCHF

getSymbols("EURCHF=X", src = "yahoo", from = "1900-01-01")
EURCHF.DF <- data.frame(Date = index(`EURCHF=X`), coredata(`EURCHF=X`))

# GBPCHF

getSymbols("GBPCHF=X", src = "yahoo", from = "1900-01-01")
GBPCHF.DF <- data.frame(Date = index(`GBPCHF=X`), coredata(`GBPCHF=X`))

# MARKET SENTIMENT - FRED ####

# CBOE Volatility Index: VIX (VIXCLS)

getSymbols("VIXCLS",src="FRED", from="1900-01-01")
VIXCLS.DF<-data.frame(Date=index(VIXCLS),coredata(VIXCLS))

# CBOE EuroCurrency ETF Volatility Index (EVZCLS)

getSymbols("EVZCLS",src="FRED", from="1900-01-01")
EVZCLS.DF<-data.frame(Date=index(EVZCLS),coredata(EVZCLS))

# STOCK MARKET INDEX - YAHOO FINANCE ####

# SMI PR (^SSMI)

getSymbols("^SSMI", src = "yahoo", from = "1900-01-01")
SSMI.DF <- data.frame(Date = index(SSMI), coredata(SSMI))

# S&P 500 (^GSPC)

getSymbols("^GSPC", src = "yahoo", from = "1900-01-01")
GSPC.DF <- data.frame(Date = index(GSPC), coredata(GSPC))

# EURONEXT 100 (^N100)

getSymbols("^N100", src = "yahoo", from = "1900-01-01")
N100.DF <- data.frame(Date = index(N100), coredata(N100))

# FTSE 100 (^FTSE)

getSymbols("^FTSE", src = "yahoo", from = "1900-01-01")
FTSE.DF <- data.frame(Date = index(FTSE), coredata(FTSE))

# Nikkei 225 (^N225)

getSymbols("^N225", src = "yahoo", from = "1900-01-01")
N225.DF <- data.frame(Date = index(N225), coredata(N225))

#### PREPARE DATA TO JOIN VARIABLES ####

# POLICY RATES (IR) ####

CHFIR <- as.data.frame(dplyr::select(BISIR, "Date", "CHFIR"))
CHFIR$CHFIR <- as.numeric(CHFIR$CHFIR)
CHFIR <- CHFIR %>%
  full_join(CHFF, by = "Date") %>%
  select(Date, CHFIR) %>%
  arrange(Date) %>%
  fill(CHFIR, .direction = "down")

USDIR <- as.data.frame(dplyr::select(BISIR, "Date", "USDIR"))
USDIR$USDIR <- as.numeric(USDIR$USDIR)
USDIR <- USDIR %>%
  full_join(CHFF, by = "Date") %>%
  select(Date, USDIR) %>%
  arrange(Date) %>%
  fill(USDIR, .direction = "down")

JPYIR <- as.data.frame(dplyr::select(BISIR, "Date", "JPYIR"))
JPYIR$JPYIR <- as.numeric(JPYIR$JPYIR)
JPYIR <- JPYIR %>%
  full_join(CHFF, by = "Date") %>%
  select(Date, JPYIR) %>%
  arrange(Date) %>%
  fill(JPYIR, .direction = "down")
#JPYIR <- JPYIR %>% fill(JPYIR, .direction = "down")

GBPIR <- as.data.frame(dplyr::select(BISIR, "Date", "GBPIR"))
GBPIR$GBPIR <- as.numeric(GBPIR$GBPIR)
GBPIR <- GBPIR %>%
  full_join(CHFF, by = "Date") %>%
  select(Date, GBPIR) %>%
  arrange(Date) %>%
  fill(GBPIR, .direction = "down")

EURIR <- as.data.frame(dplyr::select(BISIR, "Date", "EURIR"))
EURIR$EURIR <- as.numeric(EURIR$EURIR)
EURIR <- EURIR %>%
  full_join(CHFF, by = "Date") %>%
  select(Date, EURIR) %>%
  arrange(Date) %>%
  fill(EURIR, .direction = "down")

# LIBOR RATES (ALTERNATIVES TO IR) ####

# CHF

names(SPOTIR.CHF)[names(SPOTIR.CHF) == "CHFONTD156N"] <- "SPOTIRCHF"
SPOTIR.CHF <- arrange(SPOTIR.CHF, Date)
SPOTIR.CHF <- SPOTIR.CHF %>% 
  full_join(CHFF, by = "Date") %>%
  select(Date, SPOTIRCHF) %>%
  arrange(Date) %>%
  fill(SPOTIRCHF, .direction = "down")

names(LT12MIR.CHF)[names(LT12MIR.CHF) == "CHF12MD156N"] <- "LT12MIRCHF"
LT12MIR.CHF <- arrange(LT12MIR.CHF, Date)
LT12MIR.CHF <- LT12MIR.CHF %>% 
  full_join(CHFF, by = "Date") %>%
  select(Date, LT12MIRCHF) %>%
  arrange(Date) %>%
  fill(LT12MIRCHF, .direction = "down")

names(ONEWIR.CHF)[names(ONEWIR.CHF) == "CHF1WKD156N"] <- "ONEWIRCHF"
ONEWIR.CHF <- arrange(ONEWIR.CHF, Date)
ONEWIR.CHF <- ONEWIR.CHF %>% 
  full_join(CHFF, by = "Date") %>%
  select(Date, ONEWIRCHF) %>%
  arrange(Date) %>%
  fill(ONEWIRCHF, .direction = "down")

names(ONEMIR.CHF)[names(ONEMIR.CHF) == "CHF1MTD156N"] <- "ONEMIRCHF"
ONEMIR.CHF <- arrange(ONEMIR.CHF, Date)
ONEMIR.CHF <- ONEMIR.CHF %>% 
  full_join(CHFF, by = "Date") %>%
  select(Date, ONEMIRCHF) %>%
  arrange(Date) %>%
  fill(ONEMIRCHF, .direction = "down")

names(TWOMIR.CHF)[names(TWOMIR.CHF) == "CHF2MTD156N"] <- "TWOMIRCHF"
TWOMIR.CHF <- arrange(TWOMIR.CHF, Date)
TWOMIR.CHF <- TWOMIR.CHF %>% 
  full_join(CHFF, by = "Date") %>%
  select(Date, TWOMIRCHF) %>%
  arrange(Date) %>%
  fill(TWOMIRCHF, .direction = "down")

names(THREEMIR.CHF)[names(THREEMIR.CHF) == "CHF3MTD156N"] <- "THREEMIRCHF"
THREEMIR.CHF <- arrange(THREEMIR.CHF, Date)
THREEMIR.CHF <- THREEMIR.CHF %>% 
  full_join(CHFF, by = "Date") %>%
  select(Date, THREEMIRCHF) %>%
  arrange(Date) %>%
  fill(THREEMIRCHF, .direction = "down")

names(SIXMIR.CHF)[names(SIXMIR.CHF) == "CHF6MTD156N"] <- "SIXMIRCHF"
SIXMIR.CHF <- arrange(SIXMIR.CHF, Date)
SIXMIR.CHF <- SIXMIR.CHF %>% 
  full_join(CHFF, by = "Date") %>%
  select(Date, SIXMIRCHF) %>%
  arrange(Date) %>%
  fill(SIXMIRCHF, .direction = "down")

# USD

names(SPOTIR.USD)[names(SPOTIR.USD) == "USDONTD156N"] <- "SPOTIRUSD"
SPOTIR.USD <- arrange(SPOTIR.USD, Date)
SPOTIR.USD <- SPOTIR.USD %>% 
  full_join(CHFF, by = "Date") %>%
  select(Date, SPOTIRUSD) %>%
  arrange(Date) %>%
  fill(SPOTIRUSD, .direction = "down")

names(LT12MIR.USD)[names(LT12MIR.USD) == "USD12MD156N"] <- "LT12MIRUSD"
LT12MIR.USD <- arrange(LT12MIR.USD, Date)
LT12MIR.USD <- LT12MIR.USD %>% 
  full_join(CHFF, by = "Date") %>%
  select(Date, LT12MIRUSD) %>%
  arrange(Date) %>%
  fill(LT12MIRUSD, .direction = "down")

names(ONEWIR.USD)[names(ONEWIR.USD) == "USD1WKD156N"] <- "ONEWIRUSD"
ONEWIR.USD <- arrange(ONEWIR.USD, Date)
ONEWIR.USD <- ONEWIR.USD %>% 
  full_join(CHFF, by = "Date") %>%
  select(Date, ONEWIRUSD) %>%
  arrange(Date) %>%
  fill(ONEWIRUSD, .direction = "down")

names(ONEMIR.USD)[names(ONEMIR.USD) == "USD1MTD156N"] <- "ONEMIRUSD"
ONEMIR.USD <- arrange(ONEMIR.USD, Date)
ONEMIR.USD <- ONEMIR.USD %>% 
  full_join(CHFF, by = "Date") %>%
  select(Date, ONEMIRUSD) %>%
  arrange(Date) %>%
  fill(ONEMIRUSD, .direction = "down")

names(TWOMIR.USD)[names(TWOMIR.USD) == "USD2MTD156N"] <- "TWOMIRUSD"
TWOMIR.USD <- arrange(TWOMIR.USD, Date)
TWOMIR.USD <- TWOMIR.USD %>% 
  full_join(CHFF, by = "Date") %>%
  select(Date, TWOMIRUSD) %>%
  arrange(Date) %>%
  fill(TWOMIRUSD, .direction = "down")

names(THREEMIR.USD)[names(THREEMIR.USD) == "USD3MTD156N"] <- "THREEMIRUSD"
THREEMIR.USD <- arrange(THREEMIR.USD, Date)
THREEMIR.USD <- THREEMIR.USD %>% 
  full_join(CHFF, by = "Date") %>%
  select(Date, THREEMIRUSD) %>%
  arrange(Date) %>%
  fill(THREEMIRUSD, .direction = "down")

names(SIXMIR.USD)[names(SIXMIR.USD) == "USD6MTD156N"] <- "SIXMIRUSD"
SIXMIR.USD <- arrange(SIXMIR.USD, Date)
SIXMIR.USD <- SIXMIR.USD %>% 
  full_join(CHFF, by = "Date") %>%
  select(Date, SIXMIRUSD) %>%
  arrange(Date) %>%
  fill(SIXMIRUSD, .direction = "down")

# EUR

names(SPOTIR.EUR)[names(SPOTIR.EUR) == "EURONTD156N"] <- "SPOTIREUR"
SPOTIR.EUR <- arrange(SPOTIR.EUR, Date)
SPOTIR.EUR <- SPOTIR.EUR %>% 
  full_join(CHFF, by = "Date") %>%
  select(Date, SPOTIREUR) %>%
  arrange(Date) %>%
  fill(SPOTIREUR, .direction = "down")

names(LT12MIR.EUR)[names(LT12MIR.EUR) == "EUR12MD156N"] <- "LT12MIREUR"
LT12MIR.EUR <- arrange(LT12MIR.EUR, Date)
LT12MIR.EUR <- LT12MIR.EUR %>% 
  full_join(CHFF, by = "Date") %>%
  select(Date, LT12MIREUR) %>%
  arrange(Date) %>%
  fill(LT12MIREUR, .direction = "down")

names(ONEWIR.EUR)[names(ONEWIR.EUR) == "EUR1WKD156N"] <- "ONEWIREUR"
ONEWIR.EUR <- arrange(ONEWIR.EUR, Date)
ONEWIR.EUR <- ONEWIR.EUR %>% 
  full_join(CHFF, by = "Date") %>%
  select(Date, ONEWIREUR) %>%
  arrange(Date) %>%
  fill(ONEWIREUR, .direction = "down")

names(ONEMIR.EUR)[names(ONEMIR.EUR) == "EUR1MTD156N"] <- "ONEMIREUR"
ONEMIR.EUR <- arrange(ONEMIR.EUR, Date)
ONEMIR.EUR <- ONEMIR.EUR %>% 
  full_join(CHFF, by = "Date") %>%
  select(Date, ONEMIREUR) %>%
  arrange(Date) %>%
  fill(ONEMIREUR, .direction = "down")

names(TWOMIR.EUR)[names(TWOMIR.EUR) == "EUR2MTD156N"] <- "TWOMIREUR"
TWOMIR.EUR <- arrange(TWOMIR.EUR, Date)
TWOMIR.EUR <- TWOMIR.EUR %>% 
  full_join(CHFF, by = "Date") %>%
  select(Date, TWOMIREUR) %>%
  arrange(Date) %>%
  fill(TWOMIREUR, .direction = "down")

names(THREEMIR.EUR)[names(THREEMIR.EUR) == "EUR3MTD156N"] <- "THREEMIREUR"
THREEMIR.EUR <- arrange(THREEMIR.EUR, Date)
THREEMIR.EUR <- THREEMIR.EUR %>% 
  full_join(CHFF, by = "Date") %>%
  select(Date, THREEMIREUR) %>%
  arrange(Date) %>%
  fill(THREEMIREUR, .direction = "down")

names(SIXMIR.EUR)[names(SIXMIR.EUR) == "EUR6MTD156N"] <- "SIXMIREUR"
SIXMIR.EUR <- arrange(SIXMIR.EUR, Date)
SIXMIR.EUR <- SIXMIR.EUR %>% 
  full_join(CHFF, by = "Date") %>%
  select(Date, SIXMIREUR) %>%
  arrange(Date) %>%
  fill(SIXMIREUR, .direction = "down")

# GBP

names(SPOTIR.GBP)[names(SPOTIR.GBP) == "GBPONTD156N"] <- "SPOTIRGBP"
SPOTIR.GBP <- arrange(SPOTIR.GBP, Date)
SPOTIR.GBP <- SPOTIR.GBP %>% 
  full_join(CHFF, by = "Date") %>%
  select(Date, SPOTIRGBP) %>%
  arrange(Date) %>%
  fill(SPOTIRGBP, .direction = "down")

names(LT12MIR.GBP)[names(LT12MIR.GBP) == "GBP12MD156N"] <- "LT12MIRGBP"
LT12MIR.GBP <- arrange(LT12MIR.GBP, Date)
LT12MIR.GBP <- LT12MIR.GBP %>% 
  full_join(CHFF, by = "Date") %>%
  select(Date, LT12MIRGBP) %>%
  arrange(Date) %>%
  fill(LT12MIRGBP, .direction = "down")

names(ONEWIR.GBP)[names(ONEWIR.GBP) == "GBP1WKD156N"] <- "ONEWIRGBP"
ONEWIR.GBP <- arrange(ONEWIR.GBP, Date)
ONEWIR.GBP <- ONEWIR.GBP %>% 
  full_join(CHFF, by = "Date") %>%
  select(Date, ONEWIRGBP) %>%
  arrange(Date) %>%
  fill(ONEWIRGBP, .direction = "down")

names(ONEMIR.GBP)[names(ONEMIR.GBP) == "GBP1MTD156N"] <- "ONEMIRGBP"
ONEMIR.GBP <- arrange(ONEMIR.GBP, Date)
ONEMIR.GBP <- ONEMIR.GBP %>% 
  full_join(CHFF, by = "Date") %>%
  select(Date, ONEMIRGBP) %>%
  arrange(Date) %>%
  fill(ONEMIRGBP, .direction = "down")

names(TWOMIR.GBP)[names(TWOMIR.GBP) == "GBP2MTD156N"] <- "TWOMIRGBP"
TWOMIR.GBP <- arrange(TWOMIR.GBP, Date)
TWOMIR.GBP <- TWOMIR.GBP %>% 
  full_join(CHFF, by = "Date") %>%
  select(Date, TWOMIRGBP) %>%
  arrange(Date) %>%
  fill(TWOMIRGBP, .direction = "down")

names(THREEMIR.GBP)[names(THREEMIR.GBP) == "GBP3MTD156N"] <- "THREEMIRGBP"
THREEMIR.GBP <- arrange(THREEMIR.GBP, Date)
THREEMIR.GBP <- THREEMIR.GBP %>% 
  full_join(CHFF, by = "Date") %>%
  select(Date, THREEMIRGBP) %>%
  arrange(Date) %>%
  fill(THREEMIRGBP, .direction = "down")

names(SIXMIR.GBP)[names(SIXMIR.GBP) == "GBP6MTD156N"] <- "SIXMIRGBP"
SIXMIR.GBP <- arrange(SIXMIR.GBP, Date)
SIXMIR.GBP <- SIXMIR.GBP %>% 
  full_join(CHFF, by = "Date") %>%
  select(Date, SIXMIRGBP) %>%
  arrange(Date) %>%
  fill(SIXMIRGBP, .direction = "down")

# JPY

names(SPOTIR.JPY)[names(SPOTIR.JPY) == "JPYONTD156N"] <- "SPOTIRJPY"
SPOTIR.JPY <- arrange(SPOTIR.JPY, Date)
SPOTIR.JPY <- SPOTIR.JPY %>% 
  full_join(CHFF, by = "Date") %>%
  select(Date, SPOTIRJPY) %>%
  arrange(Date) %>%
  fill(SPOTIRJPY, .direction = "down")

names(LT12MIR.JPY)[names(LT12MIR.JPY) == "JPY12MD156N"] <- "LT12MIRJPY"
LT12MIR.JPY <- arrange(LT12MIR.JPY, Date)
LT12MIR.JPY <- LT12MIR.JPY %>% 
  full_join(CHFF, by = "Date") %>%
  select(Date, LT12MIRJPY) %>%
  arrange(Date) %>%
  fill(LT12MIRJPY, .direction = "down")

names(ONEWIR.JPY)[names(ONEWIR.JPY) == "JPY1WKD156N"] <- "ONEWIRJPY"
ONEWIR.JPY <- arrange(ONEWIR.JPY, Date)
ONEWIR.JPY <- ONEWIR.JPY %>% 
  full_join(CHFF, by = "Date") %>%
  select(Date, ONEWIRJPY) %>%
  arrange(Date) %>%
  fill(ONEWIRJPY, .direction = "down")

names(ONEMIR.JPY)[names(ONEMIR.JPY) == "JPY1MTD156N"] <- "ONEMIRJPY"
ONEMIR.JPY <- arrange(ONEMIR.JPY, Date)
ONEMIR.JPY <- ONEMIR.JPY %>% 
  full_join(CHFF, by = "Date") %>%
  select(Date, ONEMIRJPY) %>%
  arrange(Date) %>%
  fill(ONEMIRJPY, .direction = "down")

names(TWOMIR.JPY)[names(TWOMIR.JPY) == "JPY2MTD156N"] <- "TWOMIRJPY"
TWOMIR.JPY <- arrange(TWOMIR.JPY, Date)
TWOMIR.JPY <- TWOMIR.JPY %>% 
  full_join(CHFF, by = "Date") %>%
  select(Date, TWOMIRJPY) %>%
  arrange(Date) %>%
  fill(TWOMIRJPY, .direction = "down")

names(THREEMIR.JPY)[names(THREEMIR.JPY) == "JPY3MTD156N"] <- "THREEMIRJPY"
THREEMIR.JPY <- arrange(THREEMIR.JPY, Date)
THREEMIR.JPY <- THREEMIR.JPY %>% 
  full_join(CHFF, by = "Date") %>%
  select(Date, THREEMIRJPY) %>%
  arrange(Date) %>%
  fill(THREEMIRJPY, .direction = "down")

names(SIXMIR.JPY)[names(SIXMIR.JPY) == "JPY6MTD156N"] <- "SIXMIRJPY"
SIXMIR.JPY <- arrange(SIXMIR.JPY, Date)
SIXMIR.JPY <- SIXMIR.JPY %>% 
  full_join(CHFF, by = "Date") %>%
  select(Date, SIXMIRJPY) %>%
  arrange(Date) %>%
  fill(SIXMIRJPY, .direction = "down")

# EXCHANGE RATE - BIS ####

CHFER <- as.data.frame(dplyr::select(BISER, "Date", "CHFER"))
names(CHFER)[names(CHFER) == "CHFER"] <- "ER"
CHFER$ER <- as.numeric(CHFER$ER)
CHFER <- CHFER %>%
  full_join(CHFF, by = "Date") %>%
  select(Date, ER) %>% 
  arrange(Date) %>%
  fill(ER, .direction = "down")

CHFEER <- as.data.frame(dplyr::select(BISEER, "Date", "CHFEER"))
names(CHFEER)[names(CHFEER) == "CHFEER"] <- "EER"
CHFEER$EER <- as.numeric(CHFEER$EER)
CHFEER <- CHFEER %>%
  full_join(CHFF, by = "Date") %>%
  select(Date, EER) %>% 
  arrange(Date) %>%
  fill(EER, .direction = "down")

# EXCHANGE RATE - YAHOO FINANCE ####

names(USDCHF.DF)[names(USDCHF.DF) == "CHF.X.Close"] <- "USDCHF"
USDCHF.DF <- USDCHF.DF %>% 
  full_join(CHFF, by = "Date") %>%
  select(Date, USDCHF) %>%
  arrange(Date) %>%
  fill(USDCHF, .direction = "down")

names(CHFJPY.DF)[names(CHFJPY.DF) == "CHFJPY.X.Close"] <- "CHFJPY"
CHFJPY.DF <- CHFJPY.DF %>% 
  full_join(CHFF, by = "Date") %>%
  select(Date, CHFJPY) %>%
  arrange(Date) %>%
  fill(CHFJPY, .direction = "down")

names(JPYCHF.DF)[names(JPYCHF.DF) == "JPYCHF.X.Close"] <- "JPYCHF"
JPYCHF.DF <- JPYCHF.DF %>% 
  full_join(CHFF, by = "Date") %>%
  select(Date, JPYCHF) %>%
  arrange(Date) %>%
  fill(JPYCHF, .direction = "down")

names(EURCHF.DF)[names(EURCHF.DF) == "EURCHF.X.Close"] <- "EURCHF"
EURCHF.DF <- EURCHF.DF %>% 
  full_join(CHFF, by = "Date") %>%
  select(Date, EURCHF) %>%
  arrange(Date) %>%
  fill(EURCHF, .direction = "down")

names(GBPCHF.DF)[names(GBPCHF.DF) == "GBPCHF.X.Close"] <- "GBPCHF"
GBPCHF.DF <- GBPCHF.DF %>% 
  full_join(CHFF, by = "Date") %>%
  select(Date, GBPCHF) %>%
  arrange(Date) %>%
  fill(GBPCHF, .direction = "down")

# MARKET SENTIMENT (VIX) ####

names(VIXCLS.DF)[names(VIXCLS.DF) == "VIXCLS"] <- "VIX"
VIXCLS.DF <- VIXCLS.DF %>% 
  full_join(CHFF, by = "Date") %>%
  select(Date, VIX) %>%
  arrange(Date) %>%
  fill(VIX, .direction = "down")

names(EVZCLS.DF)[names(EVZCLS.DF) == "EVZCLS"] <- "EURVIX"
EVZCLS.DF <- EVZCLS.DF %>% 
  full_join(CHFF, by = "Date") %>%
  select(Date, EURVIX) %>%
  arrange(Date) %>%
  fill(EURVIX, .direction = "down")

# STOCK MARKET INDICES ####

names(SSMI.DF)[names(SSMI.DF) == "SSMI.Close"] <- "SM"
SSMI.DF <- SSMI.DF %>% 
  full_join(CHFF, by = "Date") %>%
  select(Date, SM) %>%
  arrange(Date) %>%
  fill(SM, .direction = "down")

names(GSPC.DF)[names(GSPC.DF) == "GSPC.Close"] <- "SMUSD"
GSPC.DF <- GSPC.DF %>% 
  full_join(CHFF, by = "Date") %>%
  select(Date, SMUSD) %>%
  arrange(Date) %>%
  fill(SMUSD, .direction = "down")

names(N100.DF)[names(N100.DF) == "N100.Close"] <- "SMEUR"
N100.DF <- N100.DF %>% 
  full_join(CHFF, by = "Date") %>%
  select(Date, SMEUR) %>%
  arrange(Date) %>%
  fill(SMEUR, .direction = "down")

names(FTSE.DF)[names(FTSE.DF) == "FTSE.Close"] <- "SMGBP"
FTSE.DF <- FTSE.DF %>% 
  full_join(CHFF, by = "Date") %>%
  select(Date, SMGBP) %>%
  arrange(Date) %>%
  fill(SMGBP, .direction = "down")

names(N225.DF)[names(N225.DF) == "N225.Close"] <- "SMJPY"
N225.DF <- N225.DF %>% 
  full_join(CHFF, by = "Date") %>%
  select(Date, SMJPY) %>%
  arrange(Date) %>%
  fill(SMJPY, .direction = "down")

#### CREATE DATASETS ####

# FUTURES ####

CHF <- left_join(CHFF, CHFIR, by = c("Date")) %>%
  select(c(Date, OI, Long, Short, CHFIR))
CHF <- left_join(CHF, USDIR, by = c("Date"))
CHF <- left_join(CHF, JPYIR, by = c("Date"))
CHF <- left_join(CHF, GBPIR, by = c("Date"))
CHF <- left_join(CHF, EURIR, by = c("Date"))
CHF <- left_join(CHF, SPOTIR.CHF, by = c("Date"))
CHF <- left_join(CHF, LT12MIR.CHF, by = c("Date"))
CHF <- left_join(CHF, ONEWIR.CHF, by = c("Date"))
CHF <- left_join(CHF, ONEMIR.CHF, by = c("Date"))
CHF <- left_join(CHF, TWOMIR.CHF, by = c("Date"))
CHF <- left_join(CHF, THREEMIR.CHF, by = c("Date"))
CHF <- left_join(CHF, SIXMIR.CHF, by = c("Date"))
CHF <- left_join(CHF, SPOTIR.USD, by = c("Date"))
CHF <- left_join(CHF, LT12MIR.USD, by = c("Date"))
CHF <- left_join(CHF, ONEWIR.USD, by = c("Date"))
CHF <- left_join(CHF, ONEMIR.USD, by = c("Date"))
CHF <- left_join(CHF, TWOMIR.USD, by = c("Date"))
CHF <- left_join(CHF, THREEMIR.USD, by = c("Date"))
CHF <- left_join(CHF, SIXMIR.USD, by = c("Date"))
CHF <- left_join(CHF, SPOTIR.EUR, by = c("Date"))
CHF <- left_join(CHF, LT12MIR.EUR, by = c("Date"))
CHF <- left_join(CHF, ONEWIR.EUR, by = c("Date"))
CHF <- left_join(CHF, ONEMIR.EUR, by = c("Date"))
CHF <- left_join(CHF, TWOMIR.EUR, by = c("Date"))
CHF <- left_join(CHF, THREEMIR.EUR, by = c("Date"))
CHF <- left_join(CHF, SIXMIR.EUR, by = c("Date"))
CHF <- left_join(CHF, SPOTIR.GBP, by = c("Date"))
CHF <- left_join(CHF, LT12MIR.GBP, by = c("Date"))
CHF <- left_join(CHF, ONEWIR.GBP, by = c("Date"))
CHF <- left_join(CHF, ONEMIR.GBP, by = c("Date"))
CHF <- left_join(CHF, TWOMIR.GBP, by = c("Date"))
CHF <- left_join(CHF, THREEMIR.GBP, by = c("Date"))
CHF <- left_join(CHF, SIXMIR.GBP, by = c("Date"))
CHF <- left_join(CHF, SPOTIR.JPY, by = c("Date"))
CHF <- left_join(CHF, LT12MIR.JPY, by = c("Date"))
CHF <- left_join(CHF, ONEWIR.JPY, by = c("Date"))
CHF <- left_join(CHF, ONEMIR.JPY, by = c("Date"))
CHF <- left_join(CHF, TWOMIR.JPY, by = c("Date"))
CHF <- left_join(CHF, THREEMIR.JPY, by = c("Date"))
CHF <- left_join(CHF, SIXMIR.JPY, by = c("Date"))
CHF <- left_join(CHF, CHFER, by = c("Date"))
CHF <- left_join(CHF, CHFEER, by = c("Date"))
CHF <- left_join(CHF, USDCHF.DF, by = c("Date"))
CHF <- left_join(CHF, CHFJPY.DF, by = c("Date"))
CHF <- left_join(CHF, JPYCHF.DF, by = c("Date"))
CHF <- left_join(CHF, EURCHF.DF, by = c("Date"))
CHF <- left_join(CHF, GBPCHF.DF, by = c("Date"))
CHF <- left_join(CHF, VIXCLS.DF, by = c("Date"))
CHF <- left_join(CHF, EVZCLS.DF, by = c("Date"))
CHF <- left_join(CHF, SSMI.DF, by = c("Date"))
CHF <- left_join(CHF, GSPC.DF, by = c("Date"))
CHF <- left_join(CHF, N100.DF, by = c("Date"))
CHF <- left_join(CHF, FTSE.DF, by = c("Date"))
CHF <- left_join(CHF, N225.DF, by = c("Date"))

CHF$CT <- (CHF$Short - CHF$Long)/CHF$OI
CHF$CTD <- CHF$Short - CHF$Long
CHF$CTR <- CHF$Short/CHF$Long
CHF$LCTR <- log(CHF$Short/CHF$Long)
CHF$IRDUSD <- CHF$CHFIR - CHF$USDIR
CHF$IRDEUR <- CHF$CHFIR - CHF$EURIR
CHF$IRDGBP <- CHF$CHFIR - CHF$GBPIR
CHF$IRDJPY <- CHF$CHFIR - CHF$JPYIR
CHF$IRDUSDSPOT <- CHF$SPOTIRCHF - CHF$SPOTIRUSD
CHF$IRDEURSPOT <- CHF$SPOTIRCHF - CHF$SPOTIREUR
CHF$IRDGBPSPOT <- CHF$SPOTIRCHF - CHF$SPOTIRGBP
CHF$IRDJPYSPOT <- CHF$SPOTIRCHF - CHF$SPOTIRJPY
CHF$IRDUSDLT <- CHF$LT12MIRCHF - CHF$LT12MIRUSD
CHF$IRDEURLT <- CHF$LT12MIRCHF - CHF$LT12MIREUR
CHF$IRDGBPLT <- CHF$LT12MIRCHF - CHF$LT12MIRGBP
CHF$IRDJPYLT <- CHF$LT12MIRCHF - CHF$LT12MIRJPY

write.xlsx(CHF, file = "C:/Papier-Guillaume/LATEST DATA AND ESTIMATIONS/CTF/Final version/NEW VERSION/CHF.xlsx", 
           append = F, row.names = F)

# STATA FILE FOR THE PAPER "CARRY TRADE AND NEGATIVE POLICY INTEREST RATES IN SWITZERLAND"

CHFPAPER <- subset(CHF, Date >= "2014-12-23")
rownames(CHFPAPER) <- NULL
write.xlsx(CHFPAPER, file = "C:/Papier-Guillaume/LATEST DATA AND ESTIMATIONS/CTF/Final version/NEW VERSION/CHFPAPER.xlsx", 
           append = F, row.names = F)

# FUTURES AND OPTIONS ####

CHFO <- left_join(CHFFO, CHFIR, by = c("Date")) %>%
  select(c(Date, OI, Long, Short, CHFIR))
CHFO <- left_join(CHFO, USDIR, by = c("Date"))
CHFO <- left_join(CHFO, JPYIR, by = c("Date"))
CHFO <- left_join(CHFO, GBPIR, by = c("Date"))
CHFO <- left_join(CHFO, EURIR, by = c("Date"))
CHFO <- left_join(CHFO, SPOTIR.CHF, by = c("Date"))
CHFO <- left_join(CHFO, LT12MIR.CHF, by = c("Date"))
CHFO <- left_join(CHFO, ONEWIR.CHF, by = c("Date"))
CHFO <- left_join(CHFO, ONEMIR.CHF, by = c("Date"))
CHFO <- left_join(CHFO, TWOMIR.CHF, by = c("Date"))
CHFO <- left_join(CHFO, THREEMIR.CHF, by = c("Date"))
CHFO <- left_join(CHFO, SIXMIR.CHF, by = c("Date"))
CHFO <- left_join(CHFO, SPOTIR.USD, by = c("Date"))
CHFO <- left_join(CHFO, LT12MIR.USD, by = c("Date"))
CHFO <- left_join(CHFO, ONEWIR.USD, by = c("Date"))
CHFO <- left_join(CHFO, ONEMIR.USD, by = c("Date"))
CHFO <- left_join(CHFO, TWOMIR.USD, by = c("Date"))
CHFO <- left_join(CHFO, THREEMIR.USD, by = c("Date"))
CHFO <- left_join(CHFO, SIXMIR.USD, by = c("Date"))
CHFO <- left_join(CHFO, SPOTIR.EUR, by = c("Date"))
CHFO <- left_join(CHFO, LT12MIR.EUR, by = c("Date"))
CHFO <- left_join(CHFO, ONEWIR.EUR, by = c("Date"))
CHFO <- left_join(CHFO, ONEMIR.EUR, by = c("Date"))
CHFO <- left_join(CHFO, TWOMIR.EUR, by = c("Date"))
CHFO <- left_join(CHFO, THREEMIR.EUR, by = c("Date"))
CHFO <- left_join(CHFO, SIXMIR.EUR, by = c("Date"))
CHFO <- left_join(CHFO, SPOTIR.GBP, by = c("Date"))
CHFO <- left_join(CHFO, LT12MIR.GBP, by = c("Date"))
CHFO <- left_join(CHFO, ONEWIR.GBP, by = c("Date"))
CHFO <- left_join(CHFO, ONEMIR.GBP, by = c("Date"))
CHFO <- left_join(CHFO, TWOMIR.GBP, by = c("Date"))
CHFO <- left_join(CHFO, THREEMIR.GBP, by = c("Date"))
CHFO <- left_join(CHFO, SIXMIR.GBP, by = c("Date"))
CHFO <- left_join(CHFO, SPOTIR.JPY, by = c("Date"))
CHFO <- left_join(CHFO, LT12MIR.JPY, by = c("Date"))
CHFO <- left_join(CHFO, ONEWIR.JPY, by = c("Date"))
CHFO <- left_join(CHFO, ONEMIR.JPY, by = c("Date"))
CHFO <- left_join(CHFO, TWOMIR.JPY, by = c("Date"))
CHFO <- left_join(CHFO, THREEMIR.JPY, by = c("Date"))
CHFO <- left_join(CHFO, SIXMIR.JPY, by = c("Date"))
CHFO <- left_join(CHFO, CHFER, by = c("Date"))
CHFO <- left_join(CHFO, CHFEER, by = c("Date"))
CHFO <- left_join(CHFO, USDCHF.DF, by = c("Date"))
CHFO <- left_join(CHFO, CHFJPY.DF, by = c("Date"))
CHFO <- left_join(CHFO, JPYCHF.DF, by = c("Date"))
CHFO <- left_join(CHFO, EURCHF.DF, by = c("Date"))
CHFO <- left_join(CHFO, GBPCHF.DF, by = c("Date"))
CHFO <- left_join(CHFO, VIXCLS.DF, by = c("Date"))
CHFO <- left_join(CHFO, EVZCLS.DF, by = c("Date"))
CHFO <- left_join(CHFO, SSMI.DF, by = c("Date"))
CHFO <- left_join(CHFO, GSPC.DF, by = c("Date"))
CHFO <- left_join(CHFO, N100.DF, by = c("Date"))
CHFO <- left_join(CHFO, FTSE.DF, by = c("Date"))
CHFO <- left_join(CHFO, N225.DF, by = c("Date"))

CHFO$CT <- (CHFO$Short - CHFO$Long)/CHFO$OI
CHFO$CTD <- CHFO$Short - CHFO$Long
CHFO$CTR <- CHFO$Short/CHFO$Long
CHFO$LCTR <- log(CHFO$Short/CHFO$Long)
CHFO$IRDUSD <- CHFO$CHFIR - CHFO$USDIR
CHFO$IRDEUR <- CHFO$CHFIR - CHFO$EURIR
CHFO$IRDGBP <- CHFO$CHFIR - CHFO$GBPIR
CHFO$IRDJPY <- CHFO$CHFIR - CHFO$JPYIR
CHFO$IRDUSDSPOT <- CHFO$SPOTIRCHF - CHFO$SPOTIRUSD
CHFO$IRDEURSPOT <- CHFO$SPOTIRCHF - CHFO$SPOTIREUR
CHFO$IRDGBPSPOT <- CHFO$SPOTIRCHF - CHFO$SPOTIRGBP
CHFO$IRDJPYSPOT <- CHFO$SPOTIRCHF - CHFO$SPOTIRJPY
CHFO$IRDUSDLT <- CHFO$LT12MIRCHF - CHFO$LT12MIRUSD
CHFO$IRDEURLT <- CHFO$LT12MIRCHF - CHFO$LT12MIREUR
CHFO$IRDGBPLT <- CHFO$LT12MIRCHF - CHFO$LT12MIRGBP
CHFO$IRDJPYLT <- CHFO$LT12MIRCHF - CHFO$LT12MIRJPY

write.xlsx(CHFO, file = "C:/Papier-Guillaume/LATEST DATA AND ESTIMATIONS/CTF/Final version/NEW VERSION/CHFO.xlsx", 
           append = F, row.names = F)

# HEDGE FUNDS (FUTURES) ####

CHFHF <- left_join(CHFTT, CHFIR, by = c("Date")) %>%
  select(c(Date, OI, Long, Short, CHFIR))
CHFHF <- left_join(CHFHF, USDIR, by = c("Date"))
CHFHF <- left_join(CHFHF, JPYIR, by = c("Date"))
CHFHF <- left_join(CHFHF, GBPIR, by = c("Date"))
CHFHF <- left_join(CHFHF, EURIR, by = c("Date"))
CHFHF <- left_join(CHFHF, SPOTIR.CHF, by = c("Date"))
CHFHF <- left_join(CHFHF, LT12MIR.CHF, by = c("Date"))
CHFHF <- left_join(CHFHF, ONEWIR.CHF, by = c("Date"))
CHFHF <- left_join(CHFHF, ONEMIR.CHF, by = c("Date"))
CHFHF <- left_join(CHFHF, TWOMIR.CHF, by = c("Date"))
CHFHF <- left_join(CHFHF, THREEMIR.CHF, by = c("Date"))
CHFHF <- left_join(CHFHF, SIXMIR.CHF, by = c("Date"))
CHFHF <- left_join(CHFHF, SPOTIR.USD, by = c("Date"))
CHFHF <- left_join(CHFHF, LT12MIR.USD, by = c("Date"))
CHFHF <- left_join(CHFHF, ONEWIR.USD, by = c("Date"))
CHFHF <- left_join(CHFHF, ONEMIR.USD, by = c("Date"))
CHFHF <- left_join(CHFHF, TWOMIR.USD, by = c("Date"))
CHFHF <- left_join(CHFHF, THREEMIR.USD, by = c("Date"))
CHFHF <- left_join(CHFHF, SIXMIR.USD, by = c("Date"))
CHFHF <- left_join(CHFHF, SPOTIR.EUR, by = c("Date"))
CHFHF <- left_join(CHFHF, LT12MIR.EUR, by = c("Date"))
CHFHF <- left_join(CHFHF, ONEWIR.EUR, by = c("Date"))
CHFHF <- left_join(CHFHF, ONEMIR.EUR, by = c("Date"))
CHFHF <- left_join(CHFHF, TWOMIR.EUR, by = c("Date"))
CHFHF <- left_join(CHFHF, THREEMIR.EUR, by = c("Date"))
CHFHF <- left_join(CHFHF, SIXMIR.EUR, by = c("Date"))
CHFHF <- left_join(CHFHF, SPOTIR.GBP, by = c("Date"))
CHFHF <- left_join(CHFHF, LT12MIR.GBP, by = c("Date"))
CHFHF <- left_join(CHFHF, ONEWIR.GBP, by = c("Date"))
CHFHF <- left_join(CHFHF, ONEMIR.GBP, by = c("Date"))
CHFHF <- left_join(CHFHF, TWOMIR.GBP, by = c("Date"))
CHFHF <- left_join(CHFHF, THREEMIR.GBP, by = c("Date"))
CHFHF <- left_join(CHFHF, SIXMIR.GBP, by = c("Date"))
CHFHF <- left_join(CHFHF, SPOTIR.JPY, by = c("Date"))
CHFHF <- left_join(CHFHF, LT12MIR.JPY, by = c("Date"))
CHFHF <- left_join(CHFHF, ONEWIR.JPY, by = c("Date"))
CHFHF <- left_join(CHFHF, ONEMIR.JPY, by = c("Date"))
CHFHF <- left_join(CHFHF, TWOMIR.JPY, by = c("Date"))
CHFHF <- left_join(CHFHF, THREEMIR.JPY, by = c("Date"))
CHFHF <- left_join(CHFHF, SIXMIR.JPY, by = c("Date"))
CHFHF <- left_join(CHFHF, CHFER, by = c("Date"))
CHFHF <- left_join(CHFHF, CHFEER, by = c("Date"))
CHFHF <- left_join(CHFHF, USDCHF.DF, by = c("Date"))
CHFHF <- left_join(CHFHF, CHFJPY.DF, by = c("Date"))
CHFHF <- left_join(CHFHF, JPYCHF.DF, by = c("Date"))
CHFHF <- left_join(CHFHF, EURCHF.DF, by = c("Date"))
CHFHF <- left_join(CHFHF, GBPCHF.DF, by = c("Date"))
CHFHF <- left_join(CHFHF, VIXCLS.DF, by = c("Date"))
CHFHF <- left_join(CHFHF, EVZCLS.DF, by = c("Date"))
CHFHF <- left_join(CHFHF, SSMI.DF, by = c("Date"))
CHFHF <- left_join(CHFHF, GSPC.DF, by = c("Date"))
CHFHF <- left_join(CHFHF, N100.DF, by = c("Date"))
CHFHF <- left_join(CHFHF, FTSE.DF, by = c("Date"))
CHFHF <- left_join(CHFHF, N225.DF, by = c("Date"))

CHFHF$CT <- (CHFHF$Short - CHFHF$Long)/CHFHF$OI
CHFHF$CTD <- CHFHF$Short - CHFHF$Long
CHFHF$CTR <- CHFHF$Short/CHFHF$Long
CHFHF$LCTR <- log(CHFHF$Short/CHFHF$Long)
CHFHF$IRDUSD <- CHFHF$CHFIR - CHFHF$USDIR
CHFHF$IRDEUR <- CHFHF$CHFIR - CHFHF$EURIR
CHFHF$IRDGBP <- CHFHF$CHFIR - CHFHF$GBPIR
CHFHF$IRDJPY <- CHFHF$CHFIR - CHFHF$JPYIR
CHFHF$IRDUSDSPOT <- CHFHF$SPOTIRCHF - CHFHF$SPOTIRUSD
CHFHF$IRDEURSPOT <- CHFHF$SPOTIRCHF - CHFHF$SPOTIREUR
CHFHF$IRDGBPSPOT <- CHFHF$SPOTIRCHF - CHFHF$SPOTIRGBP
CHFHF$IRDJPYSPOT <- CHFHF$SPOTIRCHF - CHFHF$SPOTIRJPY
CHFHF$IRDUSDLT <- CHFHF$LT12MIRCHF - CHFHF$LT12MIRUSD
CHFHF$IRDEURLT <- CHFHF$LT12MIRCHF - CHFHF$LT12MIREUR
CHFHF$IRDGBPLT <- CHFHF$LT12MIRCHF - CHFHF$LT12MIRGBP
CHFHF$IRDJPYLT <- CHFHF$LT12MIRCHF - CHFHF$LT12MIRJPY

write.xlsx(CHFHF, file = "C:/Papier-Guillaume/LATEST DATA AND ESTIMATIONS/CTF/Final version/NEW VERSION/CHFHF.xlsx", 
           append = F, row.names = F)

# HEDGE FUNDS (FUTURES AND OPTIONS) ####

CHFHFO <- left_join(CHFTTFO, CHFIR, by = c("Date")) %>%
  select(c(Date, OI, Long, Short, CHFIR))
CHFHFO <- left_join(CHFHFO, USDIR, by = c("Date"))
CHFHFO <- left_join(CHFHFO, JPYIR, by = c("Date"))
CHFHFO <- left_join(CHFHFO, GBPIR, by = c("Date"))
CHFHFO <- left_join(CHFHFO, EURIR, by = c("Date"))
CHFHFO <- left_join(CHFHFO, SPOTIR.CHF, by = c("Date"))
CHFHFO <- left_join(CHFHFO, LT12MIR.CHF, by = c("Date"))
CHFHFO <- left_join(CHFHFO, ONEWIR.CHF, by = c("Date"))
CHFHFO <- left_join(CHFHFO, ONEMIR.CHF, by = c("Date"))
CHFHFO <- left_join(CHFHFO, TWOMIR.CHF, by = c("Date"))
CHFHFO <- left_join(CHFHFO, THREEMIR.CHF, by = c("Date"))
CHFHFO <- left_join(CHFHFO, SIXMIR.CHF, by = c("Date"))
CHFHFO <- left_join(CHFHFO, SPOTIR.USD, by = c("Date"))
CHFHFO <- left_join(CHFHFO, LT12MIR.USD, by = c("Date"))
CHFHFO <- left_join(CHFHFO, ONEWIR.USD, by = c("Date"))
CHFHFO <- left_join(CHFHFO, ONEMIR.USD, by = c("Date"))
CHFHFO <- left_join(CHFHFO, TWOMIR.USD, by = c("Date"))
CHFHFO <- left_join(CHFHFO, THREEMIR.USD, by = c("Date"))
CHFHFO <- left_join(CHFHFO, SIXMIR.USD, by = c("Date"))
CHFHFO <- left_join(CHFHFO, SPOTIR.EUR, by = c("Date"))
CHFHFO <- left_join(CHFHFO, LT12MIR.EUR, by = c("Date"))
CHFHFO <- left_join(CHFHFO, ONEWIR.EUR, by = c("Date"))
CHFHFO <- left_join(CHFHFO, ONEMIR.EUR, by = c("Date"))
CHFHFO <- left_join(CHFHFO, TWOMIR.EUR, by = c("Date"))
CHFHFO <- left_join(CHFHFO, THREEMIR.EUR, by = c("Date"))
CHFHFO <- left_join(CHFHFO, SIXMIR.EUR, by = c("Date"))
CHFHFO <- left_join(CHFHFO, SPOTIR.GBP, by = c("Date"))
CHFHFO <- left_join(CHFHFO, LT12MIR.GBP, by = c("Date"))
CHFHFO <- left_join(CHFHFO, ONEWIR.GBP, by = c("Date"))
CHFHFO <- left_join(CHFHFO, ONEMIR.GBP, by = c("Date"))
CHFHFO <- left_join(CHFHFO, TWOMIR.GBP, by = c("Date"))
CHFHFO <- left_join(CHFHFO, THREEMIR.GBP, by = c("Date"))
CHFHFO <- left_join(CHFHFO, SIXMIR.GBP, by = c("Date"))
CHFHFO <- left_join(CHFHFO, SPOTIR.JPY, by = c("Date"))
CHFHFO <- left_join(CHFHFO, LT12MIR.JPY, by = c("Date"))
CHFHFO <- left_join(CHFHFO, ONEWIR.JPY, by = c("Date"))
CHFHFO <- left_join(CHFHFO, ONEMIR.JPY, by = c("Date"))
CHFHFO <- left_join(CHFHFO, TWOMIR.JPY, by = c("Date"))
CHFHFO <- left_join(CHFHFO, THREEMIR.JPY, by = c("Date"))
CHFHFO <- left_join(CHFHFO, SIXMIR.JPY, by = c("Date"))
CHFHFO <- left_join(CHFHFO, CHFER, by = c("Date"))
CHFHFO <- left_join(CHFHFO, CHFEER, by = c("Date"))
CHFHFO <- left_join(CHFHFO, USDCHF.DF, by = c("Date"))
CHFHFO <- left_join(CHFHFO, CHFJPY.DF, by = c("Date"))
CHFHFO <- left_join(CHFHFO, JPYCHF.DF, by = c("Date"))
CHFHFO <- left_join(CHFHFO, EURCHF.DF, by = c("Date"))
CHFHFO <- left_join(CHFHFO, GBPCHF.DF, by = c("Date"))
CHFHFO <- left_join(CHFHFO, VIXCLS.DF, by = c("Date"))
CHFHFO <- left_join(CHFHFO, EVZCLS.DF, by = c("Date"))
CHFHFO <- left_join(CHFHFO, SSMI.DF, by = c("Date"))
CHFHFO <- left_join(CHFHFO, GSPC.DF, by = c("Date"))
CHFHFO <- left_join(CHFHFO, N100.DF, by = c("Date"))
CHFHFO <- left_join(CHFHFO, FTSE.DF, by = c("Date"))
CHFHFO <- left_join(CHFHFO, N225.DF, by = c("Date"))

CHFHFO$CT <- (CHFHFO$Short - CHFHFO$Long)/CHFHFO$OI
CHFHFO$CTD <- CHFHFO$Short - CHFHFO$Long
CHFHFO$CTR <- CHFHFO$Short/CHFHFO$Long
CHFHFO$LCTR <- log(CHFHFO$Short/CHFHFO$Long)
CHFHFO$IRDUSD <- CHFHFO$CHFIR - CHFHFO$USDIR
CHFHFO$IRDEUR <- CHFHFO$CHFIR - CHFHFO$EURIR
CHFHFO$IRDGBP <- CHFHFO$CHFIR - CHFHFO$GBPIR
CHFHFO$IRDJPY <- CHFHFO$CHFIR - CHFHFO$JPYIR
CHFHFO$IRDUSDSPOT <- CHFHFO$SPOTIRCHF - CHFHFO$SPOTIRUSD
CHFHFO$IRDEURSPOT <- CHFHFO$SPOTIRCHF - CHFHFO$SPOTIREUR
CHFHFO$IRDGBPSPOT <- CHFHFO$SPOTIRCHF - CHFHFO$SPOTIRGBP
CHFHFO$IRDJPYSPOT <- CHFHFO$SPOTIRCHF - CHFHFO$SPOTIRJPY
CHFHFO$IRDUSDLT <- CHFHFO$LT12MIRCHF - CHFHFO$LT12MIRUSD
CHFHFO$IRDEURLT <- CHFHFO$LT12MIRCHF - CHFHFO$LT12MIREUR
CHFHFO$IRDGBPLT <- CHFHFO$LT12MIRCHF - CHFHFO$LT12MIRGBP
CHFHFO$IRDJPYLT <- CHFHFO$LT12MIRCHF - CHFHFO$LT12MIRJPY

write.xlsx(CHFHFO, file = "C:/Papier-Guillaume/LATEST DATA AND ESTIMATIONS/CTF/Final version/NEW VERSION/CHFHFO.xlsx", 
           append = F, row.names = F)