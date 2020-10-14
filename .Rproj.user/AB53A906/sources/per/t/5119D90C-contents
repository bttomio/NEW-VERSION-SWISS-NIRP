library(dplyr)
library(readxl)

#### UNIT ROOTS ####

# LEVELS ####

URT <- read_excel("STATA/NEW ER (LOG)/results.xlsx", sheet = "CLEMIO")

URT_0 <- URT[0:2, 0:7] # CHF
URT_0 <- URT_0[c(2,1), c(3, 5, 6)]
URT_0 <- URT_0 %>% 
  mutate_if(is.character, as.numeric) %>%
  mutate_if(is.numeric, ~round(., 4))
var_URT_0 <- c("$CT$", "$VIX$", "$SM$")
URT_0 <- rbind(var_URT_0, URT_0)
colnames(URT_0) <- NULL
URT_0 <- t(URT_0) %>%
  data.frame()

URT_1 <- URT[0:2, 0:7] # USD
URT_1 <- URT_1[c(2,1), c(2, 4, 7)]
URT_1 <- URT_1 %>% 
  mutate_if(is.character, as.numeric) %>%
  mutate_if(is.numeric, ~round(., 4))
var_URT_1 <- c("$ER\\textsubscript{USD}$", "$IRD\\textsubscript{USD}$", "$FSM\\textsubscript{USD}$")
URT_1 <- rbind(var_URT_1, URT_1)
colnames(URT_1) <- NULL
URT_1 <- t(URT_1) %>%
  data.frame()

URT_2 <- URT[10:11, 0:7] # EUR
URT_2 <- URT_2[c(2,1), c(2, 4, 7)]
URT_2 <- URT_2 %>% 
  mutate_if(is.character, as.numeric) %>%
  mutate_if(is.numeric, ~round(., 4))
var_URT_2 <- c("$ER\\textsubscript{EUR}$", "$IRD\\textsubscript{EUR}$", "$FSM\\textsubscript{EUR}$")
URT_2 <- rbind(var_URT_2, URT_2)
colnames(URT_2) <- NULL
URT_2 <- t(URT_2) %>%
  data.frame()

URT_3 <- URT[19:20, 0:7] # JPY
URT_3 <- URT_3[c(2,1), c(2, 4, 7)]
URT_3 <- URT_3 %>% 
  mutate_if(is.character, as.numeric) %>%
  mutate_if(is.numeric, ~round(., 4))
var_URT_3 <- c("$ER\\textsubscript{JPY}$", "$IRD\\textsubscript{JPY}$", "$FSM\\textsubscript{JPY}$")
URT_3 <- rbind(var_URT_3, URT_3)
colnames(URT_3) <- NULL
URT_3 <- t(URT_3) %>%
  data.frame()

URT_4 <- URT[28:29, 0:7] # GBP
URT_4 <- URT_4[c(2,1), c(2, 4, 7)]
URT_4 <- URT_4 %>% 
  mutate_if(is.character, as.numeric) %>%
  mutate_if(is.numeric, ~round(., 4))
var_URT_4 <- c("$ER\\textsubscript{GBP}$", "$IRD\\textsubscript{GBP}$", "$FSM\\textsubscript{GBP}$")
URT_4 <- rbind(var_URT_4, URT_4)
colnames(URT_4) <- NULL
URT_4 <- t(URT_4) %>%
  data.frame()

list_of_dataframes <- list(URT_0, URT_1, URT_2, URT_3, URT_4)

URT_tab <- bind_rows(list_of_dataframes, .id = "column_label")

# FIRST-DIFFERENCES ####

URT_FD <- read_excel("STATA/NEW ER (LOG)/results.xlsx", sheet = "CLEMIO-FD")

URT_FD_0 <- URT_FD[0:2, 0:7] # CHF
URT_FD_0 <- URT_FD_0[c(2,1), c(3, 5, 6)]
URT_FD_0 <- URT_FD_0 %>% 
  mutate_if(is.character, as.numeric) %>%
  mutate_if(is.numeric, ~round(., 4))
