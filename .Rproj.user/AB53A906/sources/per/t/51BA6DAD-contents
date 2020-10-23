# STABILITY

library(dplyr)
library(readxl)
library(ggplot2)
library(extrafont)
loadfonts()

# USD

STAB_USD <- read_excel("STATA/NEW ER (LOG)/STABILITY.xlsx", sheet = "USD", col_names = F)

STAB_USD <- STAB_USD[4:15,c(2, 4)] %>%
  mutate_if(is.character, as.numeric)

colnames(STAB_USD) <- c("Real_USD", "Imaginary_USD")

STAB_USD[is.na(STAB_USD)] <- 0

# EUR

STAB_EUR <- read_excel("STATA/NEW ER (LOG)/STABILITY.xlsx", sheet = "EUR", col_names = F)

STAB_EUR <- STAB_EUR[4:15,c(2, 4)] %>%
  mutate_if(is.character, as.numeric)

colnames(STAB_EUR) <- c("Real_EUR", "Imaginary_EUR")

STAB_EUR[is.na(STAB_EUR)] <- 0

# JPY

STAB_JPY <- read_excel("STATA/NEW ER (LOG)/STABILITY.xlsx", sheet = "JPY", col_names = F)

STAB_JPY <- STAB_JPY[4:15,c(2, 4)] %>%
  mutate_if(is.character, as.numeric)

colnames(STAB_JPY) <- c("Real_JPY", "Imaginary_JPY")

STAB_JPY[is.na(STAB_JPY)] <- 0

# GBP

STAB_GBP <- read_excel("STATA/NEW ER (LOG)/STABILITY.xlsx", sheet = "GBP", col_names = F)

STAB_GBP <- STAB_GBP[4:9,c(2, 4)] %>%
  mutate_if(is.character, as.numeric)

colnames(STAB_GBP) <- c("Real_GBP", "Imaginary_GBP")

STAB_GBP[is.na(STAB_GBP)] <- 0

# PLOT THEM TOGETHER

STAB <- cbind(STAB_USD, STAB_EUR, STAB_JPY, STAB_GBP)

gSTAB <- ggplot(data = STAB) +
  geom_point(aes(x = Real_USD, y = Imaginary_USD, color = "red"), size = 2) +
  geom_point(aes(x = Real_EUR, y = Imaginary_EUR, color = "orange"), size = 2) +
  geom_point(aes(x = Real_JPY, y = Imaginary_JPY, color = "green3"), size = 2) +
  geom_point(aes(x = Real_GBP, y = Imaginary_GBP, color = "blue"), size = 2) +
  coord_fixed(ratio = 1) +
  annotate("path", x = cos(seq(0, 2 * pi, length.out = 100)), y = sin(seq(0, 2 * pi, length.out = 100))) +
  geom_vline(xintercept = 0, color = "grey60") + 
  geom_hline(yintercept = 0, color = "grey60") +
  scale_colour_manual("", values = c("red", "orange", "green3", "blue"),
                      breaks = c("red", "orange", "green3", "blue"),
                      labels = c("USD", "EUR", "JPY", "GBP")) + 
  theme_light() +
  theme(text = element_text(family = "LM Roman 10", size = 12),
        legend.position = "bottom",
        plot.title = element_text(hjust = 0.5, size = 12),
        panel.grid.minor = element_blank()) +
  ylab("Imaginary") +
  xlab("Real")

ggsave(filename = "gSTAB.png", gSTAB,
       width = 10, height = 5, dpi = 600, units = "in", device='png')
