if (!require("DBI")) install.packages("DBI")
if (!require("bigrquery")) install.packages("bigrquery")
library(DBI)

con <- dbConnect(
  bigrquery::bigquery(),
  project = "basedosdados",
  dataset = "br_basedosdados_diretorios_brasil",
  billing = "dev-racer-292720"
)

pib_per_capita = "SELECT 
    pib.id_municipio ,
    pop.ano, 
    pib.PIB / pop.populacao * 1000 as pib_per_capita
FROM `basedosdados.br_ibge_pib.municipios` as pib
INNER JOIN `basedosdados.br_ibge_populacao.municipios` as pop
ON pib.id_municipio = pop.id_municipio AND pib.ano = pop.ano
"

test <- dbGetQuery(con, pib_per_capita)
