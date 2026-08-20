/* Adapted from RV575_MockDemogs_AY.sas (lines 82-231, 260-270).
   Original reads Mddat.randomization from libname MDdat "/group/Stat/NEW/RV575/DataLive/MockData"
   and writes to mddat.demogsim. Here the external libname is replaced with a small inline
   mock "randomization" dataset (loaded from input/randomization.csv via autoexec.sas) and the
   output target is the WORK library so the script runs standalone. The probabilistic data-
   generation logic (rand() calls, arrays, probability tables) is untouched from the original. */

proc format ;
value gendr 1="Male" 2="Female" 3="Transgender";
value sex 1="Male" 2="Female" 3="Undiferentiated";
value agecat 1="18-20" 2="21-24" 3="25-34" 4="35-44" 5="45-55";
value etnc 1="Non-Hispanic/Latino" 2="Hispanic/Latino";
value raceRoot 1="White" 2="Black or African American" 3="Asian" 4="American Indian/Alaska Native" 5="Multi-racial" 6="Native Hawaiian/Pacific Islander" 7="Other, Specify";
value edu 1="Primary Education" 2="Secondary Education" 3="Undergraduate Degree" 4="Graduate Degree" 99="Other,Specify";
value occupat 1="Business" 2="Constrution/Trade" 3="Education" 4="Food/Retail" 5="Government" 6=" Health" 7="Legal"
				8="Science/Research" 9="Student" 10="Transportation" 11="Retired/Not Working";
value lclsymp 1="dclpain" 2="dclitch" 3="dclindur" 4="dcleryth";
run;

/**********************************SECTION 1 : Demographic CRF*****************************************/
/***********A) Data generation for enrolled participants***************************************************************/
/*****Per Protocol, only enrolled participants will have demographic data collected, so demographic data is
	only generated for those participants who have an enrollment date.
	However, the screening procedure requires a pregnancy test be taken by women.*/
data randIDs;
set randomization;
keep subjid randdat;
where randdat ne . ;
run;

data demogsim (drop=i raceperm1 raceperm2  raceothint);

retain subjid randdat gender biosex age agecat ethnic race raceoth race1 race2 race3 race4 race5 edlevel_scorres occup     ;
length raceoth $20;
set randids ;
call streaminit(432121);

array ageprob[5] _temporary_ (.077 .080 .383 .27 .19);/*probabilities of age group based on census data*/
array genderprob[3] _temporary_ (.47 .51 .02)   ;
array sexgendif [2] _temporary_ (.95 .05);
array ethnicp [2] _temporary_ (.889 .111);
array nonHSLatRace [7] _temporary_ ( .408 .495 .044 .002 .032  .0 .019 );
array HSlatRace [7] _temporary_ (.39 .08 .01 .02 .11 0 .39 );
array racemult [5] _temporary_ (.40 .30 .20 .05 .05);
array edudist [5] _temporary_ (.08 .17 .16 .25 .34);
array occdist [11] _temporary_ (0.28 0.08 0.054 0.127 0.114 0.072 0.0196 0.0182 0.089 0.047 0.089);
do i=1 to 60;

	/*gender*/
	gender=rand("Table", of genderprob[*]);
/*biological sex*/
	if  gender in (3) then biosex=rand("uniform",3,4);
		else biosex=rand("table",of sexgendif[*]);
	if biosex=1 then biosex=gender;
		else if biosex=2 then biosex=3;
		if biosex>3.51 then biosex=2;
		else if 3<biosex<=3.51 then biosex=1;
	agecat= rand("Table", of ageprob[*]);
		if agecat=1 then age=rand("Uniform",18,20);/*7.7%*/
		else if agecat=2 then age=rand("Uniform",21,24); /*8%*/
		else if agecat=3 then age=rand("Uniform",25,34); /*38.3%*/
		else if agecat=4 then age=rand("Uniform",35,44); /*27%*/
		else if agecat=5 then age=rand("Uniform",45,55); /*19%*/
		age=round(age);

ethnic=rand("table",of ethnicp[*]);
	if ethnic in (1) then
		do;
		race=rand("table", of nonHSLatRace[*]);
		if race in (7) then raceothint=rand("Integer",1,5);
		end;
	else if ethnic in (2) then
	   do;
	   	race=rand("table", of HSlatRace[*]);
		if race in (7) then raceothint=rand("Integer",6,10);
		end;
	if race NOT in (7) then raceothint=.;
	if raceothint in (1) then raceoth= "Turkish";
	if raceothint in (2) then raceoth= "East Indian";
	if raceothint in (3) then raceoth= "Saudi Arabian";
	if raceothint in (4) then raceoth= "Nepalis";
	if raceothint in (5) then raceoth= "Iranian";
	if raceothint in (6) then raceoth= "Haitian";
	if raceothint in (7) then raceoth= "Philipino";
	if raceothint in (8) then raceoth= "Brazilian";
	if raceothint in (9) then raceoth= "Peruvian Mestizo";
	if raceothint in (10) then raceoth= "Spanish, from Spain";
	if raceothint in(.) then raceoth=" ";

	if race in (5) then
		do;
			raceperm1=rand("Integer", 1,5);
			raceperm2=rand("Integer", 1,5);
		end;
		 if race not in (5) then
			do;
				raceperm1=.;
				raceperm2=.;
			end;

 		if race in (5) AND raceperm1=raceperm2 then raceperm1+1;

 				if raceperm1 in (1) or raceperm2 in (1) then race5=1;
 				  if raceperm1 in (2) or raceperm2 in (2) then race3=1;
 				  if raceperm1 in (3) or  raceperm2 in (3) then race2=1;
 				  if raceperm1 in (4) or raceperm2 in (4) then race1=1;
 				  if raceperm1 in (5) or raceperm2 in (5) then race4=1;

 			else if race not in (5) then do;
 						race5=.;
 						race3=.;
 						race2=.;
 						race1=.;
 						race4=.;
 				end;
 	edlevel_scorres= rand("Table", of edudist[*]);
 	if edlevel_scorres in (5) then edlevel_scorres=99;
 	occup=rand("Table", of occdist [*] );

	end;

	run;

proc freq data=demogsim;
table agecat gender biosex ethnic race edlevel_scorres occup;
format gender gendr.;
format biosex sex.;
format agecat agecat.;
format ethnic etnc.;
format race raceroot.;
format edlevel_scorres edu.;
format occup occupat.;
run;
