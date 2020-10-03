****************************************************
*NI
****************************************************

* JPY

*LEVELS*
*TODA-YAMAMOTO APPROACH*
***************
*************NI
***************
*LCTR CHFJPY SMJPY SM: I(1)*****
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

quietly: svar IRDJPYSPOT VIX LCTR CHFJPY SMJPY SM if NI==1, exog(NIJPY) lags(1/12) small aeq(A1) beq(B1) lutstats

varsoc

varlmar, mlag(12)

** UNSTABLE

quietly: svar IRDJPYSPOT VIX LCTR CHFJPY SMJPY SM if NI==1, exog(NIJPY LCTR_2NI CHFJPY_2NI SM_2NI SMJPY_2NI) lags(1) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

*********************************** STABLE (BEST)

quietly: svar IRDJPYSPOT VIX LCTR CHFJPY SMJPY SM if NI==1, exog(NIJPY LCTR_3NI CHFJPY_3NI SM_3NI SMJPY_3NI) lags(1/2) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph
