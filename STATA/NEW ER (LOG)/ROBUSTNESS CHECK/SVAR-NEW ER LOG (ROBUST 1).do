clear all

log using "resultats_`c(current_date)'.log", replace

capture log

set more off

global data "C:\Papier-Guillaume\LATEST DATA AND ESTIMATIONS\CTF\Final version\NEW VERSION\STATA\NEW ER (LOG)\ROBUSTNESS CHECK"

cd "$data\"

import excel "C:\Papier-Guillaume\LATEST DATA AND ESTIMATIONS\CTF\Final version\NEW VERSION\STATA\CHF.xlsx", firstrow

format Obs %tw

tsset Obs

set matsize 11000

* LOG VARIABLES

gen LVIX = ln(VIX) 
gen LSM = ln(SM) 
gen LSMUSD = ln(SMUSD) 
gen LSMEUR = ln(SMEUR) 
gen LSMJPY = ln(SMJPY)
gen LSMGBP = ln(SMGBP) 
gen LUSDCHF = ln(USDCHF) 
gen LCHFJPY = ln(CHFJPY) 
gen LEURCHF = ln(EURCHF) 
gen LGBPCHF = ln(GBPCHF)

* FIRST DIFFERENCES

gen DLCTR = d.LCTR
gen DIRDUSDSPOT = d.IRDUSDSPOT
gen DIRDEURSPOT = d.IRDEURSPOT
gen DIRDJPYSPOT = d.IRDJPYSPOT
gen DIRDGBPSPOT = d.IRDGBPSPOT
gen DLVIX = d.LVIX
gen DLSM = d.SM 
gen DLSMUSD = d.SMUSD 
gen DLSMEUR = d.SMEUR 
gen DLSMJPY = d.SMJPY
gen DLSMGBP = d.SMGBP 
gen DLUSDCHF = d.USDCHF 
gen DLCHFJPY = d.CHFJPY 
gen DLEURCHF = d.EURCHF 
gen DLGBPCHF = d.GBPCHF

*Group of variables

global levelvar LCTR IRDUSDSPOT LVIX LSM LSMUSD IRDEURSPOT LSMEUR IRDJPYSPOT LSMJPY IRDGBPSPOT LSMGBP LUSDCHF LCHFJPY LEURCHF LGBPCHF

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

********************************************************************************



******************
******************
******************
* EXCLUDING LCTR *
******************
******************
******************



***************
*************NIUSD
***************
*IRDUSDSPOT LSMUSD LSM: I(1)*****
*5% CLEMIO*
*12 LAGS MAX*

set more off

matrix A1 = (1, 0, 0, 0, 0 \ ., 1, 0, 0, 0 \ ., ., 1, 0, 0 \ ., ., ., 1, 0 \ ., ., ., ., 1)

matrix B1 = (., 0, 0, 0, 0 \ 0, ., 0, 0, 0 \ 0, 0, ., 0, 0 \ 0, 0, 0, ., 0 \ 0, 0, 0, 0, .)

* GENERATE LAGS

