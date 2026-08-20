/* Adapted from RV575_MockDemogs_AY.sas (lines 1017-1030): the local-reactogenicity
   PROC SGPANEL trellis plot. Original filtered local_0001 (itself built from ~900
   lines of diary-card processing against mddat.dcl, an external CRF mock dataset
   under an unavailable libname) down to one subject via `where subjid in ('575-0014')`.
   Substituted a small inline mock dataset (local_0002) shaped exactly like what the
   filter would have produced: subjid, visit, loc_symp (symptom label), day, and
   Intensity (severity grade), for 2 visits x 2 symptom types. The SGPANEL step itself
   -- panelby, series plot, axis attributes -- is unchanged from the source. */

ods graphics on / width=9in;
proc sgpanel data=local_0002;
panelby  visit loc_symp/ novarname skipemptycells layout=lattice  sort=data  rows=4 ;
title height=14pt  "Local reactogenicity Intensity Grading" ;
series x=day y=Intensity / lineattrs=(color=CX708090 thickness=3);
rowaxis grid  gridattrs=(thickness=1 color=white) label="Sympom intensity grade" labelattrs=(size=12 weight=bold) values=(0 1 2 3 4) ;
colaxis grid gridattrs=(thickness=1 color=white) label="diary card day" labelattrs=(size=12 weight=bold) values=(1 2 3 4 5 6 7 8) ;
run;
