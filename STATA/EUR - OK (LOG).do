****************************************************
*NI 
****************************************************

* EUR

*LEVELS*
*TODA-YAMAMOTO APPROACH*
***************
*************NI
***************
*IRDEURSPOT LCTR LER LSMEUR LSM: I(1)*****
*5% CLEMIO*
*12 LAGS MAX*

set more off

matrix A1 = (1, 0, 0, 0, 0, 0 \ ., 1, 0, 0, 0, 0 \ ., ., 1, 0, 0, 0 \ ., ., ., 1, 0, 0 \ ., ., ., ., 1, 0 \ ., ., ., ., ., 1)

matrix B1 = (., 0, 0, 0, 0, 0 \ 0, ., 0, 0, 0, 0 \ 0, 0, ., 0, 0, 0 \ 0, 0, 0, ., 0, 0 \ 0, 0, 0, 0, ., 0 \ 0, 0, 0, 0, 0, .)

* GENLERATE LAGS

foreach i of varlist $levelvar {
   forvalues j=1/13 {
    gen `i'_`j'NI=l`j'.`i' if NI==1
  }
}
*FIRST STEP(L9, LR; L2, FPE, AIC; L1, HQIC, SBIC)

quietly: svar IRDEURSPOT LVIX LCTR LER LSMEUR LSM if NI==1, exog(ZLBEUR) lags(1/12) small aeq(A1) beq(B1) lutstats

varsoc

varlmar, mlag(12)

** UNSTABLE

quietly: svar IRDEURSPOT LVIX LCTR LER LSMEUR LSM if NI==1, exog(ZLBEUR LCTR_2NI LER_2NI IRDEURSPOT_2NI LSM_2NI LSMEUR_2NI) lags(1) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

*********************************** STABLE (BEST)

quietly: svar IRDEURSPOT LVIX LCTR LER LSMEUR LSM if NI==1, exog(ZLBEUR LCTR_3NI LER_3NI IRDEURSPOT_3NI LSM_3NI LSMEUR_3NI) lags(1/2) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph


*****************************************
*****************************************
*****************************************
*****************************************
*****************************************
** UNSTABLE

quietly: svar IRDEURSPOT LVIX LCTR LER LSMEUR LSM if NI==1, exog(CC ZLBEUR LCTR_4NI LER_4NI IRDEURSPOT_4NI LSM_4NI LSMEUR_4NI) lags(1/3) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDEURSPOT LVIX LCTR LER LSMEUR LSM if NI==1, exog(CC ZLBEUR LCTR_5NI LER_5NI IRDEURSPOT_5NI LSM_5NI LSMEUR_5NI) lags(1/4) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDEURSPOT LVIX LCTR LER LSMEUR LSM if NI==1, exog(CC ZLBEUR LCTR_6NI LER_6NI IRDEURSPOT_6NI LSM_6NI LSMEUR_6NI) lags(1/5) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDEURSPOT LVIX LCTR LER LSMEUR LSM if NI==1, exog(CC ZLBEUR LCTR_7NI LER_7NI IRDEURSPOT_7NI LSM_7NI LSMEUR_7NI) lags(1/6) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDEURSPOT LVIX LCTR LER LSMEUR LSM if NI==1, exog(CC ZLBEUR LCTR_8NI LER_8NI IRDEURSPOT_8NI LSM_8NI LSMEUR_8NI) lags(1/7) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDEURSPOT LVIX LCTR LER LSMEUR LSM if NI==1, exog(CC ZLBEUR LCTR_9NI LER_9NI IRDEURSPOT_9NI LSM_9NI LSMEUR_9NI) lags(1/8) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDEURSPOT LVIX LCTR LER LSMEUR LSM if NI==1, exog(CC ZLBEUR LCTR_10NI LER_10NI IRDEURSPOT_10NI LSM_10NI LSMEUR_10NI) lags(1/9) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDEURSPOT LVIX LCTR LER LSMEUR LSM if NI==1, exog(CC ZLBEUR LCTR_11NI LER_11NI IRDEURSPOT_11NI LSM_11NI LSMEUR_11NI) lags(1/10) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDEURSPOT LVIX LCTR LER LSMEUR LSM if NI==1, exog(CC ZLBEUR LCTR_12NI LER_12NI IRDEURSPOT_12NI LSM_12NI LSMEUR_12NI) lags(1/11) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDEURSPOT LVIX LCTR LER LSMEUR LSM if NI==1, exog(CC ZLBEUR LCTR_13NI LER_13NI IRDEURSPOT_13NI LSM_13NI LSMEUR_13NI) lags(1/12) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

****************************************************
*NI
****************************************************

*LEVELS*
*TODA-YAMAMOTO APPROACH*
***************
*************NI
***************
*IRDEURSPOT LCTR LER LSMEUR LSM: I(1)*****
*5% CLEMAO*
*12 LAGS MAX*

* DOES NOT WORK WITH CC AND ZLBEUR AS EXOG *

set more off

matrix A1 = (1, 0, 0, 0, 0, 0 \ ., 1, 0, 0, 0, 0 \ ., ., 1, 0, 0, 0 \ ., ., ., 1, 0, 0 \ ., ., ., ., 1, 0 \ ., ., ., ., ., 1)

matrix B1 = (., 0, 0, 0, 0, 0 \ 0, ., 0, 0, 0, 0 \ 0, 0, ., 0, 0, 0 \ 0, 0, 0, ., 0, 0 \ 0, 0, 0, 0, ., 0 \ 0, 0, 0, 0, 0, .)

* GENLERATE LAGS

foreach i of varlist $levelvar {
   forvalues j=1/13 {
    gen `i'_`j'NI=l`j'.`i' if NI==1
  }
}
*FIRST STEP(L2, LR; L1, FPE, AIC, HQIC, SBIC)

