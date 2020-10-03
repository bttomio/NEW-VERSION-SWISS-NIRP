****************************************************
*NI 
****************************************************

* GBP

*LEVELS*
*TODA-YAMAMOTO APPROACH*
***************
*************NI
***************
*IRDGBPSPOT LCTR LER LSMGBP LSM: I(1)*****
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

quietly: svar IRDGBPSPOT LVIX LCTR LER LSMGBP LSM if NI==1, lags(1/12) small aeq(A1) beq(B1) lutstats

varsoc

varlmar, mlag(12)

** UNSTABLE

quietly: svar IRDGBPSPOT LVIX LCTR LER LSMGBP LSM if NI==1, exog(LCTR_2NI LER_2NI IRDGBPSPOT_2NI LSM_2NI LSMGBP_2NI) lags(1) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

*********************************** STABLE (BEST)

quietly: svar IRDGBPSPOT LVIX LCTR LER LSMGBP LSM if NI==1, exog(LCTR_3NI LER_3NI IRDGBPSPOT_3NI LSM_3NI LSMGBP_3NI) lags(1/2) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDGBPSPOT LVIX LCTR LER LSMGBP LSM if NI==1, exog(LCTR_4NI LER_4NI IRDGBPSPOT_4NI LSM_4NI LSMGBP_4NI) lags(1/3) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDGBPSPOT LVIX LCTR LER LSMGBP LSM if NI==1, exog(LCTR_5NI LER_5NI IRDGBPSPOT_5NI LSM_5NI LSMGBP_5NI) lags(1/4) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDGBPSPOT LVIX LCTR LER LSMGBP LSM if NI==1, exog(LCTR_6NI LER_6NI IRDGBPSPOT_6NI LSM_6NI LSMGBP_6NI) lags(1/5) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDGBPSPOT LVIX LCTR LER LSMGBP LSM if NI==1, exog(LCTR_7NI LER_7NI IRDGBPSPOT_7NI LSM_7NI LSMGBP_7NI) lags(1/6) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDGBPSPOT LVIX LCTR LER LSMGBP LSM if NI==1, exog(LCTR_8NI LER_8NI IRDGBPSPOT_8NI LSM_8NI LSMGBP_8NI) lags(1/7) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDGBPSPOT LVIX LCTR LER LSMGBP LSM if NI==1, exog(LCTR_9NI LER_9NI IRDGBPSPOT_9NI LSM_9NI LSMGBP_9NI) lags(1/8) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDGBPSPOT LVIX LCTR LER LSMGBP LSM if NI==1, exog(LCTR_10NI LER_10NI IRDGBPSPOT_10NI LSM_10NI LSMGBP_10NI) lags(1/9) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDGBPSPOT LVIX LCTR LER LSMGBP LSM if NI==1, exog(LCTR_11NI LER_11NI IRDGBPSPOT_11NI LSM_11NI LSMGBP_11NI) lags(1/10) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDGBPSPOT LVIX LCTR LER LSMGBP LSM if NI==1, exog(LCTR_12NI LER_12NI IRDGBPSPOT_12NI LSM_12NI LSMGBP_12NI) lags(1/11) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDGBPSPOT LVIX LCTR LER LSMGBP LSM if NI==1, exog(LCTR_13NI LER_13NI IRDGBPSPOT_13NI LSM_13NI LSMGBP_13NI) lags(1/12) small aeq(A1) beq(B1) lutstats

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
*IRDGBPSPOT LCTR LER LSMGBP LSM: I(1)*****
*5% CLEMAO*
*12 LAGS MAX*

* DOES NOT WORK WITH CC AND ZLBGBP AS EXOG *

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

quietly: svar IRDGBPSPOT LVIX LCTR LER LSMGBP LSM if NI==1, exog(CC ZLBGBP) lags(1/10) small aeq(A1) beq(B1) lutstats

varsoc

varlmar, mlag(10)

** UNSTABLE

quietly: svar IRDGBPSPOT LVIX LCTR LER LSMGBP LSM if NI==1, exog(LCTR_2NI LER_2NI IRDGBPSPOT_2NI LSM_2NI LSMGBP_2NI) lags(1) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDGBPSPOT LVIX LCTR LER LSMGBP LSM if NI==1, exog(LCTR_3NI LER_3NI IRDGBPSPOT_3NI LSM_3NI LSMGBP_3NI) lags(1/2) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDGBPSPOT LVIX LCTR LER LSMGBP LSM if NI==1, exog(LCTR_4NI LER_4NI IRDGBPSPOT_4NI LSM_4NI LSMGBP_4NI) lags(1/3) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDGBPSPOT LVIX LCTR LER LSMGBP LSM if NI==1, exog(LCTR_5NI LER_5NI IRDGBPSPOT_5NI LSM_5NI LSMGBP_5NI) lags(1/4) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDGBPSPOT LVIX LCTR LER LSMGBP LSM if NI==1, exog(LCTR_6NI LER_6NI IRDGBPSPOT_6NI LSM_6NI LSMGBP_6NI) lags(1/5) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDGBPSPOT LVIX LCTR LER LSMGBP LSM if NI==1, exog(LCTR_7NI LER_7NI IRDGBPSPOT_7NI LSM_7NI LSMGBP_7NI) lags(1/6) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDGBPSPOT LVIX LCTR LER LSMGBP LSM if NI==1, exog(LCTR_8NI LER_8NI IRDGBPSPOT_8NI LSM_8NI LSMGBP_8NI) lags(1/7) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDGBPSPOT LVIX LCTR LER LSMGBP LSM if NI==1, exog(LCTR_9NI LER_9NI IRDGBPSPOT_9NI LSM_9NI LSMGBP_9NI) lags(1/8) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDGBPSPOT LVIX LCTR LER LSMGBP LSM if NI==1, exog(LCTR_10NI LER_10NI IRDGBPSPOT_10NI LSM_10NI LSMGBP_10NI) lags(1/9) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDGBPSPOT LVIX LCTR LER LSMGBP LSM if NI==1, exog(LCTR_11NI LER_11NI IRDGBPSPOT_11NI LSM_11NI LSMGBP_11NI) lags(1/10) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDGBPSPOT LVIX LCTR LER LSMGBP LSM if NI==1, exog(LCTR_12NI LER_12NI IRDGBPSPOT_12NI LSM_12NI LSMGBP_12NI) lags(1/11) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDGBPSPOT LVIX LCTR LER LSMGBP LSM if NI==1, exog(LCTR_13NI LER_13NI IRDGBPSPOT_13NI LSM_13NI LSMGBP_13NI) lags(1/12) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph
