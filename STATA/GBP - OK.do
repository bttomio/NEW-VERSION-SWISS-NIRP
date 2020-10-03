****************************************************
*NI
****************************************************

* GBP

*LEVELS*
*TODA-YAMAMOTO APPROACH*
***************
*************NI
***************
*LCTR SMGBP SM: I(1)*****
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

quietly: svar IRDGBPSPOT VIX LCTR GBPCHF SMGBP SM if NI==1, lags(1/12) small aeq(A1) beq(B1) lutstats

varsoc

varlmar, mlag(12)

*********************************** STABLE (BEST)

quietly: svar IRDGBPSPOT VIX LCTR GBPCHF SMGBP SM if NI==1, exog(LCTR_2NI SM_2NI SMGBP_2NI) lags(1) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDGBPSPOT VIX LCTR GBPCHF SMGBP SM if NI==1, exog(LCTR_3NI SM_3NI SMGBP_3NI) lags(1/2) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

****************************************************
*NI
****************************************************

* USING BREXIT AS AN EXOG 

*LEVELS*
*TODA-YAMAMOTO APPROACH*
***************
*************NI
***************
*LCTR ER SMGBP SM: I(1)*****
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

quietly: svar IRDGBPSPOT VIX LCTR ER SMGBP SM if NI==1, exog(BREXIT) lags(1/12) small aeq(A1) beq(B1) lutstats

varsoc

varlmar, mlag(12)

*********************************** STABLE (BEST)

quietly: svar IRDGBPSPOT VIX LCTR ER SMGBP SM if NI==1, exog(BREXIT LCTR_2NI ER_2NI SM_2NI SMGBP_2NI) lags(1) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph

** UNSTABLE

quietly: svar IRDGBPSPOT VIX LCTR ER SMGBP SM if NI==1, exog(BREXIT LCTR_3NI ER_3NI SM_3NI SMGBP_3NI) lags(1/2) small aeq(A1) beq(B1) lutstats

set more off

varstable, graph
