****************************************************
*NI - HEDGE FUNDS
****************************************************

*LEVELS*
*TODA-YAMAMOTO APPROACH*
***************
*************NI
***************
*IRDUSDSPOT LCTR ER SMUSD SM: I(1)*****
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
*FIRST STEP(L9, LR; L2, FPE, AIC; L1, HQIC, SBIC)

quietly: svar IRDUSDSPOT VIX LCTR ER SMUSD SM if NI==1, exog(USME) lags(1/12) small aeq(A1) beq(B1) lutstats

varsoc

varlmar, mlag(12)

** UNSTABLE

quietly: svar IRDUSDSPOT VIX LCTR ER SMUSD SM if NI==1, exog(USME LCTR_2NI ER_2NI IRDUSDSPOT_2NI SM_2NI SMUSD_2NI) lags(1) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

*********************************** STABLE (BEST)

quietly: svar IRDUSDSPOT VIX LCTR ER SMUSD SM if NI==1, exog(USME LCTR_3NI ER_3NI IRDUSDSPOT_3NI SM_3NI SMUSD_3NI) lags(1/2) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX LCTR ER SMUSD SM if NI==1, exog(CC USME LCTR_4NI ER_4NI IRDUSDSPOT_4NI SM_4NI SMUSD_4NI) lags(1/3) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX LCTR ER SMUSD SM if NI==1, exog(CC USME LCTR_5NI ER_5NI IRDUSDSPOT_5NI SM_5NI SMUSD_5NI) lags(1/4) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX LCTR ER SMUSD SM if NI==1, exog(CC USME LCTR_6NI ER_6NI IRDUSDSPOT_6NI SM_6NI SMUSD_6NI) lags(1/5) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX LCTR ER SMUSD SM if NI==1, exog(CC USME LCTR_7NI ER_7NI IRDUSDSPOT_7NI SM_7NI SMUSD_7NI) lags(1/6) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX LCTR ER SMUSD SM if NI==1, exog(CC USME LCTR_8NI ER_8NI IRDUSDSPOT_8NI SM_8NI SMUSD_8NI) lags(1/7) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX LCTR ER SMUSD SM if NI==1, exog(CC USME LCTR_9NI ER_9NI IRDUSDSPOT_9NI SM_9NI SMUSD_9NI) lags(1/8) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX LCTR ER SMUSD SM if NI==1, exog(CC USME LCTR_10NI ER_10NI IRDUSDSPOT_10NI SM_10NI SMUSD_10NI) lags(1/9) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX LCTR ER SMUSD SM if NI==1, exog(CC USME LCTR_11NI ER_11NI IRDUSDSPOT_11NI SM_11NI SMUSD_11NI) lags(1/10) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX LCTR ER SMUSD SM if NI==1, exog(CC USME LCTR_12NI ER_12NI IRDUSDSPOT_12NI SM_12NI SMUSD_12NI) lags(1/11) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX LCTR ER SMUSD SM if NI==1, exog(CC USME LCTR_13NI ER_13NI IRDUSDSPOT_13NI SM_13NI SMUSD_13NI) lags(1/12) small aeq(A1) beq(B1) lutstats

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
*ER, IRDUSDSPOT, SM, SMUSD: I(1)*****
*5% CLEMAO*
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
*FIRST STEP(L2, LR; L1, FPE, AIC, HQIC, SBIC)

quietly: svar IRDUSDSPOT VIX LCTR ER SMUSD SM if NI==1, exog(CC USME) lags(1/12) small aeq(A1) beq(B1) lutstats

varsoc

varlmar, mlag(12)

** UNSTABLE

quietly: svar IRDUSDSPOT VIX LCTR ER SMUSD SM if NI==1, exog(CC USME LCTR_2NI ER_2NI IRDUSDSPOT_2NI SM_2NI SMUSD_2NI) lags(1) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX LCTR ER SMUSD SM if NI==1, exog(CC USME LCTR_3NI ER_3NI IRDUSDSPOT_3NI SM_3NI SMUSD_3NI) lags(1/2) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX LCTR ER SMUSD SM if NI==1, exog(CC USME LCTR_4NI ER_4NI IRDUSDSPOT_4NI SM_4NI SMUSD_4NI) lags(1/3) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX LCTR ER SMUSD SM if NI==1, exog(CC USME LCTR_5NI ER_5NI IRDUSDSPOT_5NI SM_5NI SMUSD_5NI) lags(1/4) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX LCTR ER SMUSD SM if NI==1, exog(CC USME LCTR_6NI ER_6NI IRDUSDSPOT_6NI SM_6NI SMUSD_6NI) lags(1/5) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX LCTR ER SMUSD SM if NI==1, exog(CC USME LCTR_7NI ER_7NI IRDUSDSPOT_7NI SM_7NI SMUSD_7NI) lags(1/6) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX LCTR ER SMUSD SM if NI==1, exog(CC USME LCTR_8NI ER_8NI IRDUSDSPOT_8NI SM_8NI SMUSD_8NI) lags(1/7) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX LCTR ER SMUSD SM if NI==1, exog(CC USME LCTR_9NI ER_9NI IRDUSDSPOT_9NI SM_9NI SMUSD_9NI) lags(1/8) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX LCTR ER SMUSD SM if NI==1, exog(CC USME LCTR_10NI ER_10NI IRDUSDSPOT_10NI SM_10NI SMUSD_10NI) lags(1/9) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX LCTR ER SMUSD SM if NI==1, exog(CC USME LCTR_11NI ER_11NI IRDUSDSPOT_11NI SM_11NI SMUSD_11NI) lags(1/10) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX LCTR ER SMUSD SM if NI==1, exog(CC USME LCTR_12NI ER_12NI IRDUSDSPOT_12NI SM_12NI SMUSD_12NI) lags(1/11) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX LCTR ER SMUSD SM if NI==1, exog(CC USME LCTR_13NI ER_13NI IRDUSDSPOT_13NI SM_13NI SMUSD_13NI) lags(1/12) small aeq(A1) beq(B1) lutstats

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
*ER, IRDUSDSPOT, SM, SMUSD: I(1)*****
*5% CLEMIO*
*12 LAGS MAX*
*WITHOUT CC USME

set more off

matrix A1 = (1, 0, 0, 0, 0, 0 \ ., 1, 0, 0, 0, 0 \ ., ., 1, 0, 0, 0 \ ., ., ., 1, 0, 0 \ ., ., ., ., 1, 0 \ ., ., ., ., ., 1)

matrix B1 = (., 0, 0, 0, 0, 0 \ 0, ., 0, 0, 0, 0 \ 0, 0, ., 0, 0, 0 \ 0, 0, 0, ., 0, 0 \ 0, 0, 0, 0, ., 0 \ 0, 0, 0, 0, 0, .)

* GENERATE LAGS

