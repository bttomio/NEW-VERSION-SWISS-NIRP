
****************************************************
*NI
****************************************************

*LEVELS*
*TODA-YAMAMOTO APPROACH*
***************
*************NI
***************
*IRDUSDSPOT CTD EER SMUSD SM: I(1)*****
*5% CLEMAO*
*12 LAGS MAX*

****** WORKS - IRDUSDSPOT VIX CTD EEER SMUSD SM (EXOG CC USME) ****** WORKS -

set more off

matrix A1 = (1, 0, 0, 0, 0, 0 \ ., 1, 0, 0, 0, 0 \ ., ., 1, 0, 0, 0 \ ., ., ., 1, 0, 0 \ ., ., ., ., 1, 0 \ ., ., ., ., ., 1)

matrix B1 = (., 0, 0, 0, 0, 0 \ 0, ., 0, 0, 0, 0 \ 0, 0, ., 0, 0, 0 \ 0, 0, 0, ., 0, 0 \ 0, 0, 0, 0, ., 0 \ 0, 0, 0, 0, 0, .)

* GENEERATE LAGS

foreach i of varlist $levelvar {
   forvalues j=1/13 {
    gen `i'_`j'NI=l`j'.`i' if NI==1
  }
}
*FIRST STEP(L12, LR; L2, FPE, AIC; L1, HQIC, SBIC) - IT DOES NOT WORK WITH 10 LAGS

quietly: svar IRDUSDSPOT VIX CTD EER SMUSD SM if NI==1, exog(CC USME) lags(1/12) small aeq(A1) beq(B1) lutstats

varsoc

varlmar, mlag(12)

** UNSTABLE

quietly: svar IRDUSDSPOT VIX CTD EER SMUSD SM if NI==1, exog(CC USME CTD_2NI EER_2NI IRDUSDSPOT_2NI SM_2NI SMUSD_2NI) lags(1) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** AUTOCORRELATION PROBLEM

quietly: svar IRDUSDSPOT VIX CTD EER SMUSD SM if NI==1, exog(CC USME CTD_3NI EER_3NI IRDUSDSPOT_3NI SM_3NI SMUSD_3NI) lags(1/2) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX CTD EER SMUSD SM if NI==1, exog(CC USME CTD_4NI EER_4NI IRDUSDSPOT_4NI SM_4NI SMUSD_4NI) lags(1/3) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX CTD EER SMUSD SM if NI==1, exog(CC USME CTD_5NI EER_5NI IRDUSDSPOT_5NI SM_5NI SMUSD_5NI) lags(1/4) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX CTD EER SMUSD SM if NI==1, exog(CC USME CTD_6NI EER_6NI IRDUSDSPOT_6NI SM_6NI SMUSD_6NI) lags(1/5) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX CTD EER SMUSD SM if NI==1, exog(CC USME CTD_7NI EER_7NI IRDUSDSPOT_7NI SM_7NI SMUSD_7NI) lags(1/6) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

***************** WORKS

quietly: svar IRDUSDSPOT VIX CTD EER SMUSD SM if NI==1, exog(CC USME CTD_8NI EER_8NI IRDUSDSPOT_8NI SM_8NI SMUSD_8NI) lags(1/7) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX CTD EER SMUSD SM if NI==1, exog(CC USME CTD_9NI EER_9NI IRDUSDSPOT_9NI SM_9NI SMUSD_9NI) lags(1/8) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX CTD EER SMUSD SM if NI==1, exog(CC USME CTD_10NI EER_10NI IRDUSDSPOT_10NI SM_10NI SMUSD_10NI) lags(1/9) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX CTD EER SMUSD SM if NI==1, exog(CC USME CTD_11NI EER_11NI IRDUSDSPOT_11NI SM_11NI SMUSD_11NI) lags(1/10) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

***************** WORKS

quietly: svar IRDUSDSPOT VIX CTD EER SMUSD SM if NI==1, exog(CC USME CTD_12NI EER_12NI IRDUSDSPOT_12NI SM_12NI SMUSD_12NI) lags(1/11) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX CTD EER SMUSD SM if NI==1, exog(CC USME CTD_13NI EER_13NI IRDUSDSPOT_13NI SM_13NI SMUSD_13NI) lags(1/12) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

****************************************************
*NI
****************************************************

* US

*LEVELS*
*TODA-YAMAMOTO APPROACH*
***************
*************NI
***************
*IRDUSDSPOT CTD EER SMUSD SM: I(1)*****
*5% CLEMIO*
*12 LAGS MAX*

****** UNSTABLE - IRDUSDSPOT VIX CTD EER SMUSD SM (EXOG USME) ****** UNSTABLE -

set more off

matrix A1 = (1, 0, 0, 0, 0, 0 \ ., 1, 0, 0, 0, 0 \ ., ., 1, 0, 0, 0 \ ., ., ., 1, 0, 0 \ ., ., ., ., 1, 0 \ ., ., ., ., ., 1)

matrix B1 = (., 0, 0, 0, 0, 0 \ 0, ., 0, 0, 0, 0 \ 0, 0, ., 0, 0, 0 \ 0, 0, 0, ., 0, 0 \ 0, 0, 0, 0, ., 0 \ 0, 0, 0, 0, 0, .)

* GENEERATE LAGS

foreach i of varlist $levelvar {
   forvalues j=1/13 {
    gen `i'_`j'NI=l`j'.`i' if NI==1
  }
}
*FIRST STEP(L12, LR; L2, FPE, AIC; L1, HQIC, SBIC)

quietly: svar IRDUSDSPOT VIX CTD EER SMUSD SM if NI==1, exog(USME) lags(1/12) small aeq(A1) beq(B1) lutstats

varsoc

varlmar, mlag(12)

** UNSTABLE

quietly: svar IRDUSDSPOT VIX CTD EER SMUSD SM if NI==1, exog(USME CTD_2NI EER_2NI IRDUSDSPOT_2NI SM_2NI SMUSD_2NI) lags(1) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX CTD EER SMUSD SM if NI==1, exog(USME CTD_3NI EER_3NI IRDUSDSPOT_3NI SM_3NI SMUSD_3NI) lags(1/2) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX CTD EER SMUSD SM if NI==1, exog(USME CTD_4NI EER_4NI IRDUSDSPOT_4NI SM_4NI SMUSD_4NI) lags(1/3) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX CTD EER SMUSD SM if NI==1, exog(USME CTD_5NI EER_5NI IRDUSDSPOT_5NI SM_5NI SMUSD_5NI) lags(1/4) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX CTD EER SMUSD SM if NI==1, exog(USME CTD_6NI EER_6NI IRDUSDSPOT_6NI SM_6NI SMUSD_6NI) lags(1/5) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX CTD EER SMUSD SM if NI==1, exog(USME CTD_7NI EER_7NI IRDUSDSPOT_7NI SM_7NI SMUSD_7NI) lags(1/6) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

***************** WORKS

quietly: svar IRDUSDSPOT VIX CTD EER SMUSD SM if NI==1, exog(USME CTD_8NI EER_8NI IRDUSDSPOT_8NI SM_8NI SMUSD_8NI) lags(1/7) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX CTD EER SMUSD SM if NI==1, exog(USME CTD_9NI EER_9NI IRDUSDSPOT_9NI SM_9NI SMUSD_9NI) lags(1/8) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX CTD EER SMUSD SM if NI==1, exog(USME CTD_10NI EER_10NI IRDUSDSPOT_10NI SM_10NI SMUSD_10NI) lags(1/9) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX CTD EER SMUSD SM if NI==1, exog(USME CTD_11NI EER_11NI IRDUSDSPOT_11NI SM_11NI SMUSD_11NI) lags(1/10) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

***************** WORKS