var_URT_FD_0 <- c("$CT$", "$VIX$", "$SM$")
URT_FD_0 <- rbind(var_URT_FD_0, URT_FD_0)
colnames(URT_FD_0) <- NULL
URT_FD_0 <- t(URT_FD_0) %>%
  data.frame()

URT_FD_1 <- URT_FD[0:2, 0:7] # USD
URT_FD_1 <- URT_FD_1[c(2,1), c(2, 4, 7)]
URT_FD_1 <- URT_FD_1 %>% 
  mutate_if(is.character, as.numeric) %>%
  mutate_if(is.numeric, ~round(., 4))
var_URT_FD_1 <- c("$ER\\textsubscript{USD}$", "$IRD\\textsubscript{USD}$", "$FSM\\textsubscript{USD}$")
URT_FD_1 <- rbind(var_URT_FD_1, URT_FD_1)
colnames(URT_FD_1) <- NULL
URT_FD_1 <- t(URT_FD_1) %>%
  data.frame()

URT_FD_2 <- URT_FD[10:11, 0:7] # EUR
URT_FD_2 <- URT_FD_2[c(2,1), c(2, 4, 7)]
URT_FD_2 <- URT_FD_2 %>% 
  mutate_if(is.character, as.numeric) %>%
  mutate_if(is.numeric, ~round(., 4))
var_URT_FD_2 <- c("$ER\\textsubscript{EUR}$", "$IRD\\textsubscript{EUR}$", "$FSM\\textsubscript{EUR}$")
URT_FD_2 <- rbind(var_URT_FD_2, URT_FD_2)
colnames(URT_FD_2) <- NULL
URT_FD_2 <- t(URT_FD_2) %>%
  data.frame()

URT_FD_3 <- URT_FD[19:20, 0:7] # JPY
URT_FD_3 <- URT_FD_3[c(2,1), c(2, 4, 7)]
URT_FD_3 <- URT_FD_3 %>% 
  mutate_if(is.character, as.numeric) %>%
  mutate_if(is.numeric, ~round(., 4))
var_URT_FD_3 <- c("$ER\\textsubscript{JPY}$", "$IRD\\textsubscript{JPY}$", "$FSM\\textsubscript{JPY}$")
URT_FD_3 <- rbind(var_URT_FD_3, URT_FD_3)
colnames(URT_FD_3) <- NULL
URT_FD_3 <- t(URT_FD_3) %>%
  data.frame()

URT_FD_4 <- URT_FD[28:29, 0:7] # GBP
URT_FD_4 <- URT_FD_4[c(2,1), c(2, 4, 7)]
URT_FD_4 <- URT_FD_4 %>% 
  mutate_if(is.character, as.numeric) %>%
  mutate_if(is.numeric, ~round(., 4))
var_URT_FD_4 <- c("$ER\\textsubscript{GBP}$", "$IRD\\textsubscript{GBP}$", "$FSM\\textsubscript{GBP}$")
URT_FD_4 <- rbind(var_URT_FD_4, URT_FD_4)
colnames(URT_FD_4) <- NULL
URT_FD_4 <- t(URT_FD_4) %>%
  data.frame()

list_of_dataframes <- list(URT_FD_0, URT_FD_1, URT_FD_2, URT_FD_3, URT_FD_4)

URT_FD_tab <- bind_rows(list_of_dataframes, .id = "column_label")

# FINAL TABLE ####

URT_final_tab <- left_join(URT_tab, URT_FD_tab, by = "X1", all = T) %>%
  select(-c("column_label.x", "column_label.y"))

URT_id <- c("I(1)", "I(0)", "I(1)", "I(0)", "I(1)", "I(1)", "I(1)", "I(1)", "I(1)", "I(1)", "I(0)", "I(1)", "I(0)", "I(0)", "I(1)")

URT_FD_tab <- cbind(URT_final_tab, URT_id)

colnames(URT_FD_tab) <- c(" ", "$(\\rho - 1)$", "t-stat", "$(\\rho - 1)$", "t-stat", "I($d$)")

dput(URT_FD_tab, control = c("keepNA", "keepInteger", "showAttributes"))