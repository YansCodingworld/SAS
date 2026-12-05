options obs=100; /* cap input rows for the captured run */
/* stand-in for the author's hw.military table */
libname hw '.';
data hw.military;
  length Type $10 Code $4 State $2 Airport $20;
  input Type & $10. Code $ State $ Airport $ Awards;
  datalines;
Air Force  AF01 CA Edwards 5
Air Force  AF02 CA Travis 3
Marines  MR02 CA Pendleton 3
Naval  NV02 CA SanDiego 5
Naval  NV03 FL Pensacola 2
Army  AR02 GA FortBenning 6
Army  AR03 NC FortBragg 2
Marines  MR01 NC Lejeune 1
Air Force  AF03 TX Lackland 7
Army  AR01 TX FortHood 4
Naval  NV01 VA Norfolk 8
;
run;
