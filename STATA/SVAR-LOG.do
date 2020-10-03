clear all

log using "resultats_`c(current_date)'.log", replace

capture log

set more off

global data "C:\Papier-Guillaume\LATEST DATA AND ESTIMATIONS\CTF\Final version\NEW VERSION\STATA\"

cd "$data\"

import excel "C:\Papier-Guillaume\LATEST DATA AND ESTIMATIONS\CTF\Final version\NEW VERSION\STATA\CHF.xlsx", firstrow

format Obs %tw

tsset Obs

set matsize 11000

*Group of variables

global levelvar CTD LER LCTR IRDUSDSPOT LVIX LSM LSMUSD LEER IRDEURSPOT LSMEUR LEURVIX IRDJPYSPOT LSMJPY IRDGBPSPOT LSMGBP

* Change variables

gen LER = ln(ER)

gen LEER = ln(EER)

gen LVIX = ln(VIX)

gen LEURVIX = ln(EURVIX)

gen LSM = ln(SM)

gen LSMUSD = ln(SMUSD)

gen LSMEUR = ln(SMEUR)

gen LSMJPY = ln(SMJPY)

gen LSMGBP = ln(SMGBP)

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

* NIJPY is equal to one when the BOJ placed a NIRP

gen NIJPY=(Obs>=1413)

* ZLBGBP

gen ZLBGBP=(Obs>=1406 & Obs<=1470)

***Unit root tests

** CLEMIO*****

* USD

clemio1 LER if NI==1
putexcel B2=rscalars using results, sheet("CLEMIO") modify

clemio1 LCTR if NI==1
putexcel C2=rscalars using results, sheet("CLEMIO") modify

clemio1 IRDUSDSPOT if NI==1
putexcel D2=rscalars using results, sheet("CLEMIO") modify

clemio1 LVIX if NI==1
putexcel E2=rscalars using results, sheet("CLEMIO") modify

clemio1 LSM
putexcel F2=rscalars using results, sheet("CLEMIO") modify

clemio1 LSMUSD if NI==1
putexcel G2=rscalars using results, sheet("CLEMIO") modify

* EUR

clemio1 LER if NI==1
putexcel B11=rscalars using results, sheet("CLEMIO") modify

clemio1 LCTR if NI==1
putexcel C11=rscalars using results, sheet("CLEMIO") modify

clemio1 IRDEURSPOT if NI==1
putexcel D11=rscalars using results, sheet("CLEMIO") modify

clemio1 LEURVIX if NI==1
putexcel E11=rscalars using results, sheet("CLEMIO") modify

clemio1 LSM
putexcel F11=rscalars using results, sheet("CLEMIO") modify

clemio1 LSMEUR if NI==1
putexcel G11=rscalars using results, sheet("CLEMIO") modify

* JPY

clemio1 LER if NI==1
putexcel B20=rscalars using results, sheet("CLEMIO") modify

clemio1 LCTR if NI==1
putexcel C20=rscalars using results, sheet("CLEMIO") modify

clemio1 IRDJPYSPOT if NI==1
putexcel D20=rscalars using results, sheet("CLEMIO") modify

clemio1 LVIX if NI==1
putexcel E20=rscalars using results, sheet("CLEMIO") modify

clemio1 LSM
putexcel F20=rscalars using results, sheet("CLEMIO") modify

clemio1 LSMJPY if NI==1
putexcel G20=rscalars using results, sheet("CLEMIO") modify

* GBP

clemio1 LER if NI==1
putexcel B29=rscalars using results, sheet("CLEMIO") modify

clemio1 LCTR if NI==1
putexcel C29=rscalars using results, sheet("CLEMIO") modify

clemio1 IRDGBPSPOT if NI==1
putexcel D29=rscalars using results, sheet("CLEMIO") modify

clemio1 LVIX if NI==1
putexcel E29=rscalars using results, sheet("CLEMIO") modify

clemio1 LSM
putexcel F29=rscalars using results, sheet("CLEMIO") modify

clemio1 LSMGBP if NI==1
putexcel G29=rscalars using results, sheet("CLEMIO") modify

* TRYING ALTERNATIVES

clemio1 CTD if NI==1
putexcel B38=rscalars using results, sheet("CLEMIO") modify

clemio1 LEER if NI==1
putexcel C38=rscalars using results, sheet("CLEMIO") modify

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

sum $levelvar

*Correlation matrix

pwcorr $levelvar, sig

********************************************************************************

***************
*************NIUSD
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
*FIRST STEP (L2, LR; L1, FPE, AIC, HQIC, SBIC)

quietly: svar IRDUSDSPOT LVIX LCTR LER LSMUSD LSM if NI==1, exog(USME) lags(1/12) small aeq(A1) beq(B1) lutstats

quietly: varlmar, mlag(12)
putexcel B3=matrix(r(lm)) using resultsNIUSD, sheet("ROBUST") modify

*SECOND STEP

quietly: varsoc
putexcel B3=matrix(r(stats)) using resultsNIUSD, sheet("LAG-LENGTH") modify

*********************************** STABLE BEST

quietly: svar IRDUSDSPOT LVIX LCTR LER LSMUSD LSM if NI==1, exog(USME LCTR_3NI LER_3NI IRDUSDSPOT_3NI LSM_3NI LSMUSD_3NI) lags(1/2) small aeq(A1) beq(B1) lutstats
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

irf create NIUSD, set(varNIUSD.irf) replace step(20) bs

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

set more off
irf table sfevd, irf(NIUSD) impulse(IRDUSDSPOT LVIX LCTR LER LSMUSD LSM) response(IRDUSDSPOT LVIX LCTR LER LSMUSD LSM) noci std
set more off
irf table coirf, irf(NIUSD) impulse(IRDUSDSPOT LVIX LCTR LER LSMUSD LSM) response(IRDUSDSPOT LVIX LCTR LER LSMUSD LSM) std

***************
*************NIEUR
***************
*IRDUSDSPOT LCTR ER SMUSD SM: I(1)*****
*5% CLEMIO*
*12 LAGS MAX*

set more off

matrix A1 = (1, 0, 0, 0, 0, 0 \ ., 1, 0, 0, 0, 0 \ ., ., 1, 0, 0, 0 \ ., ., ., 1, 0, 0 \ ., ., ., ., 1, 0 \ ., ., ., ., ., 1)

matrix B1 = (., 0, 0, 0, 0, 0 \ 0, ., 0, 0, 0, 0 \ 0, 0, ., 0, 0, 0 \ 0, 0, 0, ., 0, 0 \ 0, 0, 0, 0, ., 0 \ 0, 0, 0, 0, 0, .)

*FIRST STEP (L2, LR; L1, FPE, AIC, HQIC, SBIC)

quietly: svar IRDEURSPOT LVIX LCTR LER LSMEUR LSM if NI==1, exog(ZLBEUR) lags(1/12) small aeq(A1) beq(B1) lutstats

quietly: varlmar, mlag(12)
putexcel B3=matrix(r(lm)) using resultsNIEUR, sheet("ROBUST") modify

*SECOND STEP

quietly: varsoc
putexcel B3=matrix(r(stats)) using resultsNIEUR, sheet("LAG-LENGTH") modify

*********************************** STABLE BEST

quietly: svar IRDEURSPOT LVIX LCTR LER LSMEUR LSM if NI==1, exog(ZLBEUR LCTR_3NI LER_3NI IRDEURSPOT_3NI LSM_3NI LSMEUR_3NI) lags(1/2) small aeq(A1) beq(B1) lutstats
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

irf create NIEUR, set(varNIEUR.irf) replace step(20) bs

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

set more off
irf table sfevd, irf(NIEUR) impulse(IRDEURSPOT LVIX LCTR LER LSMEUR LSM) response(IRDEURSPOT LVIX LCTR LER LSMEUR LSM) noci std

***************
*************NIJPY
***************
*IRDUSDSPOT LCTR ER SMUSD SM: I(1)*****
*5% CLEMIO*
*12 LAGS MAX*

set more off

matrix A1 = (1, 0, 0, 0, 0, 0 \ ., 1, 0, 0, 0, 0 \ ., ., 1, 0, 0, 0 \ ., ., ., 1, 0, 0 \ ., ., ., ., 1, 0 \ ., ., ., ., ., 1)

matrix B1 = (., 0, 0, 0, 0, 0 \ 0, ., 0, 0, 0, 0 \ 0, 0, ., 0, 0, 0 \ 0, 0, 0, ., 0, 0 \ 0, 0, 0, 0, ., 0 \ 0, 0, 0, 0, 0, .)

*FIRST STEP (L2, LR; L1, FPE, AIC, HQIC, SBIC)

quietly: svar IRDJPYSPOT VIX LCTR ER SMJPY SM if NI==1, exog(NIJPY) lags(1/12) small aeq(A1) beq(B1) lutstats

quietly: varlmar, mlag(12)
putexcel B3=matrix(r(lm)) using resultsNIJPY, sheet("ROBUST") modify

*SECOND STEP

quietly: varsoc
putexcel B3=matrix(r(stats)) using resultsNIJPY, sheet("LAG-LENGTH") modify

*********************************** STABLE BEST

quietly: svar IRDJPYSPOT LVIX LCTR LER LSMJPY LSM if NI==1, exog(NIJPY LCTR_11NI LER_11NI IRDJPYSPOT_11NI LSM_11NI LSMJPY_11NI) lags(1/10) small aeq(A1) beq(B1) lutstats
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

irf create NIJPY, set(varNIJPY.irf) replace step(20) bs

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

set more off
irf table sfevd, irf(NIJPY) impulse(IRDJPYSPOT LVIX LCTR LER LSMJPY LSM) response(IRDJPYSPOT LVIX LCTR LER LSMJPY LSM) noci std

***************
*************NIGBP
***************
*IRDUSDSPOT LCTR ER SMUSD SM: I(1)*****
*5% CLEMIO*
*12 LAGS MAX*

set more off

matrix A1 = (1, 0, 0, 0, 0, 0 \ ., 1, 0, 0, 0, 0 \ ., ., 1, 0, 0, 0 \ ., ., ., 1, 0, 0 \ ., ., ., ., 1, 0 \ ., ., ., ., ., 1)

matrix B1 = (., 0, 0, 0, 0, 0 \ 0, ., 0, 0, 0, 0 \ 0, 0, ., 0, 0, 0 \ 0, 0, 0, ., 0, 0 \ 0, 0, 0, 0, ., 0 \ 0, 0, 0, 0, 0, .)

*FIRST STEP (L2, LR; L1, FPE, AIC, HQIC, SBIC)

quietly: svar IRDGBPSPOT VIX LCTR ER SMGBP SM if NI==1, lags(1/12) small aeq(A1) beq(B1) lutstats

quietly: varlmar, mlag(12)
putexcel B3=matrix(r(lm)) using resultsNIGBP, sheet("ROBUST") modify

*SECOND STEP

quietly: varsoc
putexcel B3=matrix(r(stats)) using resultsNIGBP, sheet("LAG-LENGTH") modify

*********************************** STABLE BEST

quietly: svar IRDGBPSPOT VIX LCTR ER SMGBP SM if NI==1, exog(LCTR_2NI ER_2NI SM_2NI SMGBP_2NI) lags(1) small aeq(A1) beq(B1) lutstats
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

irf create NIGBP, set(varNIGBP.irf) replace step(20) bs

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

irf table sfevd, irf(NIGBP) impulse(IRDGBPSPOT VIX LCTR ER SMGBP SM) response(IRDGBPSPOT VIX LCTR ER SMGBP SM) noci std

***
***

*quietly: gr combine "CHF - PI - Stability.gph" "CHF - NI - Stability.gph", ycommon saving(CHF_Stability_all, replace)
*quietly: graph export "CHF_Stability_all.pdf", replace

********************************************************************************
*******************************************************************************

save Granger.dta, replace

saveold Granger_stata13.dta, replace

save "$data\Granger.dta", replace

log close