quietly: svar IRDEURSPOT LVIX LCTR LER LSMEUR LSM if NI==1, exog(CC ZLBEUR) lags(1/10) small aeq(A1) beq(B1) lutstats

varsoc

varlmar, mlag(10)

** UNSTABLE

quietly: svar IRDEURSPOT LVIX LCTR LER LSMEUR LSM if NI==1, exog(CC ZLBEUR LCTR_2NI LER_2NI IRDEURSPOT_2NI LSM_2NI LSMEUR_2NI) lags(1) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDEURSPOT LVIX LCTR LER LSMEUR LSM if NI==1, exog(CC ZLBEUR LCTR_3NI LER_3NI IRDEURSPOT_3NI LSM_3NI LSMEUR_3NI) lags(1/2) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDEURSPOT LVIX LCTR LER LSMEUR LSM if NI==1, exog(CC ZLBEUR LCTR_4NI LER_4NI IRDEURSPOT_4NI LSM_4NI LSMEUR_4NI) lags(1/3) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDEURSPOT LVIX LCTR LER LSMEUR LSM if NI==1, exog(CC ZLBEUR LCTR_5NI LER_5NI IRDEURSPOT_5NI LSM_5NI LSMEUR_5NI) lags(1/4) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDEURSPOT LVIX LCTR LER LSMEUR LSM if NI==1, exog(CC ZLBEUR LCTR_6NI LER_6NI IRDEURSPOT_6NI LSM_6NI LSMEUR_6NI) lags(1/5) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDEURSPOT LVIX LCTR LER LSMEUR LSM if NI==1, exog(CC ZLBEUR LCTR_7NI LER_7NI IRDEURSPOT_7NI LSM_7NI LSMEUR_7NI) lags(1/6) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDEURSPOT LVIX LCTR LER LSMEUR LSM if NI==1, exog(CC ZLBEUR LCTR_8NI LER_8NI IRDEURSPOT_8NI LSM_8NI LSMEUR_8NI) lags(1/7) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDEURSPOT LVIX LCTR LER LSMEUR LSM if NI==1, exog(CC ZLBEUR LCTR_9NI LER_9NI IRDEURSPOT_9NI LSM_9NI LSMEUR_9NI) lags(1/8) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDEURSPOT LVIX LCTR LER LSMEUR LSM if NI==1, exog(CC ZLBEUR LCTR_10NI LER_10NI IRDEURSPOT_10NI LSM_10NI LSMEUR_10NI) lags(1/9) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDEURSPOT LVIX LCTR LER LSMEUR LSM if NI==1, exog(CC ZLBEUR LCTR_11NI LER_11NI IRDEURSPOT_11NI LSM_11NI LSMEUR_11NI) lags(1/10) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDEURSPOT LVIX LCTR LER LSMEUR LSM if NI==1, exog(CC ZLBEUR LCTR_12NI LER_12NI IRDEURSPOT_12NI LSM_12NI LSMEUR_12NI) lags(1/11) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDEURSPOT LVIX LCTR LER LSMEUR LSM if NI==1, exog(CC ZLBEUR LCTR_13NI LER_13NI IRDEURSPOT_13NI LSM_13NI LSMEUR_13NI) lags(1/12) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph
