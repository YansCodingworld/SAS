libname hw ".";
/*3.a*/
proc print data=hw.military;
run;
Data Airforce(keep= type code state airport)
	 Army (drop=airport)
	 Marines(keep=code state) 
	 Naval;
	 set hw.military;
if Type='Air Force' then output Airforce;
else if Type='Army' then output Army;
else if Type='Marines' then output Marines;
else if Type='Naval' then output Naval;
run;

/*3.b*/
proc contents data=hw.military;
run;
proc contents data=airforce;
run;
proc contents data=army;
run;
proc contents data=marines;
run;
proc contents data=naval;
run;
/*There are 137 observations in Military data set.;
  There are 64 observations in  dataset Airforce.;
  There are 41 observations in  dataset Army;
  There are 4 observations in dataset Marine;
  There are 28 observations in dataset Naval;
*/
/*3.c*/
Data m1;
Set hw.military;
AwardsRT+Awards;
Run;
Proc print data=m1;
Run;

Data m2;
Set hw.military;
AwardsRT=sum(AwardsRT,Awards);
Retain;
Run;
Proc print data=m2;
Run;

/*3.d*/
Proc sort data=hw.military out=militarysorted;
By state;
Run;
data m3;
set hw.military;
by State;
if First.State then TotalAwards=0;
TotalAwards+Awards;
if Last.State; 
keep State TotalAwards;
run;
proc print data=m3;
run;


