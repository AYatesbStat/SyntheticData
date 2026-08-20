/* Caller for the %AEdates macro defined in RV575_AEcrf_AY.sas (lines 187-297).
   The macro is never called standalone in the original repo -- it is invoked 13 times
   (lines 299-311) against AEbaseC, a dataset built up over ~150 lines earlier in the
   same program from mddat.dcl/mddat.dcs/mddat.vac (three external CRF mock datasets
   under libname MDdat "/group/Stat/NEW/RV575/DataLive/MockData"). Rather than
   reconstructing that whole multi-step pipeline, this bundle supplies a small mock
   dataset shaped exactly like AEbaseC's inputs to %AEdates (subjid, visit, vacvisdat,
   aestdat, plus 14 daily severity-grade columns dclpain_1..dclpain_14) and calls the
   macro definition verbatim, unmodified from the source. */

options mlogic mprint  symbolgen mprintnest spool;
%macro AEdates(data= , var= ,aeterm=, st=, ed=);
proc transpose data=&data out=trans&var prefix=&var.day_;
    by subjid visit vacvisdat aestdat ;
    id day;
    var &var;
run;
data process1;
retain subjid  visit vacvisdat aestdat &var.day_1-&var.day_14;
set trans&var;
if &var.day_1 <3 and &var.day_2<3 and &var.day_3<3 and &var.day_4<3 and &var.day_5<3 and &var.day_6<3 and &var.day_7<3 and &var.day_8<3  and
	&var.day_9<3  and &var.day_10<3  and &var.day_11<3  and &var.day_12<3  and &var.day_13<3  and &var.day_14<1   then delflg=1;
if delflg=1 then delete;
drop _name_ delflg;
run;

data enddates&var;
set process1;
array varday [14] &var.day_1-&var.day_14;
array AEsubstart_ [16];
array AEsubend_ [16];

/***********Do loop for generating start dates***************/
do i=1 to dim(varday);
  j=i-1;
		if i=1 then do;
			if varday[i] ne . then dayset= input(compress(vname(varday[i]),,'kd'), 6.);
			if varday[i] ne . then AEsubstart_[i]=intnx('day', vacvisdat, dayset);
		end;
		else do;
			if varday[i] ne . then dayset= input(compress(vname(varday[i]),,'kd'), 6.);
			if varday[i] ne . then do;
				if varday[j]=varday[i] then AEsubstart_[i]=AEsubstart_[j];
				else if varday[j] ne varday[i] then	do;
					AEsubstart_[i]=intnx('day', vacvisdat, dayset);
					AEsubend_[j]=AEsubstart_[i]-1;
					if varday[j]=. and varday[i] ne . then AEsubend_[j]=.;
				end;
			end;
			if varday[i]=. and varday[j] ne . then do;
				dayset= input(compress(vname(varday[j]),,'kd'), 6.);
				AEsubend_[j]=intnx('day', vacvisdat, dayset);
			end;
		end;
	if i=14 then do;
		AEsubend_[i]=intnx('day',AEsubstart_[i],rand('uniform',1,3));
	end;
end;
/*************Do loop for generating End dates*************/
format AEsubstart_1-AEsubstart_16 mmddyy10.;
format AEsubend_1-AEsubend_16 mmddyy10.;
drop  i j dayset ;
run;

proc transpose data=enddates&var out=transback&var;
  by subjid visit;
  var &var.day_1-&var.day_14;
run;

data return&var;
	length AeTerm $20;
  set transback&var (rename=(col1=aeSEV));
  day=input(substr(_name_,index(_name_,'_')+1), 5.);
  drop _name_;
  AeTerm=&AeTerm;
run;

proc transpose data=enddates&var out=transbackstrt&var;
  by subjid visit;
  var AEsubstart_1-AEsubstart_14;
run;

data returnstart&var;
  set transbackstrt&var (rename=(col1=AEstdat));
  day=input(substr(_name_,index(_name_,'_')+1), 5.);
  drop _name_;
run;

proc transpose data=enddates&var out=transbackend&var;
  by subjid visit;
  var AEsubend_1-aesubend_14;
run;

data returnend&var;
  set transbackend&var (rename=(col1=AEendat));
  day=input(substr(_name_,index(_name_,'_')+1), 5.);
  drop _name_;
run;

proc sort data=return&var; by subjid visit day;run;
proc sort data=returnstart&var; by subjid visit day;run;
proc sort data=returnend&var; by subjid visit day;run;

data AEdates_&var;
merge return&var returnstart&var returnend&var;
by subjid visit day;
run;

%mend;

%AEdates(data=mockdiary, var=dclpain, AeTerm="Localized Pain");

proc print data=AEdates_dclpain noobs;
var subjid visit day aesev aestdat aeendat aeterm;
format aestdat aeendat mmddyy10.;
run;