foreach i of varlist $levelvar {
   forvalues j=1/13 {
    gen `i'_`j'NI=l`j'.`i' if NI==1
  }
}
*FIRST STEP (L2, LR; L1, FPE, AIC, HQIC, SBIC)

set more off

quietly: svar IRDUSDSPOT LVIX LUSDCHF LSMUSD LSM if NI==1, exog(USME) lags(1/12) small aeq(A1) beq(B1) lutstats

varlmar, mlag(12)
putexcel B3=matrix(r(lm)) using resultsNIUSD, sheet("ROBUST") modify

*SECOND STEP

varsoc
putexcel B3=matrix(r(stats)) using resultsNIUSD, sheet("LAG-LENGTH") modify

*********************************** STABLE BEST

quietly: svar IRDUSDSPOT LVIX LUSDCHF LSMUSD LSM if NI==1, exog(USME IRDUSDSPOT_3NI LSM_3NI LSMUSD_3NI) lags(1/2) small aeq(A1) beq(B1) lutstats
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

irf create NIUSD, set(newresults) step(40) bs replace

irf table sfevd, irf(NIUSD) impulse(IRDUSDSPOT LVIX LUSDCHF LSMUSD LSM) response(IRDUSDSPOT LVIX LUSDCHF LSMUSD LSM) noci std
irf table sirf, irf(NIUSD) impulse(IRDUSDSPOT LVIX LUSDCHF LSMUSD LSM) response(IRDUSDSPOT LVIX LUSDCHF LSMUSD LSM) nostd
irf table coirf, irf(NIUSD) impulse(IRDUSDSPOT LVIX LUSDCHF LSMUSD LSM) response(IRDUSDSPOT LVIX LUSDCHF LSMUSD LSM) nostd

***************
*************NIEUR
***************
*IRDEURSPOT EURCHF SMEUR SM: I(1)*****
*5% CLEMIO*
*12 LAGS MAX*

set more off

*FIRST STEP (L2, LR; L1, FPE, AIC, HQIC, SBIC)

quietly: svar IRDEURSPOT LVIX LEURCHF LSMEUR LSM if NI==1, lags(1/12) small aeq(A1) beq(B1) lutstats

varlmar, mlag(12)
putexcel B3=matrix(r(lm)) using resultsNIEUR, sheet("ROBUST") modify

*SECOND STEP

varsoc
putexcel B3=matrix(r(stats)) using resultsNIEUR, sheet("LAG-LENGTH") modify

*********************************** STABLE BEST

quietly: svar IRDEURSPOT LVIX LEURCHF LSMEUR LSM if NI==1, exog(LEURCHF_3NI IRDEURSPOT_3NI LSM_3NI LSMEUR_3NI) lags(1/2) small aeq(A1) beq(B1) lutstats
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

irf create NIEUR, step(40) bs replace

irf table sfevd, irf(NIEUR) impulse(IRDEURSPOT LVIX LEURCHF LSMEUR LSM) response(IRDEURSPOT LVIX LEURCHF LSMEUR LSM) noci std
irf table sirf, irf(NIEUR) impulse(IRDEURSPOT LVIX LEURCHF LSMEUR LSM) response(IRDEURSPOT LVIX LEURCHF LSMEUR LSM) nostd
irf table coirf, irf(NIEUR) impulse(IRDEURSPOT LVIX LEURCHF LSMEUR LSM) response(IRDEURSPOT LVIX LEURCHF LSMEUR LSM) nostd

***************
*************NIJPY (EXCLUDE, NEGATIVE INT. RATE!) -> FUN. CURRENCY
***************
*LCTR CHFJPY SMJPY SM: I(1)*****
*5% CLEMIO*
*12 LAGS MAX*

set more off

*FIRST STEP (L2, LR; L1, FPE, AIC, HQIC, SBIC)

quietly: svar IRDJPYSPOT LVIX LCHFJPY LSMJPY LSM if NI==1, exog(NIJPY) lags(1/12) small aeq(A1) beq(B1) lutstats

varlmar, mlag(12)
putexcel B3=matrix(r(lm)) using resultsNIJPY, sheet("ROBUST") modify

*SECOND STEP

varsoc
putexcel B3=matrix(r(stats)) using resultsNIJPY, sheet("LAG-LENGTH") modify

*********************************** STABLE BEST

quietly: svar IRDJPYSPOT LVIX LCHFJPY LSMJPY LSM if NI==1, exog(NIJPY LCHFJPY_3NI LSM_3NI LSMJPY_3NI) lags(1/2) small aeq(A1) beq(B1) lutstats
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

irf create NIJPY, step(40) bs replace

irf table sfevd, irf(NIJPY) impulse(IRDJPYSPOT LVIX LCHFJPY LSMJPY LSM) response(IRDJPYSPOT LVIX LCHFJPY LSMJPY LSM) noci std
irf table sirf, irf(NIJPY) impulse(IRDJPYSPOT LVIX LCHFJPY LSMJPY LSM) response(IRDJPYSPOT LVIX LCHFJPY LSMJPY LSM) nostd
irf table coirf, irf(NIJPY) impulse(IRDJPYSPOT LVIX LCHFJPY LSMJPY LSM) response(IRDJPYSPOT LVIX LCHFJPY LSMJPY LSM) nostd

***************
*************NIGBP
***************
*LCTR SMGBP SM: I(1)*****
*5% CLEMIO*
*12 LAGS MAX*

set more off

*FIRST STEP (L2, LR; L1, FPE, AIC, HQIC, SBIC)

quietly: svar IRDGBPSPOT LVIX LGBPCHF LSMGBP LSM if NI==1, exog(BREXIT) lags(1/12) small aeq(A1) beq(B1) lutstats

varlmar, mlag(12)
putexcel B3=matrix(r(lm)) using resultsNIGBP, sheet("ROBUST") modify

*SECOND STEP

varsoc
putexcel B3=matrix(r(stats)) using resultsNIGBP, sheet("LAG-LENGTH") modify

*********************************** STABLE BEST

quietly: svar IRDGBPSPOT LVIX LGBPCHF LSMGBP LSM if NI==1, exog(BREXIT LSM_2NI LSMGBP_2NI) lags(1) small aeq(A1) beq(B1) lutstats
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

irf create NIGBP, step(40) bs replace

irf table sfevd, irf(NIGBP) impulse(IRDGBPSPOT LVIX LGBPCHF LSMGBP LSM) response(IRDGBPSPOT LVIX LGBPCHF LSMGBP LSM) noci std
irf table sirf, irf(NIGBP) impulse(IRDGBPSPOT LVIX LGBPCHF LSMGBP LSM) response(IRDGBPSPOT LVIX LGBPCHF LSMGBP LSM) nostd
irf table coirf, irf(NIGBP) impulse(IRDGBPSPOT LVIX LGBPCHF LSMGBP LSM) response(IRDGBPSPOT LVIX LGBPCHF LSMGBP LSM) nostd

***
***

********************************************************************************
*******************************************************************************

save Granger.dta, replace

saveold Granger_stata13.dta, replace

save "$data\Granger.dta", replace

log close