quietly: svar IRDUSDSPOT VIX CTD EER SMUSD SM if NI==1, exog(USME CTD_12NI EER_12NI IRDUSDSPOT_12NI SM_12NI SMUSD_12NI) lags(1/11) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX CTD EER SMUSD SM if NI==1, exog(USME CTD_13NI EER_13NI IRDUSDSPOT_13NI SM_13NI SMUSD_13NI) lags(1/12) small aeq(A1) beq(B1) lutstats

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
*IRDUSDSPOT CTD EER SMUSD SM: I(1)*****
*5% CLEMIO*
*12 LAGS MAX*
*WITHOUT CC USME

****** UNSTABLE - IRDUSDSPOT VIX CTD EER SMUSD SM (NO EXOG) ****** UNSTABLE -

set more off

matrix A1 = (1, 0, 0, 0, 0, 0 \ ., 1, 0, 0, 0, 0 \ ., ., 1, 0, 0, 0 \ ., ., ., 1, 0, 0 \ ., ., ., ., 1, 0 \ ., ., ., ., ., 1)

matrix B1 = (., 0, 0, 0, 0, 0 \ 0, ., 0, 0, 0, 0 \ 0, 0, ., 0, 0, 0 \ 0, 0, 0, ., 0, 0 \ 0, 0, 0, 0, ., 0 \ 0, 0, 0, 0, 0, .)

* GENEERATE LAGS

foreach i of varlist $levelvar {
   forvalues j=1/13 {
    gen `i'_`j'NI=l`j'.`i' if NI==1
  }
}
*FIRST STEP(L12, LR; L2, FPE, AIC; L1, HQIC, SBIC)

quietly: svar IRDUSDSPOT VIX CTD EER SMUSD SM if NI==1, lags(1/12) small aeq(A1) beq(B1) lutstats

varsoc

varlmar, mlag(12)

** UNSTABLE

quietly: svar IRDUSDSPOT VIX CTD EER SMUSD SM if NI==1, exog(EER_2NI IRDUSDSPOT_2NI SM_2NI SMUSD_2NI) lags(1) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX CTD EER SMUSD SM if NI==1, exog(EER_3NI IRDUSDSPOT_3NI SM_3NI SMUSD_3NI) lags(1/2) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX CTD EER SMUSD SM if NI==1, exog(EER_4NI IRDUSDSPOT_4NI SM_4NI SMUSD_4NI) lags(1/3) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX CTD EER SMUSD SM if NI==1, exog(EER_5NI IRDUSDSPOT_5NI SM_5NI SMUSD_5NI) lags(1/4) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX CTD EER SMUSD SM if NI==1, exog(EER_6NI IRDUSDSPOT_6NI SM_6NI SMUSD_6NI) lags(1/5) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX CTD EER SMUSD SM if NI==1, exog(EER_7NI IRDUSDSPOT_7NI SM_7NI SMUSD_7NI) lags(1/6) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

***************** WORKS

quietly: svar IRDUSDSPOT VIX CTD EER SMUSD SM if NI==1, exog(EER_8NI IRDUSDSPOT_8NI SM_8NI SMUSD_8NI) lags(1/7) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX CTD EER SMUSD SM if NI==1, exog(EER_9NI IRDUSDSPOT_9NI SM_9NI SMUSD_9NI) lags(1/8) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX CTD EER SMUSD SM if NI==1, exog(EER_10NI IRDUSDSPOT_10NI SM_10NI SMUSD_10NI) lags(1/9) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX CTD EER SMUSD SM if NI==1, exog(EER_11NI IRDUSDSPOT_11NI SM_11NI SMUSD_11NI) lags(1/10) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX CTD EER SMUSD SM if NI==1, exog(EER_12NI IRDUSDSPOT_12NI SM_12NI SMUSD_12NI) lags(1/11) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX CTD EER SMUSD SM if NI==1, exog(EER_13NI IRDUSDSPOT_13NI SM_13NI SMUSD_13NI) lags(1/12) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

