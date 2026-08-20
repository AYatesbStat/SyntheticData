options obs=100; /* cap input rows for the captured run */

/* Mock stand-in for datalive.ae (original libname datalive pointed at
   /group/Stat/NEW/RV575/DataLive/MockData, not available outside the author's
   environment). Shape matches what RV575_AE_MedDRA.sas reads: subjid, aespid, aeterm. */
data ae;
	length subjid $8 aeterm $30;
	infile datalines dlm='|';
	input subjid $ aespid aeterm $;
	datalines;
575-0001|1|injection site pain
575-0001|2|fatigue
575-0002|1|headache
575-0003|1|injection site pain
575-0004|1|fever
575-0005|1|nausea
575-0006|1|fatigue
575-0007|1|chills
575-0008|1|headache
575-0009|1|muscle aches
;
run;

/* Mock stand-in for the PROC IMPORT of Mock_AE_Term_coded.xlsx (a manually MedDRA-coded
   export, produced offline and not available in this repo). Columns match what the
   import would have produced: aeterm + a MedDRA preferred term. */
data meddra_code;
	length aeterm $30 meddra_pt $30;
	infile datalines dlm='|';
	input aeterm $ meddra_pt $;
	datalines;
INJECTION SITE PAIN|Injection site pain
FATIGUE|Fatigue
HEADACHE|Headache
FEVER|Pyrexia
NAUSEA|Nausea
CHILLS|Chills
MUSCLE ACHES|Myalgia
;
run;
