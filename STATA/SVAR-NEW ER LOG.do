clear all

log using "resultats_`c(current_date)'.log", replace

capture log

set more off

global data "C:\Papier-Guillaume\LATEST DATA AND ESTIMATIONS\CTF\Final version\NEW VERSION\STATA\NEW ER (LOG)\"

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
gen LJPYCHF = ln(JPYCHF)  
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

* PIJPY is equal to one when the BOJ had positive rates

gen PIJPY=(Obs<=1412)

* ZLBGBP

gen ZLBGBP=(Obs>=1406 & Obs<=1470)

* BREXIT (effective date)

gen BREXIT=(Obs>=1588)

***Unit root tests

** CLEMIO*****

* USD

clemio1 LUSDCHF if NI==1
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

clemio1 LEURCHF if NI==1
putexcel B11=rscalars using results, sheet("CLEMIO") modify

clemio1 LCTR if NI==1
putexcel C11=rscalars using results, sheet("CLEMIO") modify

clemio1 IRDEURSPOT if NI==1
putexcel D11=rscalars using results, sheet("CLEMIO") modify

clemio1 LVIX if NI==1
putexcel E11=rscalars using results, sheet("CLEMIO") modify

clemio1 LSM
putexcel F11=rscalars using results, sheet("CLEMIO") modify

clemio1 LSMEUR if NI==1
putexcel G11=rscalars using results, sheet("CLEMIO") modify

* JPY

clemio1 LCHFJPY if NI==1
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

clemio1 LGBPCHF if NI==1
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

** FIRST DIFFERENCE *****

* USD

clemio1 DLUSDCHF if NI==1
putexcel B2=rscalars using results, sheet("CLEMIO-FD") modify

clemio1 DLCTR if NI==1
putexcel C2=rscalars using results, sheet("CLEMIO-FD") modify

clemio1 DIRDUSDSPOT if NI==1
putexcel D2=rscalars using results, sheet("CLEMIO-FD") modify

clemio1 DLVIX if NI==1
putexcel E2=rscalars using results, sheet("CLEMIO-FD") modify

clemio1 DLSM
putexcel F2=rscalars using results, sheet("CLEMIO-FD") modify

clemio1 DLSMUSD if NI==1
putexcel G2=rscalars using results, sheet("CLEMIO-FD") modify

* EUR

clemio1 DLEURCHF if NI==1
putexcel B11=rscalars using results, sheet("CLEMIO-FD") modify

clemio1 DLCTR if NI==1
putexcel C11=rscalars using results, sheet("CLEMIO-FD") modify

clemio1 DIRDEURSPOT if NI==1
putexcel D11=rscalars using results, sheet("CLEMIO-FD") modify

clemio1 DLVIX if NI==1
putexcel E11=rscalars using results, sheet("CLEMIO-FD") modify

clemio1 DLSM
putexcel F11=rscalars using results, sheet("CLEMIO-FD") modify

clemio1 DLSMEUR if NI==1
putexcel G11=rscalars using results, sheet("CLEMIO-FD") modify

* JPY

clemio1 DLCHFJPY if NI==1
putexcel B20=rscalars using results, sheet("CLEMIO-FD") modify

clemio1 DLCTR if NI==1
putexcel C20=rscalars using results, sheet("CLEMIO-FD") modify

clemio1 DIRDJPYSPOT if NI==1
putexcel D20=rscalars using results, sheet("CLEMIO-FD") modify

clemio1 DLVIX if NI==1
putexcel E20=rscalars using results, sheet("CLEMIO-FD") modify

clemio1 DLSM
putexcel F20=rscalars using results, sheet("CLEMIO-FD") modify

clemio1 DLSMJPY if NI==1
putexcel G20=rscalars using results, sheet("CLEMIO-FD") modify

* GBP

clemio1 DLGBPCHF if NI==1
putexcel B29=rscalars using results, sheet("CLEMIO-FD") modify

clemio1 DLCTR if NI==1
putexcel C29=rscalars using results, sheet("CLEMIO-FD") modify

clemio1 DIRDGBPSPOT if NI==1
putexcel D29=rscalars using results, sheet("CLEMIO-FD") modify

clemio1 DLVIX if NI==1
putexcel E29=rscalars using results, sheet("CLEMIO-FD") modify

clemio1 DLSM
putexcel F29=rscalars using results, sheet("CLEMIO-FD") modify

