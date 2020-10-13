library(dplyr)
library(openxlsx)
library(ggplot2)
library(extrafont)
loadfonts()

# FOLLOWING CHUFFART AND DELL'EVA (2020, p. 37)

# ALTERNATIVE PROXY FOR CARRY TRADES (CARRY EXCESS RETURNS)

# USING 7 FOR A WEEK (WEEKLY DATA)
# IT WORKED FOR THE USD, NOT THE EUR

CER <- list(SPOTIR.CHF, SPOTIR.USD, SPOTIR.EUR, SPOTIR.JPY, SPOTIR.GBP,
            USDCHF.DF, EURCHF.DF, CHFJPY.DF, GBPCHF.DF, JPYCHF.DF) %>%
  Reduce(function(dtf1, dtf2) left_join(dtf1, dtf2, by = "Date"), .)

CER <- CER %>% 
  mutate(USDCHF7 = lead(USDCHF, n = 7),
         EURCHF7 = lead(EURCHF, n = 7),
         CHFJPY7 = lead(CHFJPY, n = 7),
         GBPCHF7 = lead(GBPCHF, n = 7),
         JPYCHF7 = lead(JPYCHF, n = 7))

CER <- CER %>% 
  mutate(CERUSD = (SPOTIRUSD - SPOTIRCHF) + (log(USDCHF7) - log(USDCHF)),
         CEREUR = (SPOTIREUR - SPOTIRCHF) + (log(EURCHF7) - log(EURCHF)),
         CERJPY = (SPOTIRJPY - SPOTIRCHF) + (log(CHFJPY7) - log(CHFJPY)),
         CERGBP = (SPOTIRGBP - SPOTIRCHF) + (log(GBPCHF7) - log(GBPCHF)),
         CERJPY2 = (SPOTIRJPY - SPOTIRCHF) + (log(JPYCHF7) - log(JPYCHF))) #%>%
  #subset(Date >= "2014-12-23" & Date <="2020-09-24")

CHF_CER <- left_join(CHFF, CER, by = c("Date")) %>%
  select(-c(CLong, CShort))
CHF_CER <- left_join(CHF_CER, VIXCLS.DF, by = c("Date"))
CHF_CER <- left_join(CHF_CER, EVZCLS.DF, by = c("Date"))
CHF_CER <- left_join(CHF_CER, SSMI.DF, by = c("Date"))
CHF_CER <- left_join(CHF_CER, GSPC.DF, by = c("Date"))
CHF_CER <- left_join(CHF_CER, N100.DF, by = c("Date"))
CHF_CER <- left_join(CHF_CER, FTSE.DF, by = c("Date"))
CHF_CER <- left_join(CHF_CER, N225.DF, by = c("Date"))

CHF_CER$IRDUSDSPOT <- CHF_CER$SPOTIRCHF - CHF_CER$SPOTIRUSD
CHF_CER$IRDEURSPOT <- CHF_CER$SPOTIRCHF - CHF_CER$SPOTIREUR
CHF_CER$IRDGBPSPOT <- CHF_CER$SPOTIRCHF - CHF_CER$SPOTIRGBP
CHF_CER$IRDJPYSPOT <- CHF_CER$SPOTIRCHF - CHF_CER$SPOTIRJPY

write.xlsx(CHF_CER, file = "C:/Papier-Guillaume/LATEST DATA AND ESTIMATIONS/CTF/Final version/NEW VERSION/CHF_CER.xlsx", 
           append = F, row.names = F)

gCER <- 
  CHF_CER %>%
  subset(Date >= "2014-12-23" & Date <="2020-09-24") %>%
  ggplot(aes(x=Date)) +
  scale_x_date(date_labels = "%b-%y", date_breaks = "9 months", expand = c(0, 0)) + 
  geom_line(aes(y=CERUSD, color="red")) +
  geom_line(aes(y=CEREUR, color="orange")) +
  geom_line(aes(y=CERJPY2, color="green3")) +
  geom_line(aes(y=CERGBP, color="blue")) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.01)) +
  scale_colour_manual("", values = c("black", "red", "orange", "green3", "blue"),
                      breaks = c("black", "red", "orange", "green3", "blue"),
                      labels = c((expression(paste(italic("CT "), "(LHS)"))),"USD (RHS)","EUR (RHS)","JPY (RHS)","GBP (RHS)")) + 
  theme_light() + 
  guides(col = guide_legend(ncol = 6)) +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "bottom", legend.direction = "horizontal",
        legend.background = element_blank(),
        panel.grid.minor = element_blank(),
        axis.line.y.left = element_line(size = 1),
        axis.title.x = element_blank(),
        legend.text = element_text(size = 7))

# USING 65, "HOLD FOR A QUARTER" 

CER <- list(THREEMIR.CHF, THREEMIR.USD, THREEMIR.EUR, THREEMIR.JPY, THREEMIR.GBP,
            USDCHF.DF, EURCHF.DF, CHFJPY.DF, GBPCHF.DF, JPYCHF.DF) %>%
  Reduce(function(dtf1, dtf2) left_join(dtf1, dtf2, by = "Date"), .)

CER <- CER %>% 
  mutate(USDCHF65 = lead(USDCHF, n = 65),
         EURCHF65 = lead(EURCHF, n = 65),
         CHFJPY65 = lead(CHFJPY, n = 65),
         GBPCHF65 = lead(GBPCHF, n = 65),
         JPYCHF65 = lead(JPYCHF, n = 65))

CER <- CER %>% 
  mutate(CERUSD = 0.25*(THREEMIRUSD - THREEMIRCHF) + (USDCHF65 - USDCHF),
         CEREUR = 0.25*(THREEMIREUR - THREEMIRCHF) + (EURCHF65 - EURCHF),
         CERJPY = 0.25*(THREEMIRJPY - THREEMIRCHF) + (CHFJPY65 - CHFJPY),
         CERGBP = 0.25*(THREEMIRGBP - THREEMIRCHF) + (GBPCHF65 - GBPCHF),
         CERJPY2 = 0.25*(THREEMIRJPY - THREEMIRCHF) + (JPYCHF65 - JPYCHF)) #%>%
#subset(Date >= "2014-12-23" & Date <="2020-09-24")

CHF_CER <- left_join(CHFF, CER, by = c("Date")) %>%
  select(-c(CLong, CShort))
CHF_CER <- left_join(CHF_CER, VIXCLS.DF, by = c("Date"))
CHF_CER <- left_join(CHF_CER, EVZCLS.DF, by = c("Date"))
CHF_CER <- left_join(CHF_CER, SSMI.DF, by = c("Date"))
CHF_CER <- left_join(CHF_CER, GSPC.DF, by = c("Date"))
CHF_CER <- left_join(CHF_CER, N100.DF, by = c("Date"))
CHF_CER <- left_join(CHF_CER, FTSE.DF, by = c("Date"))
CHF_CER <- left_join(CHF_CER, N225.DF, by = c("Date"))

CHF_CER$IRDUSDSPOT <- CHF_CER$SPOTIRCHF - CHF_CER$SPOTIRUSD
CHF_CER$IRDEURSPOT <- CHF_CER$SPOTIRCHF - CHF_CER$SPOTIREUR
CHF_CER$IRDGBPSPOT <- CHF_CER$SPOTIRCHF - CHF_CER$SPOTIRGBP
CHF_CER$IRDJPYSPOT <- CHF_CER$SPOTIRCHF - CHF_CER$SPOTIRJPY

write.xlsx(CHF_CER, file = "C:/Papier-Guillaume/LATEST DATA AND ESTIMATIONS/CTF/Final version/NEW VERSION/CHF_CER.xlsx", 
           append = F, row.names = F)

gCER <- 
  CER %>%
  subset(Date >= "2014-12-23" & Date <="2020-09-24") %>%
  ggplot(aes(x=Date)) +
  scale_x_date(date_labels = "%b-%y", date_breaks = "9 months", expand = c(0, 0)) + 
  geom_line(aes(y=CERUSD, color="red")) +
  geom_line(aes(y=CEREUR, color="orange")) +
  geom_line(aes(y=CERJPY2, color="green3")) +
  geom_line(aes(y=CERGBP, color="blue")) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.01)) +
  scale_colour_manual("", values = c("black", "red", "orange", "green3", "blue"),
                      breaks = c("black", "red", "orange", "green3", "blue"),
                      labels = c((expression(paste(italic("CT "), "(LHS)"))),"USD (RHS)","EUR (RHS)","JPY (RHS)","GBP (RHS)")) + 
  theme_light() + 
  guides(col = guide_legend(ncol = 6)) +
  theme(text = element_text(family = "LM Roman 10"),
        legend.position = "bottom", legend.direction = "horizontal",
        legend.background = element_blank(),
        panel.grid.minor = element_blank(),
        axis.line.y.left = element_line(size = 1),
        axis.title.x = element_blank(),
        legend.text = element_text(size = 7))
