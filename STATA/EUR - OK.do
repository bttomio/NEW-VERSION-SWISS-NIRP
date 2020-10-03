****************************************************
*NI
****************************************************

* EUR

*LEVELS*
*TODA-YAMAMOTO APPROACH*
***************
*************NI
***************
*IRDEURSPOT LCTR ER SMEUR SM: I(1)*****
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

quietly: svar IRDEURSPOT VIX LCTR ER SMEUR SM if NI==1, exog(ZLBEUR) lags(1/12) small aeq(A1) beq(B1) lutstats

varsoc

varlmar, mlag(12)

** UNSTABLE

quietly: svar IRDEURSPOT VIX LCTR ER SMEUR SM if NI==1, exog(ZLBEUR LCTR_2NI ER_2NI IRDEURSPOT_2NI SM_2NI SMEUR_2NI) lags(1) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

*********************************** STABLE (BEST)

quietly: svar IRDEURSPOT VIX LCTR ER SMEUR SM if NI==1, exog(ZLBEUR LCTR_3NI ER_3NI IRDEURSPOT_3NI SM_3NI SMEUR_3NI) lags(1/2) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

* EUR

*LEVELS*
*TODA-YAMAMOTO APPROACH*
***************
*************NI
***************
*ALL: I(1)*****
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

quietly: svar IRDEURSPOT EURVIX LCTR ER SMEUR SM if NI==1, exog(ZLBEUR) lags(1/12) small aeq(A1) beq(B1) lutstats

varsoc

varlmar, mlag(12)

** UNSTABLE

quietly: svar IRDEURSPOT EURVIX LCTR ER SMEUR SM if NI==1, exog(ZLBEUR EURVIX_2NI LCTR_2NI ER_2NI IRDEURSPOT_2NI SM_2NI SMEUR_2NI) lags(1) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDEURSPOT EURVIX LCTR ER SMEUR SM if NI==1, exog(ZLBEUR EURVIX_3NI LCTR_3NI ER_3NI IRDEURSPOT_3NI SM_3NI SMEUR_3NI) lags(1/2) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDEURSPOT EURVIX LCTR ER SMEUR SM if NI==1, exog(ZLBEUR EURVIX_4NI LCTR_4NI ER_4NI IRDEURSPOT_4NI SM_4NI SMEUR_4NI) lags(1/3) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDEURSPOT EURVIX LCTR ER SMEUR SM if NI==1, exog(ZLBEUR EURVIX_5NI LCTR_5NI ER_5NI IRDEURSPOT_5NI SM_5NI SMEUR_5NI) lags(1/4) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDEURSPOT EURVIX LCTR ER SMEUR SM if NI==1, exog(ZLBEUR EURVIX_6NI LCTR_6NI ER_6NI IRDEURSPOT_6NI SM_6NI SMEUR_6NI) lags(1/5) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDEURSPOT EURVIX LCTR ER SMEUR SM if NI==1, exog(ZLBEUR EURVIX_7NI LCTR_7NI ER_7NI IRDEURSPOT_7NI SM_7NI SMEUR_7NI) lags(1/6) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

*********************************** STABLE (BEST)

quietly: svar IRDEURSPOT EURVIX LCTR ER SMEUR SM if NI==1, exog(ZLBEUR EURVIX_8NI LCTR_8NI ER_8NI IRDEURSPOT_8NI SM_8NI SMEUR_8NI) lags(1/7) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDEURSPOT EURVIX LCTR ER SMEUR SM if NI==1, exog(ZLBEUR EURVIX_9NI LCTR_9NI ER_9NI IRDEURSPOT_9NI SM_9NI SMEUR_9NI) lags(1/8) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDEURSPOT EURVIX LCTR ER SMEUR SM if NI==1, exog(ZLBEUR EURVIX_10NI LCTR_10NI ER_10NI IRDEURSPOT_10NI SM_10NI SMEUR_10NI) lags(1/9) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph
