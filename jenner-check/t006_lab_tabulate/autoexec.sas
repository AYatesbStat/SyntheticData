options obs=100; /* cap input rows for the captured run */

/* Mock stand-in for mockdata.lbhem_orig (original libname mockdata pointed at
   /group/Stat/NEW/RV575/DataLive/MockData, populated via PROC IMPORT of an external
   .xls file, neither available outside the author's environment). Columns match what
   RV575_Mock_MLP.sas's PROC TABULATE reads: a standard CBC-with-differential panel
   (red cells, white cells, hemoglobin, hematocrit, cell indices, platelets, and
   percentage differential), one row per mock subject visit. */
data lbhem_orig;
	infile datalines dlm='|' missover;
	input subjid $ lbrbc lbwbc lbhgb lbhct lbmcv lbmch lbmchc lbrdw lbplt lbmpv
		lbneutpct lblympct lbmonopct lbeospct lbbasopct;
	datalines;
575-0001|4.8|6.2|14.1|42.0|88.0|29.5|33.5|13.0|250|9.5|58|32|6|3|1
575-0002|5.1|5.8|15.0|44.5|87.2|29.4|33.7|12.8|230|9.8|60|30|5|4|1
575-0003|4.5|7.1|13.2|39.8|89.1|29.6|33.2|13.5|280|10.1|55|35|6|3|1
575-0004|4.9|6.5|14.6|43.1|88.5|29.8|33.9|12.9|260|9.6|57|33|6|3|1
575-0005|4.7|.|13.8|41.5|88.9|29.3|33.0|13.2|.|9.9|59|31|6|3|1
575-0006|5.0|6.0|14.3|42.8|85.6|28.9|33.8|13.1|240|9.7|61|29|5|4|1
575-0007|4.6|6.8|13.5|40.7|88.5|29.4|33.1|13.4|270|10.0|56|34|6|3|1
575-0008|5.2|5.6|15.2|45.0|86.5|29.2|33.6|12.7|220|9.4|62|28|5|4|1
575-0009|4.4|7.3|12.9|39.0|88.6|29.5|33.3|13.6|290|10.2|54|36|6|3|1
575-0010|4.9|6.3|14.4|43.3|88.4|29.7|33.4|13.0|255|9.6|58|32|6|3|1
;
run;
