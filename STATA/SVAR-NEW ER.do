clear all

log using "resultats_`c(current_date)'.log", replace

capture log

set more off

global data "C:\Papier-Guillaume\LATEST DATA AND ESTIMATIONS\CTF\Final version\NEW VERSION\STATA\NEW ER\"

cd "$data\"

import excel "C:\Papier-Guillaume\LATEST DATA AND ESTIMATIONS\CTF\Final version\NEW VERSION\STATA\CHF.xlsx", firstrow

format Obs %tw

tsset Obs

set matsize 11000

*Group of variables

global levelvar CTD ER LCTR IRDUSDSPOT VIX SM SMUSD EER IRDEURSPOT SMEUR EURVIX IRDJPYSPOT SMJPY IRDGBPSPOT SMGBP USDCHF CHFJPY EURCHF GBPCHF

*Generate time dummy, following changes in IR (Switzerland, SNB)

*NI dummy is equal to one in the period of negative interest rates (23 December 
*> 2014, onwards). There is also a restriction in the data due to the Covid-19 crisis

gen NI=(Obs>=1321)

* COVID crisis

gen CC=(Obs>=1594)

*USME dummy is equal to one to the recent ME in the U.S.

gen USME=(Obs>=1562)

* ZLBEUR is equal to one when IR reaches 0 (ECB)

gen ZLBEUR=(Obs>=1386)

* EURPEG is equal to one when the Swiss franc was pegged to the euro (6 September 2011 to 15 January 2015)

gen EURPEG=(Obs>=1149 & Obs<=1324)

gen NOEURPEG=(Obs>=1325)

* NIJPY is equal to one when the BOJ placed a NIRP

gen NIJPY=(Obs>=1413)

* ZLBGBP

gen ZLBGBP=(Obs>=1406 & Obs<=1470)

* BREXIT (effective date)

gen BREXIT=(Obs>=1588)

***Unit root tests

** CLEMIO*****

* USD

clemio1 USDCHF if NI==1
putexcel B2=rscalars using results, sheet("CLEMIO") modify

clemio1 LCTR if NI==1
putexcel C2=rscalars using results, sheet("CLEMIO") modify

clemio1 IRDUSDSPOT if NI==1
putexcel D2=rscalars using results, sheet("CLEMIO") modify

clemio1 VIX if NI==1
putexcel E2=rscalars using results, sheet("CLEMIO") modify

clemio1 SM
putexcel F2=rscalars using results, sheet("CLEMIO") modify

clemio1 SMUSD if NI==1
putexcel G2=rscalars using results, sheet("CLEMIO") modify

* EUR

clemio1 EURCHF if NI==1
putexcel B11=rscalars using results, sheet("CLEMIO") modify

clemio1 LCTR if NI==1
putexcel C11=rscalars using results, sheet("CLEMIO") modify

clemio1 IRDEURSPOT if NI==1
putexcel D11=rscalars using results, sheet("CLEMIO") modify

clemio1 VIX if NI==1
putexcel E11=rscalars using results, sheet("CLEMIO") modify

clemio1 SM
putexcel F11=rscalars using results, sheet("CLEMIO") modify

clemio1 SMEUR if NI==1
putexcel G11=rscalars using results, sheet("CLEMIO") modify

* JPY

clemio1 CHFJPY if NI==1
putexcel B20=rscalars using results, sheet("CLEMIO") modify

clemio1 LCTR if NI==1
putexcel C20=rscalars using results, sheet("CLEMIO") modify

clemio1 IRDJPYSPOT if NI==1
putexcel D20=rscalars using results, sheet("CLEMIO") modify

clemio1 VIX if NI==1
putexcel E20=rscalars using results, sheet("CLEMIO") modify

clemio1 SM
putexcel F20=rscalars using results, sheet("CLEMIO") modify

clemio1 SMJPY if NI==1
putexcel G20=rscalars using results, sheet("CLEMIO") modify

* GBP

clemio1 GBPCHF if NI==1
putexcel B29=rscalars using results, sheet("CLEMIO") modify

clemio1 LCTR if NI==1
putexcel C29=rscalars using results, sheet("CLEMIO") modify

clemio1 IRDGBPSPOT if NI==1
putexcel D29=rscalars using results, sheet("CLEMIO") modify

clemio1 VIX if NI==1
putexcel E29=rscalars using results, sheet("CLEMIO") modify

clemio1 SM
putexcel F29=rscalars using results, sheet("CLEMIO") modify

clemio1 SMGBP if NI==1
putexcel G29=rscalars using results, sheet("CLEMIO") modify

* TRYING ALTERNATIVES

clemio1 CTD if NI==1
putexcel B38=rscalars using results, sheet("CLEMIO") modify

clemio1 ER if NI==1
putexcel C38=rscalars using results, sheet("CLEMIO") modify

clemio1 EER if NI==1
putexcel D38=rscalars using results, sheet("CLEMIO") modify

** CLEMAO*****

* US

clemao1 ER if NI==1
putexcel B2=rscalars using results, sheet("CLEMAO") modify

clemao1 LCTR if NI==1
putexcel C2=rscalars using results, sheet("CLEMAO") modify

clemao1 IRDUSDSPOT if NI==1
putexcel D2=rscalars using results, sheet("CLEMAO") modify

clemao1 VIX if NI==1
putexcel E2=rscalars using results, sheet("CLEMAO") modify

clemao1 SM
putexcel F2=rscalars using results, sheet("CLEMAO") modify

clemao1 SMUSD if NI==1
putexcel G2=rscalars using results, sheet("CLEMAO") modify

* EUR

clemao1 EER if NI==1
putexcel B11=rscalars using results, sheet("CLEMAO") modify

clemao1 LCTR if NI==1
putexcel C11=rscalars using results, sheet("CLEMAO") modify

clemao1 IRDEURSPOT if NI==1
putexcel D11=rscalars using results, sheet("CLEMAO") modify

clemao1 VIX if NI==1
putexcel E11=rscalars using results, sheet("CLEMAO") modify

clemao1 SM
putexcel F11=rscalars using results, sheet("CLEMAO") modify

clemao1 SMEUR if NI==1
putexcel G11=rscalars using results, sheet("CLEMAO") modify

*B10 / B18 (OTHER MODELS)

*Descriptive statistics

set more off

su ER if NI==1, detail 
putexcel B3=rscalars using results, sheet("DESC STATS") modify

su LCTR if NI==1, detail 
putexcel C3=rscalars using results, sheet("DESC STATS") modify

su IRDUSDSPOT if NI==1, detail 
putexcel D3=rscalars using results, sheet("DESC STATS") modify

su VIX if NI==1, detail 
putexcel E3=rscalars using results, sheet("DESC STATS") modify

su SM if NI==1, detail 
putexcel F3=rscalars using results, sheet("DESC STATS") modify

su SMUSD if NI==1, detail 
putexcel G3=rscalars using results, sheet("DESC STATS") modify

su EER if NI==1, detail 
putexcel H3=rscalars using results, sheet("DESC STATS") modify

su IRDEURSPOT if NI==1, detail 
putexcel I3=rscalars using results, sheet("DESC STATS") modify

su SMEUR if NI==1, detail 
putexcel J3=rscalars using results, sheet("DESC STATS") modify

su IRDEURSPOT if NI==1, detail 
putexcel I3=rscalars using results, sheet("DESC STATS") modify

su SMEUR if NI==1, detail 
putexcel J3=rscalars using results, sheet("DESC STATS") modify

su IRDEURSPOT if NI==1, detail 
putexcel I3=rscalars using results, sheet("DESC STATS") modify

su SMEUR if NI==1, detail 
putexcel J3=rscalars using results, sheet("DESC STATS") modify

sum $levelvar

*Correlation matrix

pwcorr $levelvar, sig

********************************************************************************

***************
*************NIUSD
***************
*IRDUSDSPOT LCTR SMUSD SM: I(1)*****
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
*FIRST STEP (L2, LR; L1, FPE, AIC, HQIC, SBIC)

quietly: svar IRDUSDSPOT VIX LCTR USDCHF SMUSD SM if NI==1, exog(USME) lags(1/12) small aeq(A1) beq(B1) lutstats

quietly: varlmar, mlag(12)
putexcel B3=matrix(r(lm)) using resultsNIUSD, sheet("ROBUST") modify

*SECOND STEP

quietly: varsoc
putexcel B3=matrix(r(stats)) using resultsNIUSD, sheet("LAG-LENGTH") modify

*********************************** STABLE BEST

quietly: svar IRDUSDSPOT VIX LCTR USDCHF SMUSD SM if NI==1, exog(USME LCTR_3NI IRDUSDSPOT_3NI SM_3NI SMUSD_3NI) lags(1/2) small aeq(A1) beq(B1) lutstats
putexcel A1=matrix(e(A), names) using resultsNIUSD, sheet("SVAR-MATRICES") modify
putexcel A1=matrix(r(table), names) using resultsNIUSD, sheet("SVAR-MATRICES-NIUSD") modify

vargranger
putexcel C3=matrix(r(gstats)) using resultsNIUSD, sheet("GRANGER_NIUSD") modify

varwle
putexcel C3=matrix(r(p)) using resultsNIUSD, sheet("VARWLE_NIUSD") modify

varstable, graph
graph save Graph "$data\CHF - NIUSD - Stability.gph", replace
graph export "$data\CHF - NIUSD - Stability.pdf", as(pdf) replace

*THIRD STEP

irf create NIUSD, set(newresults) step(20) bs replace

irf graph sirf, xlabel(0(4)20) irf(NIUSD) yline(0,lcolor(black)) byopts(yrescale) response(LCTR)
graph save Graph "$data\CHF - NIUSD - SIRF - Response CT.gph", replace
graph export "$data\CHF - NIUSD - SIRF - Response CT.pdf", as(pdf) replace

irf graph sirf, xlabel(0(4)20) irf(NIUSD) yline(0,lcolor(black)) byopts(yrescale) impulse(LCTR)
graph save Graph "$data\CHF - NIUSD - SIRF - Impulse CT.gph", replace
graph export "$data\CHF - NIUSD - SIRF - Impulse CT.pdf", as(pdf) replace

irf graph coirf, xlabel(0(4)20) irf(NIUSD) yline(0,lcolor(black)) byopts(yrescale) response(LCTR)
graph save Graph "$data\CHF - NIUSD - COIRF - Response CT.gph", replace
graph export "$data\CHF - NIUSD - COIRF - Response CT.pdf", as(pdf) replace

irf graph coirf, xlabel(0(4)20) irf(NIUSD) yline(0,lcolor(black)) byopts(yrescale) impulse(LCTR)
graph save Graph "$data\CHF - NIUSD - COIRF - Impulse CT.gph", replace
graph export "$data\CHF - NIUSD - COIRF - Impulse CT.pdf", as(pdf) replace

irf table sfevd, irf(NIUSD) impulse(IRDUSDSPOT VIX LCTR USDCHF SMUSD SM) response(IRDUSDSPOT VIX LCTR USDCHF SMUSD SM) noci std

***************
*************NIEUR
***************
*IRDEURSPOT LCTR EURCHF SMEUR SM: I(1)*****
*5% CLEMIO*
*12 LAGS MAX*

set more off

matrix A1 = (1, 0, 0, 0, 0, 0 \ ., 1, 0, 0, 0, 0 \ ., ., 1, 0, 0, 0 \ ., ., ., 1, 0, 0 \ ., ., ., ., 1, 0 \ ., ., ., ., ., 1)

matrix B1 = (., 0, 0, 0, 0, 0 \ 0, ., 0, 0, 0, 0 \ 0, 0, ., 0, 0, 0 \ 0, 0, 0, ., 0, 0 \ 0, 0, 0, 0, ., 0 \ 0, 0, 0, 0, 0, .)

*FIRST STEP (L2, LR; L1, FPE, AIC, HQIC, SBIC)

quietly: svar IRDEURSPOT VIX LCTR EURCHF SMEUR SM if NI==1, lags(1/12) small aeq(A1) beq(B1) lutstats

quietly: varlmar, mlag(12)
putexcel B3=matrix(r(lm)) using resultsNIEUR, sheet("ROBUST") modify

*SECOND STEP

quietly: varsoc
putexcel B3=matrix(r(stats)) using resultsNIEUR, sheet("LAG-LENGTH") modify

*********************************** STABLE BEST

quietly: svar IRDEURSPOT VIX LCTR EURCHF SMEUR SM if NI==1, exog(LCTR_3NI EURCHF_3NI IRDEURSPOT_3NI SM_3NI SMEUR_3NI) lags(1/2) small aeq(A1) beq(B1) lutstats
putexcel A1=matrix(e(A), names) using resultsNIEUR, sheet("SVAR-MATRICES") modify
putexcel A1=matrix(r(table), names) using resultsNIEUR, sheet("SVAR-MATRICES-NIEUR") modify

vargranger
putexcel C3=matrix(r(gstats)) using resultsNIEUR, sheet("GRANGER_NIEUR") modify

varwle
putexcel C3=matrix(r(p)) using resultsNIEUR, sheet("VARWLE_NIEUR") modify

varstable, graph
graph save Graph "$data\CHF - NIEUR - Stability.gph", replace
graph export "$data\CHF - NIEUR - Stability.pdf", as(pdf) replace

*THIRD STEP

irf create NIEUR, step(20) bs replace

irf graph sirf, xlabel(0(4)20) irf(NIEUR) yline(0,lcolor(black)) byopts(yrescale) response(LCTR)
graph save Graph "$data\CHF - NIEUR - SIRF - Response CT.gph", replace
graph export "$data\CHF - NIEUR - SIRF - Response CT.pdf", as(pdf) replace

irf graph sirf, xlabel(0(4)20) irf(NIEUR) yline(0,lcolor(black)) byopts(yrescale) impulse(LCTR)
graph save Graph "$data\CHF - NIEUR - SIRF - Impulse CT.gph", replace
graph export "$data\CHF - NIEUR - SIRF - Impulse CT.pdf", as(pdf) replace

irf graph coirf, xlabel(0(4)20) irf(NIEUR) yline(0,lcolor(black)) byopts(yrescale) response(LCTR)
graph save Graph "$data\CHF - NIEUR - COIRF - Response CT.gph", replace
graph export "$data\CHF - NIEUR - COIRF - Response CT.pdf", as(pdf) replace

irf graph coirf, xlabel(0(4)20) irf(NIEUR) yline(0,lcolor(black)) byopts(yrescale) impulse(LCTR)
graph save Graph "$data\CHF - NIEUR - COIRF - Impulse CT.gph", replace
graph export "$data\CHF - NIEUR - COIRF - Impulse CT.pdf", as(pdf) replace

irf table sfevd, irf(NIEUR) impulse(IRDEURSPOT VIX LCTR EURCHF SMEUR SM) response(IRDEURSPOT VIX LCTR EURCHF SMEUR SM) noci std

***************
*************NIJPY (EXCLUDE, NEGATIVE INT. RATE!) -> FUN. CURRENCY
***************
*LCTR CHFJPY SMJPY SM: I(1)*****
*5% CLEMIO*
*12 LAGS MAX*

set more off

matrix A1 = (1, 0, 0, 0, 0, 0 \ ., 1, 0, 0, 0, 0 \ ., ., 1, 0, 0, 0 \ ., ., ., 1, 0, 0 \ ., ., ., ., 1, 0 \ ., ., ., ., ., 1)

matrix B1 = (., 0, 0, 0, 0, 0 \ 0, ., 0, 0, 0, 0 \ 0, 0, ., 0, 0, 0 \ 0, 0, 0, ., 0, 0 \ 0, 0, 0, 0, ., 0 \ 0, 0, 0, 0, 0, .)

*FIRST STEP (L2, LR; L1, FPE, AIC, HQIC, SBIC)

quietly: svar IRDJPYSPOT VIX LCTR CHFJPY SMJPY SM if NI==1, exog(NIJPY) lags(1/12) small aeq(A1) beq(B1) lutstats

quietly: varlmar, mlag(12)
putexcel B3=matrix(r(lm)) using resultsNIJPY, sheet("ROBUST") modify

*SECOND STEP

quietly: varsoc
putexcel B3=matrix(r(stats)) using resultsNIJPY, sheet("LAG-LENGTH") modify

*********************************** STABLE BEST

quietly: svar IRDJPYSPOT VIX LCTR CHFJPY SMJPY SM if NI==1, exog(NIJPY LCTR_3NI CHFJPY_3NI SM_3NI SMJPY_3NI) lags(1/2) small aeq(A1) beq(B1) lutstats
putexcel A1=matrix(e(A), names) using resultsNIJPY, sheet("SVAR-MATRICES") modify
putexcel A1=matrix(r(table), names) using resultsNIJPY, sheet("SVAR-MATRICES-NIJPY") modify

vargranger
putexcel C3=matrix(r(gstats)) using resultsNIJPY, sheet("GRANGER_NIJPY") modify

varwle
putexcel C3=matrix(r(p)) using resultsNIJPY, sheet("VARWLE_NIJPY") modify

varstable, graph
graph save Graph "$data\CHF - NIJPY - Stability.gph", replace
graph export "$data\CHF - NIJPY - Stability.pdf", as(pdf) replace

*THIRD STEP

irf create NIJPY, step(20) bs replace

irf graph sirf, xlabel(0(4)20) irf(NIJPY) yline(0,lcolor(black)) byopts(yrescale) response(LCTR)
graph save Graph "$data\CHF - NIJPY - SIRF - Response CT.gph", replace
graph export "$data\CHF - NIJPY - SIRF - Response CT.pdf", as(pdf) replace

irf graph sirf, xlabel(0(4)20) irf(NIJPY) yline(0,lcolor(black)) byopts(yrescale) impulse(LCTR)
graph save Graph "$data\CHF - NIJPY - SIRF - Impulse CT.gph", replace
graph export "$data\CHF - NIJPY - SIRF - Impulse CT.pdf", as(pdf) replace

irf graph coirf, xlabel(0(4)20) irf(NIJPY) yline(0,lcolor(black)) byopts(yrescale) response(LCTR)
graph save Graph "$data\CHF - NIJPY - COIRF - Response CT.gph", replace
graph export "$data\CHF - NIJPY - COIRF - Response CT.pdf", as(pdf) replace

irf graph coirf, xlabel(0(4)20) irf(NIJPY) yline(0,lcolor(black)) byopts(yrescale) impulse(LCTR)
graph save Graph "$data\CHF - NIJPY - COIRF - Impulse CT.gph", replace
graph export "$data\CHF - NIJPY - COIRF - Impulse CT.pdf", as(pdf) replace

irf table sfevd, irf(NIJPY) impulse(IRDJPYSPOT VIX LCTR CHFJPY SMJPY SM) response(IRDJPYSPOT VIX LCTR CHFJPY SMJPY SM) noci std

***************
*************NIGBP
***************
*LCTR SMGBP SM: I(1)*****
*5% CLEMIO*
*12 LAGS MAX*

set more off

matrix A1 = (1, 0, 0, 0, 0, 0 \ ., 1, 0, 0, 0, 0 \ ., ., 1, 0, 0, 0 \ ., ., ., 1, 0, 0 \ ., ., ., ., 1, 0 \ ., ., ., ., ., 1)

matrix B1 = (., 0, 0, 0, 0, 0 \ 0, ., 0, 0, 0, 0 \ 0, 0, ., 0, 0, 0 \ 0, 0, 0, ., 0, 0 \ 0, 0, 0, 0, ., 0 \ 0, 0, 0, 0, 0, .)

*FIRST STEP (L2, LR; L1, FPE, AIC, HQIC, SBIC)

quietly: svar IRDGBPSPOT VIX LCTR GBPCHF SMGBP SM if NI==1, exog(BREXIT) lags(1/12) small aeq(A1) beq(B1) lutstats

quietly: varlmar, mlag(12)
putexcel B3=matrix(r(lm)) using resultsNIGBP, sheet("ROBUST") modify

*SECOND STEP

quietly: varsoc
putexcel B3=matrix(r(stats)) using resultsNIGBP, sheet("LAG-LENGTH") modify

*********************************** STABLE BEST

quietly: svar IRDGBPSPOT VIX LCTR GBPCHF SMGBP SM if NI==1, exog(BREXIT LCTR_2NI SM_2NI SMGBP_2NI) lags(1) small aeq(A1) beq(B1) lutstats
putexcel A1=matrix(e(A), names) using resultsNIGBP, sheet("SVAR-MATRICES") modify
putexcel A1=matrix(r(table), names) using resultsNIGBP, sheet("SVAR-MATRICES-NIGBP") modify

vargranger
putexcel C3=matrix(r(gstats)) using resultsNIGBP, sheet("GRANGER_NIGBP") modify

varwle
putexcel C3=matrix(r(p)) using resultsNIGBP, sheet("VARWLE_NIGBP") modify

varstable, graph
graph save Graph "$data\CHF - NIGBP - Stability.gph", replace
graph export "$data\CHF - NIGBP - Stability.pdf", as(pdf) replace

*THIRD STEP

irf create NIGBP, step(20) bs replace

irf graph sirf, xlabel(0(4)20) irf(NIGBP) yline(0,lcolor(black)) byopts(yrescale) response(LCTR)
graph save Graph "$data\CHF - NIGBP - SIRF - Response CT.gph", replace
graph export "$data\CHF - NIGBP - SIRF - Response CT.pdf", as(pdf) replace

irf graph sirf, xlabel(0(4)20) irf(NIGBP) yline(0,lcolor(black)) byopts(yrescale) impulse(LCTR)
graph save Graph "$data\CHF - NIGBP - SIRF - Impulse CT.gph", replace
graph export "$data\CHF - NIGBP - SIRF - Impulse CT.pdf", as(pdf) replace

irf graph coirf, xlabel(0(4)20) irf(NIGBP) yline(0,lcolor(black)) byopts(yrescale) response(LCTR)
graph save Graph "$data\CHF - NIGBP - COIRF - Response CT.gph", replace
graph export "$data\CHF - NIGBP - COIRF - Response CT.pdf", as(pdf) replace

irf graph coirf, xlabel(0(4)20) irf(NIGBP) yline(0,lcolor(black)) byopts(yrescale) impulse(LCTR)
graph save Graph "$data\CHF - NIGBP - COIRF - Impulse CT.gph", replace
graph export "$data\CHF - NIGBP - COIRF - Impulse CT.pdf", as(pdf) replace

irf table sfevd, irf(NIGBP) impulse(IRDGBPSPOT VIX LCTR GBPCHF SMGBP SM) response(IRDGBPSPOT VIX LCTR GBPCHF SMGBP SM) noci std

***
***

* Combine IRFs

* IMPULSE - LCTR

irf cgraph (NIUSD LCTR USDCHF sirf) (NIEUR LCTR EURCHF sirf) (NIGBP LCTR GBPCHF sirf) (NIJPY LCTR CHFJPY sirf)
graph save Graph "$data\CHF - ALL - SIRF - Impulse CT - Response ER.gph", replace
graph export "$data\CHF - ALL - SIRF - Impulse CT - Response ER.pdf", as(pdf) replace

irf cgraph (NIUSD LCTR USDCHF coirf) (NIEUR LCTR EURCHF coirf) (NIGBP LCTR GBPCHF coirf) (NIJPY LCTR CHFJPY coirf)
graph save Graph "$data\CHF - ALL - COIRF - Impulse CT - Response ER.gph", replace
graph export "$data\CHF - ALL - COIRF - Impulse CT - Response ER.pdf", as(pdf) replace

