options obs=200; /* cap input rows for the captured run */

/* Mock stand-in for AEbaseC, the dataset %AEdates is called against in the source
   (RV575_AEcrf_AY.sas lines 299-311). AEbaseC is itself built up over ~150 lines from
   mddat.dcl / mddat.dcs / mddat.vac -- three external CRF mock datasets under
   libname MDdat "/group/Stat/NEW/RV575/DataLive/MockData", not available outside the
   author's environment. This supplies the shape %AEdates actually consumes: one row per
   subjid/visit/day (day 1-14) with a vacvisdat anchor date, an aestdat placeholder, and
   a dclpain severity grade (0-4) -- the long-form equivalent of what proc transpose
   inside the macro expects to pivot to dclpain_1..dclpain_14. Two subjects: one with a
   run of grade-3+ days (triggers an AE window), one entirely below threshold (dropped
   by the macro's delflg logic), matching the branch structure exercised by the original
   13 %aedates(...) calls. */
data mockdiary;
	length subjid $8;
	format vacvisdat aestdat mmddyy10.;
	infile datalines dlm='|' missover;
	input subjid $ visit vacvisdat :mmddyy10. aestdat :mmddyy10. day dclpain;
	datalines;
575-0001|1|06/01/2022|06/01/2022|1|1
575-0001|1|06/01/2022|06/01/2022|2|2
575-0001|1|06/01/2022|06/01/2022|3|3
575-0001|1|06/01/2022|06/01/2022|4|3
575-0001|1|06/01/2022|06/01/2022|5|2
575-0001|1|06/01/2022|06/01/2022|6|1
575-0001|1|06/01/2022|06/01/2022|7|0
575-0001|1|06/01/2022|06/01/2022|8|0
575-0001|1|06/01/2022|06/01/2022|9|0
575-0001|1|06/01/2022|06/01/2022|10|0
575-0001|1|06/01/2022|06/01/2022|11|0
575-0001|1|06/01/2022|06/01/2022|12|0
575-0001|1|06/01/2022|06/01/2022|13|0
575-0001|1|06/01/2022|06/01/2022|14|0
575-0002|1|06/02/2022|06/02/2022|1|0
575-0002|1|06/02/2022|06/02/2022|2|0
575-0002|1|06/02/2022|06/02/2022|3|0
575-0002|1|06/02/2022|06/02/2022|4|0
575-0002|1|06/02/2022|06/02/2022|5|0
575-0002|1|06/02/2022|06/02/2022|6|0
575-0002|1|06/02/2022|06/02/2022|7|0
575-0002|1|06/02/2022|06/02/2022|8|0
575-0002|1|06/02/2022|06/02/2022|9|0
575-0002|1|06/02/2022|06/02/2022|10|0
575-0002|1|06/02/2022|06/02/2022|11|0
575-0002|1|06/02/2022|06/02/2022|12|0
575-0002|1|06/02/2022|06/02/2022|13|0
575-0002|1|06/02/2022|06/02/2022|14|0
;
run;
