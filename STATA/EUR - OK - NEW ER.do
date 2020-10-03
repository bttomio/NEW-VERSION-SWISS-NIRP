****************************************************
*NI - WITHOUT ZLBEUR/EURPEG/NOEURPEG
****************************************************

* EUR

*LEVELS*
*TODA-YAMAMOTO APPROACH*
***************
*************NI
***************
*IRDEURSPOT LCTR EURCHF SMEUR SM: I(1)*****
*5% CLEMIO*
*12 LAGS MAX*

set more off

matrix A1 = (1, 0, 0, 0, 0, 0 \ ., 1, 0, 0, 0, 0 \ ., ., 1, 0, 0, 0 \ ., ., ., 1, 0, 0 \ ., ., ., ., 1, 0 \ ., ., ., ., ., 1)

matrix B1 = (., 0, 0, 0, 0, 0 \ 0, ., 0, 0, 0, 0 \ 0, 0, ., 0, 0, 0 \ 0, 0, 0, ., 0, 0 \ 0, 0, 0, 0, ., 0 \ 0, 0, 0, 0, 0, .)

* GENERATE LAGS

foreach i of varlist $levelvar {
   forvalues j=1/13 {
    gen `i'_`j'NI=l`j'.`i' if NI==1
  }
}
*FIRST STEP(L12, LR; L2, FPE, AIC, HQIC; L1, SBIC)

quietly: svar IRDEURSPOT VIX LCTR EURCHF SMEUR SM if NI==1, lags(1/12) small aeq(A1) beq(B1) lutstats

varsoc

varlmar, mlag(12)

** UNSTABLE

quietly: svar IRDEURSPOT VIX LCTR EURCHF SMEUR SM if NI==1, exog(LCTR_2NI EURCHF_2NI IRDEURSPOT_2NI SM_2NI SMEUR_2NI) lags(1) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** WORKS - SMALL AUTOCORRELATION PROBLEM

quietly: svar IRDEURSPOT VIX LCTR EURCHF SMEUR SM if NI==1, exog(LCTR_3NI EURCHF_3NI IRDEURSPOT_3NI SM_3NI SMEUR_3NI) lags(1/2) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDEURSPOT VIX LCTR EURCHF SMEUR SM if NI==1, exog(LCTR_4NI EURCHF_4NI IRDEURSPOT_4NI SM_4NI SMEUR_4NI) lags(1/3) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDEURSPOT VIX LCTR EURCHF SMEUR SM if NI==1, exog(LCTR_5NI EURCHF_5NI IRDEURSPOT_5NI SM_5NI SMEUR_5NI) lags(1/4) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDEURSPOT VIX LCTR EURCHF SMEUR SM if NI==1, exog(LCTR_6NI EURCHF_6NI IRDEURSPOT_6NI SM_6NI SMEUR_6NI) lags(1/5) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDEURSPOT VIX LCTR EURCHF SMEUR SM if NI==1, exog(LCTR_7NI EURCHF_7NI IRDEURSPOT_7NI SM_7NI SMEUR_7NI) lags(1/6) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDEURSPOT VIX LCTR EURCHF SMEUR SM if NI==1, exog(LCTR_8NI EURCHF_8NI IRDEURSPOT_8NI SM_8NI SMEUR_8NI) lags(1/7) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDEURSPOT VIX LCTR EURCHF SMEUR SM if NI==1, exog(LCTR_9NI EURCHF_9NI IRDEURSPOT_9NI SM_9NI SMEUR_9NI) lags(1/8) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDEURSPOT VIX LCTR EURCHF SMEUR SM if NI==1, exog(LCTR_10NI EURCHF_10NI IRDEURSPOT_10NI SM_10NI SMEUR_10NI) lags(1/9) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDEURSPOT VIX LCTR EURCHF SMEUR SM if NI==1, exog(LCTR_11NI EURCHF_11NI IRDEURSPOT_11NI SM_11NI SMEUR_11NI) lags(1/10) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

****************************************************
*NI - INCLUDING ZLBEUR
****************************************************

* EUR

*LEVELS*
*TODA-YAMAMOTO APPROACH*
***************
*************NI
***************
*IRDEURSPOT LCTR EURCHF SMEUR SM: I(1)*****
*5% CLEMIO*
*12 LAGS MAX*

set more off

matrix A1 = (1, 0, 0, 0, 0, 0 \ ., 1, 0, 0, 0, 0 \ ., ., 1, 0, 0, 0 \ ., ., ., 1, 0, 0 \ ., ., ., ., 1, 0 \ ., ., ., ., ., 1)

matrix B1 = (., 0, 0, 0, 0, 0 \ 0, ., 0, 0, 0, 0 \ 0, 0, ., 0, 0, 0 \ 0, 0, 0, ., 0, 0 \ 0, 0, 0, 0, ., 0 \ 0, 0, 0, 0, 0, .)

* GENERATE LAGS

foreach i of varlist $levelvar {
   forvalues j=1/13 {
    gen `i'_`j'NI=l`j'.`i' if NI==1
  }
}
*FIRST STEP(L12, LR; L2, FPE, AIC, HQIC; L1, SBIC)

