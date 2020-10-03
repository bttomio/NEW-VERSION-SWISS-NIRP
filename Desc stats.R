# DESCRIPTIVE STATISTICS

library(dplyr)
library(readxl)

DESCSTAT <- read_excel("STATA/NEW ER (LOG)/results.xlsx", sheet = "DESC STATS")

DESCSTAT <- DESCSTAT[c(1, 3, 4, 5, 6, 9, 10), -1]
DESCSTAT <- DESCSTAT %>%
  t() %>%
  data.frame() %>% 
  mutate_if(is.character, as.numeric) %>%
  mutate_if(is.numeric, ~round(., 2))

Variables <- c("LCTR", "LSM", "LVIX", "LUSDCHF", "IRDUSDSPOT", "LSMUSD", "LEURCHF", "IRDEURSPOT", "LSMEUR", "LGBPCHF",
               "IRDGBPSPOT", "LSMGBP", "LCHFJPY", "IRDJPYSPOT", "LSMJPY")

DESCSTAT <- cbind(Variables, DESCSTAT)

colnames(DESCSTAT) <- c(" ", "Obs.", "Mean", "Std. Dev.","Variance" ,"Skewness", "Min.","Max.")

dput(DESCSTAT)
