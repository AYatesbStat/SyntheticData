options obs=100; /* cap input rows for the captured run */

/* Mock stand-in for mddat.randomization (original libname MDdat pointed at
   /group/Stat/NEW/RV575/DataLive/MockData, not available outside the author's
   environment). Shape: subjid + randdat (SAS date), matching what RV575_MockDemogs_AY.sas
   reads via `set Mddat.randomization; keep subjid randdat; where randdat ne .;` */
data randomization;
	length subjid $8;
	format randdat mmddyy10.;
	input subjid $ randdat mmddyy10.;
	datalines;
575-0001 06/01/2022
575-0002 06/01/2022
575-0003 06/02/2022
575-0004 06/02/2022
575-0005 06/03/2022
575-0006 06/03/2022
575-0007 06/06/2022
575-0008 06/06/2022
575-0009 06/07/2022
575-0010 06/07/2022
575-0011 06/08/2022
575-0012 06/08/2022
575-0013 06/09/2022
575-0014 06/09/2022
575-0015 06/10/2022
575-0016 .
575-0017 .
575-0018 06/13/2022
575-0019 06/13/2022
575-0020 06/14/2022
;
run;