foreach i of varlist $levelvar {
   forvalues j=1/13 {
    gen `i'_`j'NI=l`j'.`i' if NI==1
  }
}
*FIRST STEP(L12, LR; L1, FPE, AIC, HQIC, SBIC)

quietly: svar IRDUSDSPOT VIX LCTR ER SMUSD SM if NI==1, lags(1/12) small aeq(A1) beq(B1) lutstats

varsoc

varlmar, mlag(12)

** UNSTABLE

quietly: svar IRDUSDSPOT VIX LCTR ER SMUSD SM if NI==1, exog(ER_2NI IRDUSDSPOT_2NI SM_2NI SMUSD_2NI) lags(1) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX LCTR ER SMUSD SM if NI==1, exog(ER_3NI IRDUSDSPOT_3NI SM_3NI SMUSD_3NI) lags(1/2) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX LCTR ER SMUSD SM if NI==1, exog(ER_4NI IRDUSDSPOT_4NI SM_4NI SMUSD_4NI) lags(1/3) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX LCTR ER SMUSD SM if NI==1, exog(ER_5NI IRDUSDSPOT_5NI SM_5NI SMUSD_5NI) lags(1/4) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX LCTR ER SMUSD SM if NI==1, exog(ER_6NI IRDUSDSPOT_6NI SM_6NI SMUSD_6NI) lags(1/5) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX LCTR ER SMUSD SM if NI==1, exog(ER_7NI IRDUSDSPOT_7NI SM_7NI SMUSD_7NI) lags(1/6) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

*********************************** STABLE (BEST)

quietly: svar IRDUSDSPOT VIX LCTR ER SMUSD SM if NI==1, exog(ER_8NI IRDUSDSPOT_8NI SM_8NI SMUSD_8NI) lags(1/7) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX LCTR ER SMUSD SM if NI==1, exog(ER_9NI IRDUSDSPOT_9NI SM_9NI SMUSD_9NI) lags(1/8) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX LCTR ER SMUSD SM if NI==1, exog(ER_10NI IRDUSDSPOT_10NI SM_10NI SMUSD_10NI) lags(1/9) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX LCTR ER SMUSD SM if NI==1, exog(ER_11NI IRDUSDSPOT_11NI SM_11NI SMUSD_11NI) lags(1/10) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX LCTR ER SMUSD SM if NI==1, exog(ER_12NI IRDUSDSPOT_12NI SM_12NI SMUSD_12NI) lags(1/11) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX LCTR ER SMUSD SM if NI==1, exog(ER_13NI IRDUSDSPOT_13NI SM_13NI SMUSD_13NI) lags(1/12) small aeq(A1) beq(B1) lutstats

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
*ER, IRDUSDSPOT, SM, SMUSD: I(1)*****
*5% CLEMAO*
*12 LAGS MAX*
*WITHOUT CC USME*

set more off

matrix A1 = (1, 0, 0, 0, 0, 0 \ ., 1, 0, 0, 0, 0 \ ., ., 1, 0, 0, 0 \ ., ., ., 1, 0, 0 \ ., ., ., ., 1, 0 \ ., ., ., ., ., 1)

matrix B1 = (., 0, 0, 0, 0, 0 \ 0, ., 0, 0, 0, 0 \ 0, 0, ., 0, 0, 0 \ 0, 0, 0, ., 0, 0 \ 0, 0, 0, 0, ., 0 \ 0, 0, 0, 0, 0, .)

* GENERATE LAGS

foreach i of varlist $levelvar {
   forvalues j=1/13 {
    gen `i'_`j'NI=l`j'.`i' if NI==1
  }
}
*FIRST STEP(L2, LR; L1, FPE, AIC, HQIC, SBIC)

quietly: svar IRDUSDSPOT VIX LCTR ER SMUSD SM if NI==1, lags(1/12) small aeq(A1) beq(B1) lutstats

varsoc

varlmar, mlag(12)

** UNSTABLE

quietly: svar IRDUSDSPOT VIX LCTR ER SMUSD SM if NI==1, exog(VIX_2NI ER_2NI IRDUSDSPOT_2NI SM_2NI SMUSD_2NI) lags(1) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX LCTR ER SMUSD SM if NI==1, exog(VIX_3NI ER_3NI IRDUSDSPOT_3NI SM_3NI SMUSD_3NI) lags(1/2) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX LCTR ER SMUSD SM if NI==1, exog(VIX_4NI ER_4NI IRDUSDSPOT_4NI SM_4NI SMUSD_4NI) lags(1/3) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX LCTR ER SMUSD SM if NI==1, exog(VIX_5NI ER_5NI IRDUSDSPOT_5NI SM_5NI SMUSD_5NI) lags(1/4) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX LCTR ER SMUSD SM if NI==1, exog(VIX_6NI ER_6NI IRDUSDSPOT_6NI SM_6NI SMUSD_6NI) lags(1/5) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX LCTR ER SMUSD SM if NI==1, exog(VIX_7NI ER_7NI IRDUSDSPOT_7NI SM_7NI SMUSD_7NI) lags(1/6) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX LCTR ER SMUSD SM if NI==1, exog(VIX_8NI ER_8NI IRDUSDSPOT_8NI SM_8NI SMUSD_8NI) lags(1/7) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX LCTR ER SMUSD SM if NI==1, exog(VIX_9NI ER_9NI IRDUSDSPOT_9NI SM_9NI SMUSD_9NI) lags(1/8) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX LCTR ER SMUSD SM if NI==1, exog(VIX_10NI ER_10NI IRDUSDSPOT_10NI SM_10NI SMUSD_10NI) lags(1/9) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX LCTR ER SMUSD SM if NI==1, exog(VIX_11NI ER_11NI IRDUSDSPOT_11NI SM_11NI SMUSD_11NI) lags(1/10) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX LCTR ER SMUSD SM if NI==1, exog(VIX_12NI ER_12NI IRDUSDSPOT_12NI SM_12NI SMUSD_12NI) lags(1/11) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX LCTR ER SMUSD SM if NI==1, exog(VIX_13NI ER_13NI IRDUSDSPOT_13NI SM_13NI SMUSD_13NI) lags(1/12) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

