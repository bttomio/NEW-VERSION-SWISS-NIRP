****************************************************
*NI
****************************************************

* JPY

*LEVELS*
*TODA-YAMAMOTO APPROACH*
***************
*************NI
***************
*IRDJPYSPOT LCTR LER LSMJPY LSM: I(1)*****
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

quietly: svar IRDJPYSPOT LVIX LCTR LER LSMJPY LSM if NI==1, exog(NIJPY) lags(1/12) small aeq(A1) beq(B1) lutstats

varsoc

varlmar, mlag(12)

** UNSTABLE

quietly: svar IRDJPYSPOT LVIX LCTR LER LSMJPY LSM if NI==1, exog(NIJPY LCTR_2NI LER_2NI IRDJPYSPOT_2NI LSM_2NI LSMJPY_2NI) lags(1) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDJPYSPOT LVIX LCTR LER LSMJPY LSM if NI==1, exog(NIJPY LCTR_3NI LER_3NI IRDJPYSPOT_3NI LSM_3NI LSMJPY_3NI) lags(1/2) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDJPYSPOT LVIX LCTR LER LSMJPY LSM if NI==1, exog(NIJPY LCTR_4NI LER_4NI IRDJPYSPOT_4NI LSM_4NI LSMJPY_4NI) lags(1/3) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDJPYSPOT LVIX LCTR LER LSMJPY LSM if NI==1, exog(NIJPY LCTR_5NI LER_5NI IRDJPYSPOT_5NI LSM_5NI LSMJPY_5NI) lags(1/4) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDJPYSPOT LVIX LCTR LER LSMJPY LSM if NI==1, exog(NIJPY LCTR_6NI LER_6NI IRDJPYSPOT_6NI LSM_6NI LSMJPY_6NI) lags(1/5) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDJPYSPOT LVIX LCTR LER LSMJPY LSM if NI==1, exog(NIJPY LCTR_7NI LER_7NI IRDJPYSPOT_7NI LSM_7NI LSMJPY_7NI) lags(1/6) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDJPYSPOT LVIX LCTR LER LSMJPY LSM if NI==1, exog(NIJPY LCTR_8NI LER_8NI IRDJPYSPOT_8NI LSM_8NI LSMJPY_8NI) lags(1/7) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDJPYSPOT LVIX LCTR LER LSMJPY LSM if NI==1, exog(NIJPY LCTR_9NI LER_9NI IRDJPYSPOT_9NI LSM_9NI LSMJPY_9NI) lags(1/8) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDJPYSPOT LVIX LCTR LER LSMJPY LSM if NI==1, exog(NIJPY LCTR_10NI LER_10NI IRDJPYSPOT_10NI LSM_10NI LSMJPY_10NI) lags(1/9) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

*********************************** STABLE (BEST)

quietly: svar IRDJPYSPOT LVIX LCTR LER LSMJPY LSM if NI==1, exog(NIJPY LCTR_11NI LER_11NI IRDJPYSPOT_11NI LSM_11NI LSMJPY_11NI) lags(1/10) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDJPYSPOT LVIX LCTR LER LSMJPY LSM if NI==1, exog(NIJPY LCTR_12NI LER_12NI IRDJPYSPOT_12NI LSM_12NI LSMJPY_12NI) lags(1/11) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDJPYSPOT LVIX LCTR LER LSMJPY LSM if NI==1, exog(NIJPY LCTR_13NI LER_13NI IRDJPYSPOT_13NI LSM_13NI LSMJPY_13NI) lags(1/12) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph
