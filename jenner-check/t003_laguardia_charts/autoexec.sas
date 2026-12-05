options obs=100; /* cap input rows for the captured run */
/* stand-in for the author's data1.laguardia table */
libname data1 '.';
data data1.laguardia;
  length Dest $4;
  input Dest $ Revenue Boarded;
  datalines;
LON 52000 310
LON 48000 290
PAR 31000 200
PAR 36000 230
FRA 28000 180
FRA 33000 210
ROM 25000 150
ROM 29000 175
MAD 22000 120
MAD 26000 160
LON 55000 335
PAR 30000 195
;
run;
