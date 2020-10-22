# GRAPH FOR THE PAPER (FIGURE 1) ####

# DATA

G1 <- dplyr::select(CHF, c(Date, CTR, SPOTIRCHF, SPOTIRUSD, SPOTIREUR, SPOTIRJPY, SPOTIRGBP))

G1$Date <- as.Date(G1$Date)

G1 <- subset(G1, Date >= "2014-12-23")

#library(tidyr)
library(dplyr)

#G1 <- G1 %>%
#  gather(key = "variable", value = "value", -Date)

#names(G1)[names(G1) == "NP"] <- "CT"

library(ggplot2)
library(cowplot)

gct <- ggplot(data=G1, aes(x=Date)) +
  geom_line(aes(y = CT, color = "black"), size = 1) +
  scale_x_date(date_labels = "%b-%y", date_breaks = "9 months", expand = c(0, 0)) + 
  geom_line(aes(y=SPOTIRCHF*4, color="green3")) + 
  geom_line(aes(y=SPOTIRUSD*4, color="blue")) +
  geom_line(aes(y=SPOTIREUR*4, color="red")) +
  geom_line(aes(y=SPOTIRJPY*4, color="yellow2")) +
  geom_line(aes(y=SPOTIRGBP*4, color="orange")) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.01), 
                     breaks=c(-3.00, 0, 1, 3, 6, 9), "Carry trade ratio (Short/Long)",
                     sec.axis = sec_axis(~./4, name = "Spot Next London Interbank Offered Rate (LIBOR)", breaks = seq(-0.75, 2.75, 0.75),
                                         labels = scales::number_format(accuracy = 0.01))) +
  scale_colour_manual("", values = c("black", "green3", "blue", "red", "yellow2", "orange"),
                      breaks = c("black", "green3", "blue", "red", "yellow2", "orange"),
                      labels = c((expression(paste(italic("CT "), "(LHS)"))),"CHF (RHS)","USD (RHS)","EUR (RHS)","JPY (RHS)","GBP (RHS)")) + 
  theme_light() + 
  guides(col = guide_legend(ncol = 6)) +
  theme(text = element_text(family = "CM Roman"),
        legend.position = "bottom", legend.direction = "horizontal",
        legend.background = element_blank(),
        panel.grid.minor = element_blank(),
        axis.line.y.left = element_line(size = 1),
        axis.title.x = element_blank(),
        legend.text = element_text(size = 7))
rect <- data.frame(xmin=as.Date(c("2014-12-23")), xmax=as.Date(c("2020-09-15")), ymin=0, ymax=1)

library(lubridate)   
ex <- interval(ymd("2014-12-23"), ymd("2020-09-15"))
mid_ex <- ex@start + as.duration(ex)/2 # FIND MEAN OF DATE INTERVAL

gct <- gct + geom_rect(data=rect, aes(xmin=xmin, xmax=xmax, ymin=ymin, ymax=ymax),
                       color="black",
                       fill="black",
                       alpha=0.1,
                       inherit.aes = FALSE) + 
  annotate(geom="text", x=as.Date("2017-11-03"), y=0.5, 
           label="Short < Long", color = "black", size = 3, family = "CM Roman") +
  annotate(geom="text", x=as.Date("2017-11-03"), y=11, 
           label="Short > Long", color = "black", size = 3, family = "CM Roman")

ggsave(filename = "Figure 1.png", gct,
       width = 10, height = 5, dpi = 600, units = "in", device='png')

# BLUE (NEEDS UPDATE) ####

scaleFUN <- function(x) sprintf("%.2f", x) # SET AXIS TO 2 DECIMALS

