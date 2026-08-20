options obs=100; /* cap input rows for the captured run */

/* Mock stand-in for local_0002 (a one-subject filter of local_0001, itself built
   over ~900 lines from mddat.dcl -- an external CRF mock dataset under
   libname MDdat "/group/Stat/NEW/RV575/DataLive/MockData", not available outside the
   author's environment). Columns match what the PROC SGPANEL step reads: subjid,
   visit, loc_symp (symptom label used by panelby), day (1-8), and Intensity
   (0-4 severity grade) -- a small trellis-plot-worthy shape across 2 visits and
   2 symptom types. */
data local_0002;
	length subjid $8 loc_symp $12;
	infile datalines dlm='|' missover;
	input subjid $ visit loc_symp $ day Intensity;
	datalines;
575-0014|1|Pain|1|1
575-0014|1|Pain|2|2
575-0014|1|Pain|3|2
575-0014|1|Pain|4|1
575-0014|1|Pain|5|0
575-0014|1|Pain|6|0
575-0014|1|Pain|7|0
575-0014|1|Pain|8|0
575-0014|1|Induration|1|0
575-0014|1|Induration|2|1
575-0014|1|Induration|3|1
575-0014|1|Induration|4|0
575-0014|1|Induration|5|0
575-0014|1|Induration|6|0
575-0014|1|Induration|7|0
575-0014|1|Induration|8|0
575-0014|2|Pain|1|2
575-0014|2|Pain|2|3
575-0014|2|Pain|3|2
575-0014|2|Pain|4|1
575-0014|2|Pain|5|0
575-0014|2|Pain|6|0
575-0014|2|Pain|7|0
575-0014|2|Pain|8|0
575-0014|2|Induration|1|1
575-0014|2|Induration|2|2
575-0014|2|Induration|3|1
575-0014|2|Induration|4|0
575-0014|2|Induration|5|0
575-0014|2|Induration|6|0
575-0014|2|Induration|7|0
575-0014|2|Induration|8|0
;
run;
