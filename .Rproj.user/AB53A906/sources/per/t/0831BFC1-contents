# DESCRIPTIVE STATISTICS

library(dplyr)
library(readxl)

DESCSTAT <- read_excel("STATA/NEW ER (LOG)/results.xlsx", sheet = "DESC STATS")

DESCSTAT <- DESCSTAT[c(1, 3, 4, 5, 6, 9, 10), -1]
DESCSTAT <- DESCSTAT %>%
  t() %>%
  data.frame() %>% 
  mutate_if(is.character, as.numeric) %>%
  mutate_if(is.numeric, ~round(., 4))

Variables <- c("$CT$", "$SM$", "$VIX$", "$ER\\textsubscript{USD}$", "$IRD\\textsubscript{USD}$", "$FSM\\textsubscript{USD}$", 
               "$ER\\textsubscript{EUR}$", "$IRD\\textsubscript{EUR}$", "$FSM\\textsubscript{EUR}$", 
               "$ER\\textsubscript{JPY}$", "$IRD\\textsubscript{JPY}$", "$FSM\\textsubscript{JPY}$", 
               "$ER\\textsubscript{GBP}$", "$IRD\\textsubscript{GBP}$", "$FSM\\textsubscript{GBP}$")

DESCSTAT <- cbind(Variables, DESCSTAT)

colnames(DESCSTAT) <- c(" ", "Obs.", "Mean", "Std. Dev.","Variance" ,"Skewness", "Min.","Max.")

dput(DESCSTAT)
