/* Adapted from RV575_AE_MedDRA.sas (the full program).
   Original used libname datalive "/group/Stat/NEW/RV575/DataLive/MockData" and
   libname fmtlib "/group/Stat/NEW/RV575/Formats" (both external, unavailable outside
   the author's environment), plus a PROC IMPORT of a coded MedDRA xlsx export
   (Mock_AE_Term_coded.xlsx) that was itself produced from an offline manual coding
   step and isn't available here either.  Substituted: a small inline mock "ae" dataset
   (autoexec.sas) standing in for datalive.ae, and an inline "meddra_code" dataset
   standing in for the xlsx import, matching the columns proc import would have
   produced (aeterm, meddra_pt). The extraction / sort / merge logic is unchanged. */

data aeterm;
set ae;
aeterm=upcase(aeterm);
keep aeterm;
run;
proc sort nodupkey data=aeterm out=aetermout; by aeterm; run;

proc print data=aetermout noobs;
var aeterm;
run;

/*import coded AE and merge with the AE dataset*/
data ae2;
set ae;
aeterm=upcase(aeterm);
run;
proc sort data=ae2; by aeterm subjid; run;
proc sort data=meddra_code; by aeterm; run;

data AE_coded;
	merge ae2 meddra_code;
	by aeterm;
run;
proc sort data=AE_coded; by subjid aespid; run;

proc print data=AE_coded noobs;
var subjid aespid aeterm meddra_pt;
run;