irf cgraph (NIUSD LCTR SM sirf) (NIEUR LCTR SM sirf) (NIGBP LCTR SM sirf) (NIJPY LCTR SM sirf)
graph save Graph "$data\CHF - ALL - SIRF - Impulse CT - Response SM.gph", replace
graph export "$data\CHF - ALL - SIRF - Impulse CT - Response SM.pdf", as(pdf) replace

irf cgraph (NIUSD LCTR SM coirf) (NIEUR LCTR SM coirf) (NIGBP LCTR SM coirf) (NIJPY LCTR SM coirf)
graph save Graph "$data\CHF - ALL - COIRF - Impulse CT - Response SM.gph", replace
graph export "$data\CHF - ALL - COIRF - Impulse CT - Response SM.pdf", as(pdf) replace

irf cgraph (NIUSD LCTR SMUSD sirf) (NIEUR LCTR SMEUR sirf) (NIGBP LCTR SMGBP sirf) (NIJPY LCTR SMJPY sirf)
graph save Graph "$data\CHF - ALL - SIRF - Impulse CT - Response FSM.gph", replace
graph export "$data\CHF - ALL - SIRF - Impulse CT - Response FSM.pdf", as(pdf) replace

irf cgraph (NIUSD LCTR SMUSD coirf) (NIEUR LCTR SMEUR coirf) (NIGBP LCTR SMGBP coirf) (NIJPY LCTR SMJPY coirf)
graph save Graph "$data\CHF - ALL - COIRF - Impulse CT - Response FSM.gph", replace
graph export "$data\CHF - ALL - COIRF - Impulse CT - Response FSM.pdf", as(pdf) replace

irf cgraph (NIUSD LCTR VIX sirf) (NIEUR LCTR VIX sirf) (NIGBP LCTR VIX sirf) (NIJPY LCTR VIX sirf)
graph save Graph "$data\CHF - ALL - SIRF - Impulse CT - Response VIX.gph", replace
graph export "$data\CHF - ALL - SIRF - Impulse CT - Response VIX.pdf", as(pdf) replace

irf cgraph (NIUSD LCTR VIX coirf) (NIEUR LCTR VIX coirf) (NIGBP LCTR VIX coirf) (NIJPY LCTR VIX coirf)
graph save Graph "$data\CHF - ALL - COIRF - Impulse CT - Response VIX.gph", replace
graph export "$data\CHF - ALL - COIRF - Impulse CT - Response VIX.pdf", as(pdf) replace

irf cgraph (NIUSD LCTR IRDUSDSPOT sirf) (NIEUR LCTR IRDEURSPOT sirf) (NIGBP LCTR IRDGBPSPOT sirf) (NIJPY LCTR IRDJPYSPOT sirf)
graph save Graph "$data\CHF - ALL - SIRF - Impulse CT - Response IRD.gph", replace
graph export "$data\CHF - ALL - SIRF - Impulse CT - Response IRD.pdf", as(pdf) replace

irf cgraph (NIUSD LCTR IRDUSDSPOT coirf) (NIEUR LCTR IRDEURSPOT coirf) (NIGBP LCTR IRDGBPSPOT coirf) (NIJPY LCTR IRDJPYSPOT coirf)
graph save Graph "$data\CHF - ALL - COIRF - Impulse CT - Response IRD.gph", replace
graph export "$data\CHF - ALL - COIRF - Impulse CT - Response IRD.pdf", as(pdf) replace

* RESPONSE - LCTR

irf cgraph (NIUSD USDCHF LCTR sirf) (NIEUR EURCHF LCTR sirf) (NIGBP GBPCHF LCTR sirf) (NIJPY CHFJPY LCTR sirf)
graph save Graph "$data\CHF - ALL - SIRF - Impulse ER - Response CT.gph", replace
graph export "$data\CHF - ALL - SIRF - Impulse ER - Response CT.pdf", as(pdf) replace