gct2 <- ggplot(data=G1, aes(x=Date)) +
  geom_line(aes(y = CTR, color = "blue")) +
  scale_x_date(date_labels = "%b-%y", date_breaks = "9 months", expand = c(0, 0)) + 
  geom_line(aes(y=SPOTIRCHF*4, color="green")) + 
  geom_line(aes(y=SPOTIRUSD*4, color="black")) +
  geom_line(aes(y=SPOTIRGBP*4, color="red")) +
  geom_line(aes(y=SPOTIREUR*4, color="yellow2")) +
  geom_line(aes(y=SPOTIRJPY*4, color="orange")) +
  scale_y_continuous(labels = scaleFUN, breaks=c(-3.00, 0, 1, 3, 6, 9), "Carry trade ratio (Short/Long)",
                     sec.axis = sec_axis(~./4, name = " Spot Next London Interbank Offered Rate (LIBOR)", breaks = seq(-0.75, 2.75, 0.75))) +
  scale_colour_manual("", values = c("blue", "green", "black", "red", "yellow2", "orange"),
                      breaks = c("blue", "green", "black", "red", "yellow2", "orange"),
                      labels = c(
                        (expression(paste(italic("CTR "), "(LHS)"))),
                        (expression(paste(italic("CHF "), "(RHS)"))),
                        (expression(paste(italic("USD "), "(RHS)"))),
                        (expression(paste(italic("GBP "), "(RHS)"))),
                        (expression(paste(italic("EUR "), "(RHS)"))),
                        (expression(paste(italic("JPY "), "(RHS)"))))) + 
  theme_light() + 
  guides(col = guide_legend(ncol = 6)) +
  theme(legend.position = "bottom", legend.direction = "horizontal",
        legend.background = element_blank(),
        legend.margin = margin(t = 0, unit='cm'),
        panel.grid.minor = element_blank(),
        axis.text.y.left = element_text(colour = "blue"),
        axis.line.y.left = element_line(colour = "blue"),
        axis.title.x = element_blank(),
        legend.text = element_text(size = 7))
rect <- data.frame(xmin=as.Date(c("2014-12-23")), xmax=as.Date(c("2020-09-15")), ymin=0, ymax=1)

library(lubridate)   
ex <- interval(ymd("2014-12-23"), ymd("2020-09-15"))
mid_ex <- ex@start + as.duration(ex)/2 # FIND MEAN OF DATE INTERVAL

gct2 <- gct2 + geom_rect(data=rect, aes(xmin=xmin, xmax=xmax, ymin=ymin, ymax=ymax),
                       color="blue",
                       fill="blue",
                       alpha=0.1,
                       inherit.aes = FALSE) + 
  annotate(geom="text", x=as.Date("2017-11-03"), y=0.5, 
           label="Short < Long", color = "blue", size = 3) +
  annotate(geom="text", x=as.Date("2017-11-03"), y=11, 
           label="Short > Long", color = "blue", size = 3)

ggsave(filename = "Figure 1 - Blue.png", gct2,
       width = 10, height = 5, dpi = 600, units = "in", device='png')

# GRAPH OF ALL VARIABLES USED IN THE PAPER ####

# LCTR

G_LCTR <- dplyr::select(CHF, c(Date, LCTR)) %>%
  subset(Date >= "2014-12-23")

P_LCTR <- ggplot(data=G_LCTR, aes(x=Date)) +
  geom_line(aes(y = LCTR), color = "black") +
  scale_x_date(date_labels = "%b-%y", date_breaks = "9 months", expand = c(0, 0)) + 
  theme_light() + 
  guides(col = guide_legend(ncol = 6)) +
  theme(legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 9, face = "bold")) +
  ggtitle(expression(paste("Carry trade (", italic("CT"), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.01))

# LSM

G_LSM <- dplyr::select(CHF, c(Date, SM)) %>%
  subset(Date >= "2014-12-23")

P_LSM <- ggplot(data=G_LSM, aes(x=Date)) +
  geom_line(aes(y = log(SM)), color = "black") +
  scale_x_date(date_labels = "%b-%y", date_breaks = "9 months", expand = c(0, 0)) + 
  theme_light() + 
  guides(col = guide_legend(ncol = 6)) +
  theme(legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 9, face = "bold")) +
  ggtitle(expression(paste("Swiss stock market (", italic("SM"), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.01))

# LVIX

G_LVIX <- dplyr::select(CHF, c(Date, VIX)) %>%
  subset(Date >= "2014-12-23")

P_LVIX <- ggplot(data=G_LVIX, aes(x=Date)) +
  geom_line(aes(y = log(VIX)), color = "black") +
  scale_x_date(date_labels = "%b-%y", date_breaks = "9 months", expand = c(0, 0)) + 
  theme_light() + 
  guides(col = guide_legend(ncol = 6)) +
  theme(legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 9, face = "bold")) +
  ggtitle(expression(paste("Market sentiment (", italic("VIX"), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.01))

# IRDUSDSPOT

G_IRDUSDSPOT <- dplyr::select(CHF, c(Date, IRDUSDSPOT)) %>%
  subset(Date >= "2014-12-23")

P_IRDUSDSPOT <- ggplot(data=G_IRDUSDSPOT, aes(x=Date)) +
  geom_line(aes(y = IRDUSDSPOT), color = "black") +
  scale_x_date(date_labels = "%b-%y", date_breaks = "9 months", expand = c(0, 0)) + 
  theme_light() + 
  guides(col = guide_legend(ncol = 6)) +
  theme(legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 9, face = "bold")) +
  ggtitle(expression(paste("Interest rate differential, USD (", italic("IRD"[USD]), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.01))

# LUSDCHF

G_LUSDCHF <- dplyr::select(CHF, c(Date, USDCHF)) %>%
  subset(Date >= "2014-12-23")

P_LUSDCHF <- ggplot(data=G_LUSDCHF, aes(x=Date)) +
  geom_line(aes(y = log(USDCHF)), color = "black") +
  scale_x_date(date_labels = "%b-%y", date_breaks = "9 months", expand = c(0, 0)) + 
  theme_light() + 
  guides(col = guide_legend(ncol = 6)) +
  theme(legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 9, face = "bold")) +
  ggtitle(expression(paste("Nominal exchange rate, USDCHF (", italic("ER"[USD]), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.01))

# LSMUSD

G_LSMUSD <- dplyr::select(CHF, c(Date, SMUSD)) %>%
  subset(Date >= "2014-12-23")

P_LSMUSD <- ggplot(data=G_LSMUSD, aes(x=Date)) +
  geom_line(aes(y = log(SMUSD)), color = "black") +
  scale_x_date(date_labels = "%b-%y", date_breaks = "9 months", expand = c(0, 0)) + 
  theme_light() + 
  guides(col = guide_legend(ncol = 6)) +
  theme(legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 9, face = "bold")) +
  ggtitle(expression(paste("Foreign stock market, S&P 500 (", italic("FSM"[USD]), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.01))

# IRDEURSPOT

G_IRDEURSPOT <- dplyr::select(CHF, c(Date, IRDEURSPOT)) %>%
  subset(Date >= "2014-12-23")

P_IRDEURSPOT <- ggplot(data=G_IRDEURSPOT, aes(x=Date)) +
  geom_line(aes(y = IRDEURSPOT), color = "black") +
  scale_x_date(date_labels = "%b-%y", date_breaks = "9 months", expand = c(0, 0)) + 
  theme_light() + 
  guides(col = guide_legend(ncol = 6)) +
  theme(legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 9, face = "bold")) +
  ggtitle(expression(paste("Interest rate differential, EUR (", italic("IRD"[EUR]), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.01))

# LEURCHF

G_LEURCHF <- dplyr::select(CHF, c(Date, EURCHF)) %>%
  subset(Date >= "2014-12-23")

P_LEURCHF <- ggplot(data=G_LEURCHF, aes(x=Date)) +
  geom_line(aes(y = log(EURCHF)), color = "black") +
  scale_x_date(date_labels = "%b-%y", date_breaks = "9 months", expand = c(0, 0)) + 
  theme_light() + 
  guides(col = guide_legend(ncol = 6)) +
  theme(legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 9, face = "bold")) +
  ggtitle(expression(paste("Nominal exchange rate, EURCHF (", italic("ER"[EUR]), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.01))

# LSMEUR

G_LSMEUR <- dplyr::select(CHF, c(Date, SMEUR)) %>%
  subset(Date >= "2014-12-23")

P_LSMEUR <- ggplot(data=G_LSMEUR, aes(x=Date)) +
  geom_line(aes(y = log(SMEUR)), color = "black") +
  scale_x_date(date_labels = "%b-%y", date_breaks = "9 months", expand = c(0, 0)) + 
  theme_light() + 
  guides(col = guide_legend(ncol = 6)) +
  theme(legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 9, face = "bold")) +
  ggtitle(expression(paste("Foreign stock market, EURONEXT 100 (", italic("FSM"[EUR]), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.01))

# IRDJPYSPOT

G_IRDJPYSPOT <- dplyr::select(CHF, c(Date, IRDJPYSPOT)) %>%
  subset(Date >= "2014-12-23")

P_IRDJPYSPOT <- ggplot(data=G_IRDJPYSPOT, aes(x=Date)) +
  geom_line(aes(y = IRDJPYSPOT), color = "black") +
  scale_x_date(date_labels = "%b-%y", date_breaks = "9 months", expand = c(0, 0)) + 
  theme_light() + 
  guides(col = guide_legend(ncol = 6)) +
  theme(legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 9, face = "bold")) +
  ggtitle(expression(paste("Interest rate differential, JPY (", italic("IRD"[JPY]), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.01))

# LJPYCHF

G_LJPYCHF <- dplyr::select(CHF, c(Date, JPYCHF)) %>%
  subset(Date >= "2014-12-23")

P_LJPYCHF <- ggplot(data=G_LJPYCHF, aes(x=Date)) +
  geom_line(aes(y = log(JPYCHF)), color = "black") +
  scale_x_date(date_labels = "%b-%y", date_breaks = "9 months", expand = c(0, 0)) + 
  theme_light() + 
  guides(col = guide_legend(ncol = 6)) +
  theme(legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 9, face = "bold")) +
  ggtitle(expression(paste("Nominal exchange rate, CHFJPY (", italic("ER"[JPY]), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.01))

# LSMJPY

G_LSMJPY <- dplyr::select(CHF, c(Date, SMJPY)) %>%
  subset(Date >= "2014-12-23")

P_LSMJPY <- ggplot(data=G_LSMJPY, aes(x=Date)) +
  geom_line(aes(y = log(SMJPY)), color = "black") +
  scale_x_date(date_labels = "%b-%y", date_breaks = "9 months", expand = c(0, 0)) + 
  theme_light() + 
  guides(col = guide_legend(ncol = 6)) +
  theme(legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 9, face = "bold")) +
  ggtitle(expression(paste("Foreign stock market, Nikkei 225 (", italic("FSM"[JPY]), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.01))

# IRDGBPSPOT

G_IRDGBPSPOT <- dplyr::select(CHF, c(Date, IRDGBPSPOT)) %>%
  subset(Date >= "2014-12-23")

P_IRDGBPSPOT <- ggplot(data=G_IRDGBPSPOT, aes(x=Date)) +
  geom_line(aes(y = IRDGBPSPOT), color = "black") +
  scale_x_date(date_labels = "%b-%y", date_breaks = "9 months", expand = c(0, 0)) + 
  theme_light() + 
  guides(col = guide_legend(ncol = 6)) +
  theme(legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 9, face = "bold")) +
  ggtitle(expression(paste("Interest rate differential, GBP (", italic("IRD"[GBP]), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.01))

# LGBPCHF

G_LGBPCHF <- dplyr::select(CHF, c(Date, GBPCHF)) %>%
  subset(Date >= "2014-12-23")

P_LGBPCHF <- ggplot(data=G_LGBPCHF, aes(x=Date)) +
  geom_line(aes(y = log(GBPCHF)), color = "black") +
  scale_x_date(date_labels = "%b-%y", date_breaks = "9 months", expand = c(0, 0)) + 
  theme_light() + 
  guides(col = guide_legend(ncol = 6)) +
  theme(legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 9, face = "bold")) +
  ggtitle(expression(paste("Nominal exchange rate, GBPCHF (", italic("ER"[GBP]), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.01))

# LSMGBP

G_LSMGBP <- dplyr::select(CHF, c(Date, SMGBP)) %>%
  subset(Date >= "2014-12-23")

P_LSMGBP <- ggplot(data=G_LSMGBP, aes(x=Date)) +
  geom_line(aes(y = log(SMGBP)), color = "black") +
  scale_x_date(date_labels = "%b-%y", date_breaks = "9 months", expand = c(0, 0)) + 
  theme_light() + 
  guides(col = guide_legend(ncol = 6)) +
  theme(legend.position = "none",
        panel.grid = element_blank(),
        axis.title = element_blank(),
        plot.title = element_text(hjust = 0.5, size = 9, face = "bold")) +
  ggtitle(expression(paste("Foreign stock market, FTSE 100 (", italic("FSM"[GBP]), ")"))) +
  scale_y_continuous(labels = scales::number_format(accuracy = 0.01))

# MERGE THEM ALL ####

PLOTALL1 <- plot_grid(P_LCTR, P_LVIX, P_LSM, ncol = 3, align = "hv")
PLOTALL2 <- plot_grid(P_IRDUSDSPOT, P_LUSDCHF, P_LSMUSD, ncol = 3, align = "hv")
PLOTALL3 <- plot_grid(P_IRDEURSPOT, P_LEURCHF, P_LSMEUR, ncol = 3, align = "hv")
PLOTALL4 <- plot_grid(P_IRDJPYSPOT, P_LJPYCHF, P_LSMJPY, ncol = 3, align = "hv")
PLOTALL5 <- plot_grid(P_IRDGBPSPOT, P_LGBPCHF, P_LSMGBP, ncol = 3, align = "hv")
PLOTALL <- plot_grid(PLOTALL1, PLOTALL2, PLOTALL3, PLOTALL4, PLOTALL5, ncol = 1)
print(PLOTALL)
ggsave(filename = "PLOTALL.png", PLOTALL,
       width = 12, height = 7, dpi = 600, units = "in", device='png')

ggsave(filename = "PLOTALL-larger.png", PLOTALL,
       width = 12, height = 12, dpi = 600, units = "in", device='png')
