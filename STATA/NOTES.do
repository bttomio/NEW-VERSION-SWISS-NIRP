RESULTS ARE GOOD USING:
quietly: svar IRDUSDSPOT VIX LCTR ER SMUSD SM if NI==1, exog(USME) lags(1/12) small aeq(A1) beq(B1) lutstats
quietly: svar IRDEURSPOT VIX LCTR ER SMEUR SM if NI==1, exog(ZLBEUR) lags(1/12) small aeq(A1) beq(B1) lutstats
quietly: svar IRDJPYSPOT VIX LCTR ER SMJPY SM if NI==1, exog(NIJPY) lags(1/12) small aeq(A1) beq(B1) lutstats
quietly: svar IRDGBPSPOT VIX LCTR ER SMGBP SM if NI==1, lags(1/12) small aeq(A1) beq(B1) lutstats

quietly: svar IRDUSDSPOT VIX LCTR ER SMUSD SM if NI==1, exog(USME LCTR_3NI ER_3NI IRDUSDSPOT_3NI SM_3NI SMUSD_3NI) lags(1/2) small aeq(A1) beq(B1) lutstats
quietly: svar IRDEURSPOT VIX LCTR ER SMEUR SM if NI==1, exog(ZLBEUR LCTR_3NI ER_3NI IRDEURSPOT_3NI SM_3NI SMEUR_3NI) lags(1/2) small aeq(A1) beq(B1) lutstats
quietly: svar IRDJPYSPOT VIX LCTR ER SMJPY SM if NI==1, exog(NIJPY LCTR_3NI ER_3NI SM_3NI SMJPY_3NI) lags(1/2) small aeq(A1) beq(B1) lutstats
quietly: svar IRDGBPSPOT VIX LCTR ER SMGBP SM if NI==1, exog(LCTR_2NI ER_2NI SM_2NI SMGBP_2NI) lags(1) small aeq(A1) beq(B1) lutstats

NEW TRY USING CTD INSTEAD OF LCTR:
