/* Adapted from RV575_Mock_MLP.sas (line 158-162): the hematology-panel PROC TABULATE
   summary. Original read mockdata.lbhem_orig, populated earlier in the source via
   `PROC IMPORT DATAFILE=lbhem DBMS=XLS OUT=mockdata.lbhem;` from an external .xls file
   under libname mockdata "/group/Stat/NEW/RV575/DataLive/MockData" (not available
   outside the author's environment). Substituted a small inline mock lbhem_orig dataset
   with the same hematology columns the TABULATE step reads (RBC, WBC, hemoglobin,
   hematocrit, cell indices, platelet count/volume, and differential percentages).
   The TABULATE step itself -- variable list, table statement, N/NMISS/MIN/MEDIAN/MAX
   statistics -- is unchanged from the source. */

proc tabulate data=lbhem_orig;
var lbrbc lbwbc lbhgb lbhct lbmcv lbmch lbmchc lbrdw lbplt lbmpv lbneutpct lblympct lbmonopct lbeospct lbbasopct;
table lbrbc lbwbc lbhgb lbhct lbmcv lbmch lbmchc lbrdw lbplt lbmpv lbneutpct lblympct lbmonopct lbeospct lbbasopct,
n nmiss min median max ;
run;