quietly: svar IRDEURSPOT VIX LCTR EURCHF SMEUR SM if NI==1, exog(ZLBEUR EURPEG) lags(1/12) small aeq(A1) beq(B1) lutstats

varsoc

varlmar, mlag(12)

** UNSTABLE

quietly: svar IRDEURSPOT VIX LCTR EURCHF SMEUR SM if NI==1, exog(ZLBEUR LCTR_2NI EURCHF_2NI IRDEURSPOT_2NI SM_2NI SMEUR_2NI) lags(1) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** AUTOCORRELATION PROBLEM

quietly: svar IRDEURSPOT VIX LCTR EURCHF SMEUR SM if NI==1, exog(ZLBEUR LCTR_3NI EURCHF_3NI IRDEURSPOT_3NI SM_3NI SMEUR_3NI) lags(1/2) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDEURSPOT VIX LCTR EURCHF SMEUR SM if NI==1, exog(ZLBEUR LCTR_4NI EURCHF_4NI IRDEURSPOT_4NI SM_4NI SMEUR_4NI) lags(1/3) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDEURSPOT VIX LCTR EURCHF SMEUR SM if NI==1, exog(ZLBEUR LCTR_5NI EURCHF_5NI IRDEURSPOT_5NI SM_5NI SMEUR_5NI) lags(1/4) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDEURSPOT VIX LCTR EURCHF SMEUR SM if NI==1, exog(ZLBEUR LCTR_6NI EURCHF_6NI IRDEURSPOT_6NI SM_6NI SMEUR_6NI) lags(1/5) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDEURSPOT VIX LCTR EURCHF SMEUR SM if NI==1, exog(ZLBEUR LCTR_7NI EURCHF_7NI IRDEURSPOT_7NI SM_7NI SMEUR_7NI) lags(1/6) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDEURSPOT VIX LCTR EURCHF SMEUR SM if NI==1, exog(ZLBEUR LCTR_8NI EURCHF_8NI IRDEURSPOT_8NI SM_8NI SMEUR_8NI) lags(1/7) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDEURSPOT VIX LCTR EURCHF SMEUR SM if NI==1, exog(ZLBEUR LCTR_9NI EURCHF_9NI IRDEURSPOT_9NI SM_9NI SMEUR_9NI) lags(1/8) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDEURSPOT VIX LCTR EURCHF SMEUR SM if NI==1, exog(ZLBEUR LCTR_10NI EURCHF_10NI IRDEURSPOT_10NI SM_10NI SMEUR_10NI) lags(1/9) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDEURSPOT VIX LCTR EURCHF SMEUR SM if NI==1, exog(ZLBEUR LCTR_11NI EURCHF_11NI IRDEURSPOT_11NI SM_11NI SMEUR_11NI) lags(1/10) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

****************************************************
*NI - EURVIX AND SMEUR ARE I(0) AT 10% LEVEL - DOES NOT WORK!!!!
****************************************************

* EUR

*LEVELS*
*TODA-YAMAMOTO APPROACH*
***************
*************NI
***************
*IRDEURSPOT LCTR EURCHF SM: I(1)*****
*5% CLEMIO*
*12 LAGS MAX*

set more off

matrix A1 = (1, 0, 0, 0, 0, 0 \ ., 1, 0, 0, 0, 0 \ ., ., 1, 0, 0, 0 \ ., ., ., 1, 0, 0 \ ., ., ., ., 1, 0 \ ., ., ., ., ., 1)

matrix B1 = (., 0, 0, 0, 0, 0 \ 0, ., 0, 0, 0, 0 \ 0, 0, ., 0, 0, 0 \ 0, 0, 0, ., 0, 0 \ 0, 0, 0, 0, ., 0 \ 0, 0, 0, 0, 0, .)

* GENERATE LAGS

foreach i of varlist $levelvar {
   forvalues j=1/13 {
    gen `i'_`j'NI=l`j'.`i' if NI==1
  }
}
*FIRST STEP(L12, LR; L2, FPE, AIC, HQIC; L1, SBIC)

quietly: svar IRDEURSPOT EURVIX LCTR EURCHF SMEUR SM if NI==1, lags(1/12) small aeq(A1) beq(B1) lutstats

varsoc

varlmar, mlag(12)

** UNSTABLE

quietly: svar IRDEURSPOT VIX LCTR EURCHF SMEUR SM if NI==1, exog(ZLBEUR LCTR_2NI EURCHF_2NI IRDEURSPOT_2NI SM_2NI SMEUR_2NI) lags(1) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** AUTOCORRELATION PROBLEM

quietly: svar IRDEURSPOT VIX LCTR EURCHF SMEUR SM if NI==1, exog(ZLBEUR LCTR_3NI EURCHF_3NI IRDEURSPOT_3NI SM_3NI SMEUR_3NI) lags(1/2) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph
