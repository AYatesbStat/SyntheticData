options obs=100; /* cap input rows for the captured run */

/* Mock stand-in for diarySyswide, the dataset %transvar is called against in the
   source (RV575_MockDemogs_AY.sas lines 1435-1443). diarySyswide is itself assembled
   over ~1300 lines earlier in the same program from mddat.dcs, an external CRF mock
   dataset under libname MDdat "/group/Stat/NEW/RV575/DataLive/MockData" (not
   available outside the author's environment). This supplies just the wide-format
   column shape %transvar's PROC TRANSPOSE consumes for one symptom (dcsfatigue_day1
   .. dcsfatigue_day14), one row per subjid/visit, for 3 mock subjects. */
data diarysyswide;
	length subjid $8;
	infile datalines dlm='|' missover;
	input subjid $ visit
		dcsfatigue_day1-dcsfatigue_day14;
	datalines;
575-0001|1|1|2|3|2|1|0|0|0|0|0|0|0|0|0
575-0002|1|0|0|1|1|1|0|0|0|0|0|0|0|0|0
575-0003|1|2|2|2|3|3|2|1|0|0|0|0|0|0|0
;
run;
