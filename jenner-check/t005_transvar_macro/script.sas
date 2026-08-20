/* Caller for the %transvar macro defined in RV575_MockDemogs_AY.sas (lines 1408-1420).
   The macro is a small wide-to-long transpose helper, called 9 times in the source
   (lines 1435-1443) against diarySyswide -- a dataset assembled over ~1300 lines
   earlier in the same program from mddat.dcs (an external CRF mock dataset under an
   unavailable libname). Rather than reconstructing that pipeline, this bundle supplies
   a small mock wide-format diary dataset with the day1-day14 column pattern %transvar
   expects (dcsfatigue_day1 .. dcsfatigue_day14) for 3 subjects, and calls the macro
   body verbatim, unmodified from the source. */

%macro transvar (data= , out1= , varset= ,out2= , setL= );
proc transpose data=&data out=&out1;
  by subjid visit;
  var &varset._day1-&varset._day14 ;
run;

data &out2;
  set &out1 (rename=(col1=&varset));
  day=input(substr(_name_, &setL), 5.);
  drop _name_;
run;
proc sort data=&out2;by subjid visit day;run;
%mend;

%transvar(data=diarysyswide , out1=transfatigue1 , varset=dcsfatigue ,out2=fatigueL , setL=15);

proc print data=fatigueL noobs;
var subjid visit day dcsfatigue;
run;