irf cgraph (NIUSD USDCHF LCTR coirf) (NIEUR EURCHF LCTR coirf) (NIGBP GBPCHF LCTR coirf) (NIJPY CHFJPY LCTR coirf)
graph save Graph "$data\CHF - ALL - COIRF - Impulse ER - Response CT.gph", replace
graph export "$data\CHF - ALL - COIRF - Impulse ER - Response CT.pdf", as(pdf) replace

irf cgraph (NIUSD SM LCTR sirf) (NIEUR SM LCTR sirf) (NIGBP SM LCTR sirf) (NIJPY SM LCTR sirf)
graph save Graph "$data\CHF - ALL - SIRF - Impulse SM - Response CT.gph", replace
graph export "$data\CHF - ALL - SIRF - Impulse SM - Response CT.pdf", as(pdf) replace

irf cgraph (NIUSD SM LCTR coirf) (NIEUR SM LCTR coirf) (NIGBP SM LCTR coirf) (NIJPY SM LCTR coirf)
graph save Graph "$data\CHF - ALL - COIRF - Impulse SM - Response CT.gph", replace
graph export "$data\CHF - ALL - COIRF - Impulse SM - Response CT.pdf", as(pdf) replace

irf cgraph (NIUSD SMUSD LCTR sirf) (NIEUR SMEUR LCTR sirf) (NIGBP SMGBP LCTR sirf) (NIJPY SMJPY LCTR sirf)
graph save Graph "$data\CHF - ALL - SIRF - Impulse FSM - Response CT.gph", replace
graph export "$data\CHF - ALL - SIRF - Impulse FSM - Response CT.pdf", as(pdf) replace

irf cgraph (NIUSD SMUSD LCTR coirf) (NIEUR SMEUR LCTR coirf) (NIGBP SMGBP LCTR coirf) (NIJPY SMJPY LCTR coirf)
graph save Graph "$data\CHF - ALL - COIRF - Impulse FSM - Response CT.gph", replace
graph export "$data\CHF - ALL - COIRF - Impulse FSM - Response CT.pdf", as(pdf) replace

irf cgraph (NIUSD VIX LCTR sirf) (NIEUR VIX LCTR sirf) (NIGBP VIX LCTR sirf) (NIJPY VIX LCTR sirf)
graph save Graph "$data\CHF - ALL - SIRF - Impulse CT - Response VIX.gph", replace
graph export "$data\CHF - ALL - SIRF - Impulse CT - Response VIX.pdf", as(pdf) replace

irf cgraph (NIUSD VIX LCTR coirf) (NIEUR VIX LCTR coirf) (NIGBP VIX LCTR coirf) (NIJPY VIX LCTR coirf)
graph save Graph "$data\CHF - ALL - COIRF - Impulse CT - Response VIX.gph", replace
graph export "$data\CHF - ALL - COIRF - Impulse CT - Response VIX.pdf", as(pdf) replace

irf cgraph (NIUSD IRDUSDSPOT LCTR sirf) (NIEUR IRDEURSPOT LCTR sirf) (NIGBP IRDGBPSPOT LCTR sirf) (NIJPY IRDJPYSPOT LCTR sirf)
graph save Graph "$data\CHF - ALL - SIRF - Impulse IRD - Response CT.gph", replace
graph export "$data\CHF - ALL - SIRF - Impulse IRD - Response CT.pdf", as(pdf) replace

irf cgraph (NIUSD IRDUSDSPOT LCTR coirf) (NIEUR IRDEURSPOT LCTR coirf) (NIGBP IRDGBPSPOT LCTR coirf) (NIJPY IRDJPYSPOT LCTR coirf)
graph save Graph "$data\CHF - ALL - COIRF - Impulse IRD - Response CT.gph", replace
graph export "$data\CHF - ALL - COIRF - Impulse IRD - Response CT.pdf", as(pdf) replace

*quietly: gr combine "CHF - PI - Stability.gph" "CHF - NI - Stability.gph", ycommon saving(CHF_Stability_all, replace)
*quietly: graph export "CHF_Stability_all.pdf", replace

********************************************************************************
*******************************************************************************

save Granger.dta, replace

saveold Granger_stata13.dta, replace

save "$data\Granger.dta", replace

log close