****************************************************
*NI
****************************************************

*LEVELS*
*TODA-YAMAMOTO APPROACH*
***************
*************NI - WITHOUT CC USME
***************
*IRDUSDSPOT, SM, SMUSD: I(1)*****
*5% CLEMAO*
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
*FIRST STEP(L12, LR; L1, FPE, AIC, HQIC, SBIC)

quietly: svar IRDUSDSPOT VIX LCTR ER SMUSD SM if NI==1, lags(1/12) small aeq(A1) beq(B1) lutstats

varsoc

varlmar, mlag(12)

** STABLE (AUTOCORR. PROB.)

quietly: svar IRDUSDSPOT VIX LCTR ER SMUSD SM if NI==1, exog(IRDUSDSPOT_2NI SM_2NI SMUSD_2NI) lags(1) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX LCTR ER SMUSD SM if NI==1, exog(IRDUSDSPOT_3NI SM_3NI SMUSD_3NI) lags(1/2) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX LCTR ER SMUSD SM if NI==1, exog(IRDUSDSPOT_4NI SM_4NI SMUSD_4NI) lags(1/3) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX LCTR ER SMUSD SM if NI==1, exog(IRDUSDSPOT_5NI SM_5NI SMUSD_5NI) lags(1/4) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX LCTR ER SMUSD SM if NI==1, exog(IRDUSDSPOT_6NI SM_6NI SMUSD_6NI) lags(1/5) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX LCTR ER SMUSD SM if NI==1, exog(IRDUSDSPOT_7NI SM_7NI SMUSD_7NI) lags(1/6) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX LCTR ER SMUSD SM if NI==1, exog(IRDUSDSPOT_8NI SM_8NI SMUSD_8NI) lags(1/7) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX LCTR ER SMUSD SM if NI==1, exog(IRDUSDSPOT_9NI SM_9NI SMUSD_9NI) lags(1/8) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX LCTR ER SMUSD SM if NI==1, exog(IRDUSDSPOT_10NI SM_10NI SMUSD_10NI) lags(1/9) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

******* STABLE

quietly: svar IRDUSDSPOT VIX LCTR ER SMUSD SM if NI==1, exog(IRDUSDSPOT_11NI SM_11NI SMUSD_11NI) lags(1/10) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX LCTR ER SMUSD SM if NI==1, exog(IRDUSDSPOT_12NI SM_12NI SMUSD_12NI) lags(1/11) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDUSDSPOT VIX LCTR ER SMUSD SM if NI==1, exog(IRDUSDSPOT_13NI SM_13NI SMUSD_13NI) lags(1/12) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

****************************************************
*PI
****************************************************

*LEVELS*
*TODA-YAMAMOTO APPROACH*
***************
*************PI
***************
*LCTR, VIX, SM, SMUSD: I(1)*****
*5% CLEMIO*
*12 LAGS MAX*

set more off

matrix A1 = (1, 0, 0, 0, 0, 0 \ ., 1, 0, 0, 0, 0 \ ., ., 1, 0, 0, 0 \ ., ., ., 1, 0, 0 \ ., ., ., ., 1, 0 \ ., ., ., ., ., 1)

matrix B1 = (., 0, 0, 0, 0, 0 \ 0, ., 0, 0, 0, 0 \ 0, 0, ., 0, 0, 0 \ 0, 0, 0, ., 0, 0 \ 0, 0, 0, 0, ., 0 \ 0, 0, 0, 0, 0, .)

* GENERATE LAGS

foreach i of varlist $levelvar {
   forvalues j=1/13 {
    gen `i'_`j'PI=l`j'.`i' if PI==1
  }
}
*FIRST STEP(L11, LR; L10, FPE, AIC; L4, HQIC, SBIC; L1)

quietly: svar IRDUSDSPOT VIX LCTR ER SMUSD SM if PI==1, lags(1/12) small aeq(A1) beq(B1) lutstats

varsoc

varlmar, mlag(12)

*********************************** STABLE (BEST)

quietly: svar IRDUSDSPOT VIX LCTR ER SMUSD SM if PI==1, exog(VIX_2PI LCTR_2PI SM_2PI SMUSD_2PI) lags(1) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph
