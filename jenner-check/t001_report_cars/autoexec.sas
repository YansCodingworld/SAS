options obs=100; /* cap input rows for the captured run */
/* stand-in for the author's hw.cars table */
libname hw '.';
data hw.cars; set sashelp.cars; run;