clemio1 DLSMGBP if NI==1
putexcel G29=rscalars using results, sheet("CLEMIO-FD") modify

*Descriptive statistics

set more off

su LCTR if NI==1, detail 
putexcel B3=rscalars using results, sheet("DESC STATS") modify

su LSM if NI==1, detail 
putexcel C3=rscalars using results, sheet("DESC STATS") modify

su LVIX if NI==1, detail 
putexcel D3=rscalars using results, sheet("DESC STATS") modify

su LUSDCHF if NI==1, detail 
putexcel E3=rscalars using results, sheet("DESC STATS") modify

su IRDUSDSPOT if NI==1, detail 
putexcel F3=rscalars using results, sheet("DESC STATS") modify

su LSMUSD if NI==1, detail 
putexcel G3=rscalars using results, sheet("DESC STATS") modify

su LEURCHF if NI==1, detail 
putexcel H3=rscalars using results, sheet("DESC STATS") modify

su IRDEURSPOT if NI==1, detail 
putexcel I3=rscalars using results, sheet("DESC STATS") modify

su LSMEUR if NI==1, detail 
putexcel J3=rscalars using results, sheet("DESC STATS") modify

su LCHFJPY if NI==1, detail 
putexcel K3=rscalars using results, sheet("DESC STATS") modify

su IRDJPYSPOT if NI==1, detail 
putexcel L3=rscalars using results, sheet("DESC STATS") modify

su LSMJPY if NI==1, detail 
putexcel M3=rscalars using results, sheet("DESC STATS") modify

su LGBPCHF if NI==1, detail 
putexcel N3=rscalars using results, sheet("DESC STATS") modify

su IRDGBPSPOT if NI==1, detail 
putexcel O3=rscalars using results, sheet("DESC STATS") modify

su LSMGBP if NI==1, detail 
putexcel P3=rscalars using results, sheet("DESC STATS") modify

sum $levelvar

*Correlation matrix

pwcorr $levelvar, sig

********************************************************************************

**************************************
******* USING FIRST DIFFERENCE *******
******** ONLY FOR GLOBAL SVAR ********
**************************************

******I(1):::::
* IRDUSDSPOT IRDEURSPOT IRDJPYSPOT 
* LCTR 
* LSMUSD LSMEUR LSMJPY LSMGBP
* LEURCHF LCHFJPY LGBPCHF
* LSM 
***************
*5% CLEMIO*
*12 LAGS MAX*

set more off

matrix A1 = (1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 \ ., 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 \ ., ., 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 \ ., ., ., 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 \ ., ., ., ., 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 \ ., ., ., ., ., 1, 0, 0, 0, 0, 0, 0, 0, 0, 0 \ ., ., ., ., ., ., 1, 0, 0, 0, 0, 0, 0, 0, 0 \ ., ., ., ., ., ., ., 1, 0, 0, 0, 0, 0, 0, 0 \ ., ., ., ., ., ., ., ., 1, 0, 0, 0, 0, 0, 0 \ ., ., ., ., ., ., ., ., ., 1, 0, 0, 0, 0, 0 \ ., ., ., ., ., ., ., ., ., ., 1, 0, 0, 0, 0 \ ., ., ., ., ., ., ., ., ., ., ., 1, 0, 0, 0 \ ., ., ., ., ., ., ., ., ., ., ., ., 1, 0, 0 \ ., ., ., ., ., ., ., ., ., ., ., ., ., 1, 0 \ ., ., ., ., ., ., ., ., ., ., ., ., ., ., 1) 

matrix B1 = (., 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 \ 0, ., 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 \ 0, 0, ., 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 \ 0, 0, 0, ., 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 \ 0, 0, 0, 0, ., 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 \ 0, 0, 0, 0, 0, ., 0, 0, 0, 0, 0, 0, 0, 0, 0 \ 0, 0, 0, 0, 0, 0, ., 0, 0, 0, 0, 0, 0, 0, 0 \ 0, 0, 0, 0, 0, 0, 0, ., 0, 0, 0, 0, 0, 0, 0 \ 0, 0, 0, 0, 0, 0, 0, 0, ., 0, 0, 0, 0, 0, 0 \ 0, 0, 0, 0, 0, 0, 0, 0, 0, ., 0, 0, 0, 0, 0 \ 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, ., 0, 0, 0, 0 \ 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, ., 0, 0, 0 \ 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, ., 0, 0 \ 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, ., 0 \ 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, .) 

* GENERATE LAGS

foreach i of varlist $levelvar {
   forvalues j=1/13 {
    gen `i'_`j'NI=l`j'.`i' if NI==1
  }
}
*SECOND STEP

quietly: svar IRDUSDSPOT IRDEURSPOT IRDJPYSPOT IRDGBPSPOT LVIX LCTR LUSDCHF LEURCHF LCHFJPY LGBPCHF LSMUSD LSMEUR LSMJPY LSMGBP LSM if NI==1, lags(1/6) small aeq(A1) beq(B1) lutstats

varsoc
putexcel B3=matrix(r(lm)) using resultsNIGLOBAL, sheet("ROBUST") modify

varlmar, mlag(6)
putexcel B3=matrix(r(stats)) using resultsNIGLOBAL, sheet("LAG-LENGTH") modify

*************************** STABLE!

quietly: svar DIRDUSDSPOT DIRDEURSPOT DIRDJPYSPOT IRDGBPSPOT LVIX DLCTR LUSDCHF DLEURCHF DLCHFJPY DLGBPCHF DLSMUSD DLSMEUR DLSMJPY DLSMGBP DLSM if NI==1, lags(1/2) small aeq(A1) beq(B1) lutstats
putexcel A1=matrix(e(A), names) using resultsNIGLOBAL, sheet("SVAR-MATRICES") modify
putexcel A1=matrix(r(table), names) using resultsNIGLOBAL, sheet("SVAR-MATRICES-NIUSD") modify

vargranger
putexcel C3=matrix(r(gstats)) using resultsNIGLOBAL, sheet("GRANGER_NIUSD") modify

varwle
putexcel C3=matrix(r(p)) using resultsNIGLOBAL, sheet("VARWLE_NIUSD") modify

varstable, graph
graph save Graph "$data\CHF - NIGLOBAL - Stability.gph", replace
graph export "$data\CHF - NIGLOBAL - Stability.pdf", as(pdf) replace

*THIRD STEP

irf create NIGLOBAL, set(newresults) step(5) replace

irf graph sirf, xlabel(0(4)40) irf(NIGLOBAL) yline(0,lcolor(black)) byopts(yrescale) response(DLCTR)
graph save Graph "$data\CHF - NIGLOBAL - SIRF - Response CT.gph", replace
graph export "$data\CHF - NIGLOBAL - SIRF - Response CT.pdf", as(pdf) replace

irf graph sirf, xlabel(0(4)40) irf(NIGLOBAL) yline(0,lcolor(black)) byopts(yrescale) impulse(DLCTR)
graph save Graph "$data\CHF - NIGLOBAL - SIRF - Impulse CT.gph", replace
graph export "$data\CHF - NIGLOBAL - SIRF - Impulse CT.pdf", as(pdf) replace

irf graph coirf, xlabel(0(4)40) irf(NIGLOBAL) yline(0,lcolor(black)) byopts(yrescale) response(DLCTR)
graph save Graph "$data\CHF - NIGLOBAL - COIRF - Response CT.gph", replace
graph export "$data\CHF - NIGLOBAL - COIRF - Response CT.pdf", as(pdf) replace

irf graph coirf, xlabel(0(4)40) irf(NIGLOBAL) yline(0,lcolor(black)) byopts(yrescale) impulse(DLCTR)
graph save Graph "$data\CHF - NIGLOBAL - COIRF - Impulse CT.gph", replace
graph export "$data\CHF - NIGLOBAL - COIRF - Impulse CT.pdf", as(pdf) replace

irf table sfevd, irf(NIGLOBAL) impulse(DIRDUSDSPOT DIRDEURSPOT DIRDJPYSPOT IRDGBPSPOT LVIX DLCTR LUSDCHF DLEURCHF DLCHFJPY DLGBPCHF DLSMUSD DLSMEUR DLSMJPY DLSMGBP DLSM) response(DIRDUSDSPOT DIRDEURSPOT DIRDJPYSPOT IRDGBPSPOT LVIX DLCTR LUSDCHF DLEURCHF DLCHFJPY DLGBPCHF DLSMUSD DLSMEUR DLSMJPY DLSMGBP DLSM) noci std
irf table sirf, irf(NIGLOBAL) impulse(DIRDUSDSPOT DIRDEURSPOT DIRDJPYSPOT IRDGBPSPOT LVIX DLCTR LUSDCHF DLEURCHF DLCHFJPY DLGBPCHF DLSMUSD DLSMEUR DLSMJPY DLSMGBP DLSM) response(DIRDUSDSPOT DIRDEURSPOT DIRDJPYSPOT IRDGBPSPOT LVIX DLCTR LUSDCHF DLEURCHF DLCHFJPY DLGBPCHF DLSMUSD DLSMEUR DLSMJPY DLSMGBP DLSM) nostd
irf table coirf, irf(NIGLOBAL) impulse(DIRDUSDSPOT DIRDEURSPOT DIRDJPYSPOT IRDGBPSPOT LVIX DLCTR LUSDCHF DLEURCHF DLCHFJPY DLGBPCHF DLSMUSD DLSMEUR DLSMJPY DLSMGBP DLSM) response(DIRDUSDSPOT DIRDEURSPOT DIRDJPYSPOT IRDGBPSPOT LVIX DLCTR LUSDCHF DLEURCHF DLCHFJPY DLGBPCHF DLSMUSD DLSMEUR DLSMJPY DLSMGBP DLSM) nostd

********************************************************************************

***************
*************NIUSD
***************
*IRDUSDSPOT LCTR LSMUSD LSM: I(1)*****
*5% CLEMIO*
*12 LAGS MAX*

set more off

matrix A1 = (1, 0, 0, 0, 0, 0 \ ., 1, 0, 0, 0, 0 \ ., ., 1, 0, 0, 0 \ ., ., ., 1, 0, 0 \ ., ., ., ., 1, 0 \ ., ., ., ., ., 1)

matrix B1 = (., 0, 0, 0, 0, 0 \ 0, ., 0, 0, 0, 0 \ 0, 0, ., 0, 0, 0 \ 0, 0, 0, ., 0, 0 \ 0, 0, 0, 0, ., 0 \ 0, 0, 0, 0, 0, .)

*FIRST STEP (L2, LR; L1, FPE, AIC, HQIC, SBIC)

quietly: svar IRDUSDSPOT LVIX LCTR LUSDCHF LSMUSD LSM if NI==1, exog(USME) lags(1/12) small aeq(A1) beq(B1) lutstats

quietly: varlmar, mlag(12)
putexcel B3=matrix(r(lm)) using resultsNIUSD, sheet("ROBUST") modify

*SECOND STEP

quietly: varsoc
putexcel B3=matrix(r(stats)) using resultsNIUSD, sheet("LAG-LENGTH") modify

*********************************** STABLE BEST

quietly: svar IRDUSDSPOT LVIX LCTR LUSDCHF LSMUSD LSM if NI==1, exog(USME LCTR_3NI IRDUSDSPOT_3NI LSM_3NI LSMUSD_3NI) lags(1/2) small aeq(A1) beq(B1) lutstats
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

irf create NIUSD, step(40) bs replace

irf graph sirf, xlabel(0(4)40) irf(NIUSD) yline(0,lcolor(black)) byopts(yrescale) response(LCTR)
graph save Graph "$data\CHF - NIUSD - SIRF - Response CT.gph", replace
graph export "$data\CHF - NIUSD - SIRF - Response CT.pdf", as(pdf) replace

irf graph sirf, xlabel(0(4)40) irf(NIUSD) yline(0,lcolor(black)) byopts(yrescale) impulse(LCTR)
graph save Graph "$data\CHF - NIUSD - SIRF - Impulse CT.gph", replace
graph export "$data\CHF - NIUSD - SIRF - Impulse CT.pdf", as(pdf) replace

irf graph coirf, xlabel(0(4)40) irf(NIUSD) yline(0,lcolor(black)) byopts(yrescale) response(LCTR)
graph save Graph "$data\CHF - NIUSD - COIRF - Response CT.gph", replace
graph export "$data\CHF - NIUSD - COIRF - Response CT.pdf", as(pdf) replace

irf graph coirf, xlabel(0(4)40) irf(NIUSD) yline(0,lcolor(black)) byopts(yrescale) impulse(LCTR)
graph save Graph "$data\CHF - NIUSD - COIRF - Impulse CT.gph", replace
graph export "$data\CHF - NIUSD - COIRF - Impulse CT.pdf", as(pdf) replace

irf table sfevd, irf(NIUSD) impulse(IRDUSDSPOT LVIX LCTR LUSDCHF LSMUSD LSM) response(IRDUSDSPOT LVIX LCTR LUSDCHF LSMUSD LSM) noci std
irf table sirf, irf(NIUSD) impulse(IRDUSDSPOT LVIX LCTR LUSDCHF LSMUSD LSM) response(IRDUSDSPOT LVIX LCTR LUSDCHF LSMUSD LSM) nostd
irf table coirf, irf(NIUSD) impulse(IRDUSDSPOT LVIX LCTR LUSDCHF LSMUSD LSM) response(IRDUSDSPOT LVIX LCTR LUSDCHF LSMUSD LSM) nostd

********************************************************************************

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

quietly: svar IRDEURSPOT LVIX LCTR LEURCHF LSMEUR LSM if NI==1, lags(1/12) small aeq(A1) beq(B1) lutstats

quietly: varlmar, mlag(12)
putexcel B3=matrix(r(lm)) using resultsNIEUR, sheet("ROBUST") modify

*SECOND STEP

quietly: varsoc
putexcel B3=matrix(r(stats)) using resultsNIEUR, sheet("LAG-LENGTH") modify

*********************************** STABLE BEST

quietly: svar IRDEURSPOT LVIX LCTR LEURCHF LSMEUR LSM if NI==1, exog(LCTR_3NI LEURCHF_3NI IRDEURSPOT_3NI LSM_3NI LSMEUR_3NI) lags(1/2) small aeq(A1) beq(B1) lutstats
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

irf graph sirf, xlabel(0(4)40) irf(NIEUR) yline(0,lcolor(black)) byopts(yrescale) response(LCTR)
graph save Graph "$data\CHF - NIEUR - SIRF - Response CT.gph", replace
graph export "$data\CHF - NIEUR - SIRF - Response CT.pdf", as(pdf) replace

irf graph sirf, xlabel(0(4)40) irf(NIEUR) yline(0,lcolor(black)) byopts(yrescale) impulse(LCTR)
graph save Graph "$data\CHF - NIEUR - SIRF - Impulse CT.gph", replace
graph export "$data\CHF - NIEUR - SIRF - Impulse CT.pdf", as(pdf) replace

irf graph coirf, xlabel(0(4)40) irf(NIEUR) yline(0,lcolor(black)) byopts(yrescale) response(LCTR)
graph save Graph "$data\CHF - NIEUR - COIRF - Response CT.gph", replace
graph export "$data\CHF - NIEUR - COIRF - Response CT.pdf", as(pdf) replace

irf graph coirf, xlabel(0(4)40) irf(NIEUR) yline(0,lcolor(black)) byopts(yrescale) impulse(LCTR)
graph save Graph "$data\CHF - NIEUR - COIRF - Impulse CT.gph", replace
graph export "$data\CHF - NIEUR - COIRF - Impulse CT.pdf", as(pdf) replace

irf table sfevd, irf(NIEUR) impulse(IRDEURSPOT LVIX LCTR LEURCHF LSMEUR LSM) response(IRDEURSPOT LVIX LCTR LEURCHF LSMEUR LSM) noci std
irf table sirf, irf(NIEUR) impulse(IRDEURSPOT LVIX LCTR LEURCHF LSMEUR LSM) response(IRDEURSPOT LVIX LCTR LEURCHF LSMEUR LSM) nostd
irf table coirf, irf(NIEUR) impulse(IRDEURSPOT LVIX LCTR LEURCHF LSMEUR LSM) response(IRDEURSPOT LVIX LCTR LEURCHF LSMEUR LSM) nostd

********************************************************************************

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

quietly: svar IRDJPYSPOT LVIX LCTR LCHFJPY LSMJPY LSM if NI==1, exog(NIJPY) lags(1/12) small aeq(A1) beq(B1) lutstats

quietly: varlmar, mlag(12)
putexcel B3=matrix(r(lm)) using resultsNIJPY, sheet("ROBUST") modify

*SECOND STEP

quietly: varsoc
putexcel B3=matrix(r(stats)) using resultsNIJPY, sheet("LAG-LENGTH") modify

*********************************** STABLE BEST

quietly: svar IRDJPYSPOT LVIX LCTR LCHFJPY LSMJPY LSM if NI==1, exog(NIJPY LCTR_3NI LCHFJPY_3NI LSM_3NI LSMJPY_3NI) lags(1/2) small aeq(A1) beq(B1) lutstats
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

irf graph sirf, xlabel(0(4)40) irf(NIJPY) yline(0,lcolor(black)) byopts(yrescale) response(LCTR)
graph save Graph "$data\CHF - NIJPY - SIRF - Response CT.gph", replace
graph export "$data\CHF - NIJPY - SIRF - Response CT.pdf", as(pdf) replace

irf graph sirf, xlabel(0(4)40) irf(NIJPY) yline(0,lcolor(black)) byopts(yrescale) impulse(LCTR)
graph save Graph "$data\CHF - NIJPY - SIRF - Impulse CT.gph", replace
graph export "$data\CHF - NIJPY - SIRF - Impulse CT.pdf", as(pdf) replace

irf graph coirf, xlabel(0(4)40) irf(NIJPY) yline(0,lcolor(black)) byopts(yrescale) response(LCTR)
graph save Graph "$data\CHF - NIJPY - COIRF - Response CT.gph", replace
graph export "$data\CHF - NIJPY - COIRF - Response CT.pdf", as(pdf) replace

irf graph coirf, xlabel(0(4)40) irf(NIJPY) yline(0,lcolor(black)) byopts(yrescale) impulse(LCTR)
graph save Graph "$data\CHF - NIJPY - COIRF - Impulse CT.gph", replace
graph export "$data\CHF - NIJPY - COIRF - Impulse CT.pdf", as(pdf) replace

irf table sfevd, irf(NIJPY) impulse(IRDJPYSPOT LVIX LCTR LCHFJPY LSMJPY LSM) response(IRDJPYSPOT LVIX LCTR LCHFJPY LSMJPY LSM) noci std
irf table sirf, irf(NIJPY) impulse(IRDJPYSPOT LVIX LCTR LCHFJPY LSMJPY LSM) response(IRDJPYSPOT LVIX LCTR LCHFJPY LSMJPY LSM) nostd
irf table coirf, irf(NIJPY) impulse(IRDJPYSPOT LVIX LCTR LCHFJPY LSMJPY LSM) response(IRDJPYSPOT LVIX LCTR LCHFJPY LSMJPY LSM) nostd

********************************************************************************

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

quietly: svar IRDGBPSPOT LVIX LCTR LGBPCHF LSMGBP LSM if NI==1, exog(BREXIT) lags(1/12) small aeq(A1) beq(B1) lutstats

quietly: varlmar, mlag(12)
putexcel B3=matrix(r(lm)) using resultsNIGBP, sheet("ROBUST") modify

*SECOND STEP

quietly: varsoc
putexcel B3=matrix(r(stats)) using resultsNIGBP, sheet("LAG-LENGTH") modify

*********************************** STABLE BEST

quietly: svar IRDGBPSPOT LVIX LCTR LGBPCHF LSMGBP LSM if NI==1, exog(BREXIT LCTR_2NI LSM_2NI LSMGBP_2NI) lags(1) small aeq(A1) beq(B1) lutstats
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

irf graph sirf, xlabel(0(4)40) irf(NIGBP) yline(0,lcolor(black)) byopts(yrescale) response(LCTR)
graph save Graph "$data\CHF - NIGBP - SIRF - Response CT.gph", replace
graph export "$data\CHF - NIGBP - SIRF - Response CT.pdf", as(pdf) replace

irf graph sirf, xlabel(0(4)40) irf(NIGBP) yline(0,lcolor(black)) byopts(yrescale) impulse(LCTR)
graph save Graph "$data\CHF - NIGBP - SIRF - Impulse CT.gph", replace
graph export "$data\CHF - NIGBP - SIRF - Impulse CT.pdf", as(pdf) replace

irf graph coirf, xlabel(0(4)40) irf(NIGBP) yline(0,lcolor(black)) byopts(yrescale) response(LCTR)
graph save Graph "$data\CHF - NIGBP - COIRF - Response CT.gph", replace
graph export "$data\CHF - NIGBP - COIRF - Response CT.pdf", as(pdf) replace

irf graph coirf, xlabel(0(4)40) irf(NIGBP) yline(0,lcolor(black)) byopts(yrescale) impulse(LCTR)
graph save Graph "$data\CHF - NIGBP - COIRF - Impulse CT.gph", replace
graph export "$data\CHF - NIGBP - COIRF - Impulse CT.pdf", as(pdf) replace

irf table sfevd, irf(NIGBP) impulse(IRDGBPSPOT LVIX LCTR LGBPCHF LSMGBP LSM) response(IRDGBPSPOT LVIX LCTR LGBPCHF LSMGBP LSM) noci std
irf table sirf, irf(NIGBP) impulse(IRDGBPSPOT LVIX LCTR LGBPCHF LSMGBP LSM) response(IRDGBPSPOT LVIX LCTR LGBPCHF LSMGBP LSM) nostd
irf table coirf, irf(NIGBP) impulse(IRDGBPSPOT LVIX LCTR LGBPCHF LSMGBP LSM) response(IRDGBPSPOT LVIX LCTR LGBPCHF LSMGBP LSM) nostd

***
***

* Combine IRFs

* IMPULSE - LCTR

irf cgraph (NIUSD LCTR LUSDCHF sirf) (NIEUR LCTR LEURCHF sirf) (NIGBP LCTR LGBPCHF sirf) (NIJPY LCTR LCHFJPY sirf)
graph save Graph "$data\CHF - ALL - SIRF - Impulse CT - Response ER.gph", replace
graph export "$data\CHF - ALL - SIRF - Impulse CT - Response ER.pdf", as(pdf) replace

irf cgraph (NIUSD LCTR LUSDCHF coirf) (NIEUR LCTR LEURCHF coirf) (NIGBP LCTR LGBPCHF coirf) (NIJPY LCTR LCHFJPY coirf)
graph save Graph "$data\CHF - ALL - COIRF - Impulse CT - Response ER.gph", replace
graph export "$data\CHF - ALL - COIRF - Impulse CT - Response ER.pdf", as(pdf) replace

irf cgraph (NIUSD LCTR LSM sirf) (NIEUR LCTR LSM sirf) (NIGBP LCTR LSM sirf) (NIJPY LCTR LSM sirf)
graph save Graph "$data\CHF - ALL - SIRF - Impulse CT - Response SM.gph", replace
graph export "$data\CHF - ALL - SIRF - Impulse CT - Response SM.pdf", as(pdf) replace

irf cgraph (NIUSD LCTR LSM coirf) (NIEUR LCTR LSM coirf) (NIGBP LCTR LSM coirf) (NIJPY LCTR LSM coirf)
graph save Graph "$data\CHF - ALL - COIRF - Impulse CT - Response SM.gph", replace
graph export "$data\CHF - ALL - COIRF - Impulse CT - Response SM.pdf", as(pdf) replace

irf cgraph (NIUSD LCTR LSMUSD sirf) (NIEUR LCTR LSMEUR sirf) (NIGBP LCTR LSMGBP sirf) (NIJPY LCTR LSMJPY sirf)
graph save Graph "$data\CHF - ALL - SIRF - Impulse CT - Response FSM.gph", replace
graph export "$data\CHF - ALL - SIRF - Impulse CT - Response FSM.pdf", as(pdf) replace

irf cgraph (NIUSD LCTR LSMUSD coirf) (NIEUR LCTR LSMEUR coirf) (NIGBP LCTR LSMGBP coirf) (NIJPY LCTR LSMJPY coirf)
graph save Graph "$data\CHF - ALL - COIRF - Impulse CT - Response FSM.gph", replace
graph export "$data\CHF - ALL - COIRF - Impulse CT - Response FSM.pdf", as(pdf) replace

irf cgraph (NIUSD LCTR LVIX sirf) (NIEUR LCTR LVIX sirf) (NIGBP LCTR LVIX sirf) (NIJPY LCTR LVIX sirf)
graph save Graph "$data\CHF - ALL - SIRF - Impulse CT - Response VIX.gph", replace
graph export "$data\CHF - ALL - SIRF - Impulse CT - Response VIX.pdf", as(pdf) replace

irf cgraph (NIUSD LCTR LVIX coirf) (NIEUR LCTR LVIX coirf) (NIGBP LCTR LVIX coirf) (NIJPY LCTR LVIX coirf)
graph save Graph "$data\CHF - ALL - COIRF - Impulse CT - Response VIX.gph", replace
graph export "$data\CHF - ALL - COIRF - Impulse CT - Response VIX.pdf", as(pdf) replace

irf cgraph (NIUSD LCTR IRDUSDSPOT sirf) (NIEUR LCTR IRDEURSPOT sirf) (NIGBP LCTR IRDGBPSPOT sirf) (NIJPY LCTR IRDJPYSPOT sirf)
graph save Graph "$data\CHF - ALL - SIRF - Impulse CT - Response IRD.gph", replace
graph export "$data\CHF - ALL - SIRF - Impulse CT - Response IRD.pdf", as(pdf) replace

irf cgraph (NIUSD LCTR IRDUSDSPOT coirf) (NIEUR LCTR IRDEURSPOT coirf) (NIGBP LCTR IRDGBPSPOT coirf) (NIJPY LCTR IRDJPYSPOT coirf)
graph save Graph "$data\CHF - ALL - COIRF - Impulse CT - Response IRD.gph", replace
graph export "$data\CHF - ALL - COIRF - Impulse CT - Response IRD.pdf", as(pdf) replace

* RESPONSE - LCTR

irf cgraph (NIUSD LUSDCHF LCTR sirf) (NIEUR LEURCHF LCTR sirf) (NIGBP LGBPCHF LCTR sirf) (NIJPY LCHFJPY LCTR sirf)
graph save Graph "$data\CHF - ALL - SIRF - Impulse ER - Response CT.gph", replace
graph export "$data\CHF - ALL - SIRF - Impulse ER - Response CT.pdf", as(pdf) replace

irf cgraph (NIUSD LUSDCHF LCTR coirf) (NIEUR LEURCHF LCTR coirf) (NIGBP LGBPCHF LCTR coirf) (NIJPY LCHFJPY LCTR coirf)
graph save Graph "$data\CHF - ALL - COIRF - Impulse ER - Response CT.gph", replace
graph export "$data\CHF - ALL - COIRF - Impulse ER - Response CT.pdf", as(pdf) replace

irf cgraph (NIUSD LSM LCTR sirf) (NIEUR LSM LCTR sirf) (NIGBP LSM LCTR sirf) (NIJPY LSM LCTR sirf)
graph save Graph "$data\CHF - ALL - SIRF - Impulse SM - Response CT.gph", replace
graph export "$data\CHF - ALL - SIRF - Impulse SM - Response CT.pdf", as(pdf) replace

irf cgraph (NIUSD LSM LCTR coirf) (NIEUR LSM LCTR coirf) (NIGBP LSM LCTR coirf) (NIJPY LSM LCTR coirf)
graph save Graph "$data\CHF - ALL - COIRF - Impulse SM - Response CT.gph", replace
graph export "$data\CHF - ALL - COIRF - Impulse SM - Response CT.pdf", as(pdf) replace

irf cgraph (NIUSD LSMUSD LCTR sirf) (NIEUR LSMEUR LCTR sirf) (NIGBP LSMGBP LCTR sirf) (NIJPY LSMJPY LCTR sirf)
graph save Graph "$data\CHF - ALL - SIRF - Impulse FSM - Response CT.gph", replace
graph export "$data\CHF - ALL - SIRF - Impulse FSM - Response CT.pdf", as(pdf) replace

irf cgraph (NIUSD LSMUSD LCTR coirf) (NIEUR LSMEUR LCTR coirf) (NIGBP LSMGBP LCTR coirf) (NIJPY LSMJPY LCTR coirf)
graph save Graph "$data\CHF - ALL - COIRF - Impulse FSM - Response CT.gph", replace
graph export "$data\CHF - ALL - COIRF - Impulse FSM - Response CT.pdf", as(pdf) replace

irf cgraph (NIUSD LVIX LCTR sirf) (NIEUR LVIX LCTR sirf) (NIGBP LVIX LCTR sirf) (NIJPY LVIX LCTR sirf)
graph save Graph "$data\CHF - ALL - SIRF - Impulse CT - Response LVIX.gph", replace
graph export "$data\CHF - ALL - SIRF - Impulse CT - Response LVIX.pdf", as(pdf) replace

irf cgraph (NIUSD LVIX LCTR coirf) (NIEUR LVIX LCTR coirf) (NIGBP LVIX LCTR coirf) (NIJPY LVIX LCTR coirf)
graph save Graph "$data\CHF - ALL - COIRF - Impulse CT - Response LVIX.gph", replace
graph export "$data\CHF - ALL - COIRF - Impulse CT - Response LVIX.pdf", as(pdf) replace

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
