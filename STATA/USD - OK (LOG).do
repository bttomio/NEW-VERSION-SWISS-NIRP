****************************************************
*NI 
****************************************************

* US

*LEVELS*
*TODA-YAMAMOTO APPROACH*
***************
*************NI
***************
*IRDUSDSPOT LCTR LER LSMUSD LSM: I(1)*****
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

quietly: svar IRDUSDSPOT LVIX LCTR LER LSMUSD LSM if NI==1, exog(USME) lags(1/12) small aeq(A1) beq(B1) lutstats

varsoc

varlmar, mlag(12)

** UNSTABLE

quietly: svar IRDUSDSPOT LVIX LCTR LER LSMUSD LSM if NI==1, exog(USME LCTR_2NI LER_2NI IRDUSDSPOT_2NI LSM_2NI LSMUSD_2NI) lags(1) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

*********************************** STABLE (BEST)

quietly: svar IRDUSDSPOT LVIX LCTR LER LSMUSD LSM if NI==1, exog(USME LCTR_3NI LER_3NI IRDUSDSPOT_3NI LSM_3NI LSMUSD_3NI) lags(1/2) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

*****************************************
*****************************************
*****************************************
*****************************************
*****************************************

** UNSTABLE

quietly: svar IRDUSDSPOT LVIX LCTR LER LSMUSD LSM if NI==1, exog(CC USME LCTR_4NI LER_4NI IRDUSDSPOT_4NI LSM_4NI LSMUSD_4NI) lags(1/3) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT LVIX LCTR LER LSMUSD LSM if NI==1, exog(CC USME LCTR_5NI LER_5NI IRDUSDSPOT_5NI LSM_5NI LSMUSD_5NI) lags(1/4) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT LVIX LCTR LER LSMUSD LSM if NI==1, exog(CC USME LCTR_6NI LER_6NI IRDUSDSPOT_6NI LSM_6NI LSMUSD_6NI) lags(1/5) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT LVIX LCTR LER LSMUSD LSM if NI==1, exog(CC USME LCTR_7NI LER_7NI IRDUSDSPOT_7NI LSM_7NI LSMUSD_7NI) lags(1/6) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT LVIX LCTR LER LSMUSD LSM if NI==1, exog(CC USME LCTR_8NI LER_8NI IRDUSDSPOT_8NI LSM_8NI LSMUSD_8NI) lags(1/7) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT LVIX LCTR LER LSMUSD LSM if NI==1, exog(CC USME LCTR_9NI LER_9NI IRDUSDSPOT_9NI LSM_9NI LSMUSD_9NI) lags(1/8) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT LVIX LCTR LER LSMUSD LSM if NI==1, exog(CC USME LCTR_10NI LER_10NI IRDUSDSPOT_10NI LSM_10NI LSMUSD_10NI) lags(1/9) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT LVIX LCTR LER LSMUSD LSM if NI==1, exog(CC USME LCTR_11NI LER_11NI IRDUSDSPOT_11NI LSM_11NI LSMUSD_11NI) lags(1/10) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT LVIX LCTR LER LSMUSD LSM if NI==1, exog(CC USME LCTR_12NI LER_12NI IRDUSDSPOT_12NI LSM_12NI LSMUSD_12NI) lags(1/11) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT LVIX LCTR LER LSMUSD LSM if NI==1, exog(CC USME LCTR_13NI LER_13NI IRDUSDSPOT_13NI LSM_13NI LSMUSD_13NI) lags(1/12) small aeq(A1) beq(B1) lutstats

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
*IRDUSDSPOT LCTR LER LSMUSD LSM: I(1)*****
*5% CLEMAO*
*12 LAGS MAX*

* DOES NOT WORK WITH CC AND USME AS EXOG *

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

quietly: svar IRDUSDSPOT LVIX LCTR LER LSMUSD LSM if NI==1, exog(CC USME) lags(1/10) small aeq(A1) beq(B1) lutstats

varsoc

varlmar, mlag(10)

** UNSTABLE

quietly: svar IRDUSDSPOT LVIX LCTR LER LSMUSD LSM if NI==1, exog(CC USME LCTR_2NI LER_2NI IRDUSDSPOT_2NI LSM_2NI LSMUSD_2NI) lags(1) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT LVIX LCTR LER LSMUSD LSM if NI==1, exog(CC USME LCTR_3NI LER_3NI IRDUSDSPOT_3NI LSM_3NI LSMUSD_3NI) lags(1/2) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT LVIX LCTR LER LSMUSD LSM if NI==1, exog(CC USME LCTR_4NI LER_4NI IRDUSDSPOT_4NI LSM_4NI LSMUSD_4NI) lags(1/3) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT LVIX LCTR LER LSMUSD LSM if NI==1, exog(CC USME LCTR_5NI LER_5NI IRDUSDSPOT_5NI LSM_5NI LSMUSD_5NI) lags(1/4) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT LVIX LCTR LER LSMUSD LSM if NI==1, exog(CC USME LCTR_6NI LER_6NI IRDUSDSPOT_6NI LSM_6NI LSMUSD_6NI) lags(1/5) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT LVIX LCTR LER LSMUSD LSM if NI==1, exog(CC USME LCTR_7NI LER_7NI IRDUSDSPOT_7NI LSM_7NI LSMUSD_7NI) lags(1/6) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT LVIX LCTR LER LSMUSD LSM if NI==1, exog(CC USME LCTR_8NI LER_8NI IRDUSDSPOT_8NI LSM_8NI LSMUSD_8NI) lags(1/7) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT LVIX LCTR LER LSMUSD LSM if NI==1, exog(CC USME LCTR_9NI LER_9NI IRDUSDSPOT_9NI LSM_9NI LSMUSD_9NI) lags(1/8) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT LVIX LCTR LER LSMUSD LSM if NI==1, exog(CC USME LCTR_10NI LER_10NI IRDUSDSPOT_10NI LSM_10NI LSMUSD_10NI) lags(1/9) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT LVIX LCTR LER LSMUSD LSM if NI==1, exog(CC USME LCTR_11NI LER_11NI IRDUSDSPOT_11NI LSM_11NI LSMUSD_11NI) lags(1/10) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT LVIX LCTR LER LSMUSD LSM if NI==1, exog(CC USME LCTR_12NI LER_12NI IRDUSDSPOT_12NI LSM_12NI LSMUSD_12NI) lags(1/11) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT LVIX LCTR LER LSMUSD LSM if NI==1, exog(CC USME LCTR_13NI LER_13NI IRDUSDSPOT_13NI LSM_13NI LSMUSD_13NI) lags(1/12) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph
