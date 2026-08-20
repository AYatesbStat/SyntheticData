/* Adapted from RV575_Mock_MLP.sas (lines 304-375): the trial's block randomization
   scheme via PROC PLAN, seeded for reproducibility, plus the treatment-to-group
   recoding and the append/freq summary. This block is fully self-contained in the
   source (PROC PLAN generates its own factor/treatment assignments; the two
   `data random*` steps only consume rlist1a/rlist1b/rlist2 from PROC PLAN) -- no
   external libname or mock data substitution was needed for this section. Logic
   is unmodified from the source. */

*Randomize sentinel group;
proc plan seed= 12345678;
factors
strat=1 ordered  /*Strata*/
blocks=1 ordered /*Number of times blocks required to achieve total sample size*/
bsize=6 ordered /*Block size. This number matches the treatment number, so that every treatment is represented in
each block*/;
treatments trt=6;  *I'm being lazy - 4 of these treatments are active, and one is placebo;
output out=rlist1a;
run; quit;

*Randomize rebalancing group;
proc plan seed= 12345678;
factors
strat=1 ordered  /*Strata*/
blocks=1 ordered /*Number of times blocks required to achieve total sample size*/
bsize=9 ordered /*Block size. This number matches the treatment number, so that every treatment is represented in
each block*/;
treatments trt=9;  *I'm being lazy - 4 of these treatments are active, and one is placebo;
output out=rlist1b;
run; quit;

*Randomize remaining participants;
proc plan seed= 12345678;
factors
strat=1 ordered  /*Strata*/
blocks=15 ordered /*Number of times blocks required to achieve total sample size*/
bsize=3 ordered /*Block size. This number matches the treatment number, so that every treatment is represented in
each block*/;
treatments trt=3;  *I'm being lazy - 4 of these treatments are active, and one is placebo;
output out=rlist2;
run; quit;

*clean up output, Sentinel group;
data random1a;
length treatment $ 11 stratification $ 11;
set rlist1a;
If trt in (1) then randgroup = 'Group 1';
ELSE if trt in (2) then randgroup = 'Group 1';
else if trt in (3) then randgroup = 'Group 1';
else if trt in (4) then randgroup = 'Group 1';
else if trt in (5) then randgroup = 'Group 2';
else if trt in (6) then randgroup = 'Group 3';
run;

*clean up output, rebalancing group;
data random1b;
length treatment $ 11 stratification $ 11;
set rlist1b;
If trt in (1) then randgroup = 'Group 1';
ELSE if trt in (2) then randgroup = 'Group 2';
else if trt in (3) then randgroup = 'Group 2';
else if trt in (4) then randgroup = 'Group 2';
else if trt in (5) then randgroup = 'Group 2';
else if trt in (6) then randgroup = 'Group 3';
else if trt in (7) then randgroup = 'Group 3';
else if trt in (8) then randgroup = 'Group 3';
else if trt in (9) then randgroup = 'Group 3';
run;
*clean up output;
data random2;
length treatment $ 11 stratification $ 11;
set rlist2;
If trt in (1) then randgroup = 'Group 1';
ELSE if trt in (2) then randgroup = 'Group 2';
else if trt in (3) then randgroup = 'Group 3';
run;

Proc append base=random1a data=random1b ; run;
proc freq data=random1a; tables randgroup; run;
proc append base=random1a data=random2; run;
proc freq data=random1a; tables randgroup; run;
