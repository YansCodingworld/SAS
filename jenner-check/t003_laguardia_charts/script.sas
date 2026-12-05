/*2.a*/
libname data1 '.';
proc print data=data1.laguardia;
run;
/*2.b*/
proc gchart data=data1.laguardia;
	hbar dest / sumvar=revenue type=mean;
	format revenue dollar12.2;
run;

/*2.c*/
proc gplot data=data1.laguardia;
plot revenue * boarded /  regeqn haxis=50 to 350 by 30;
symbol color=green v=star i=rlCLM98;
label Revenue='Flight Revenue'
	  boarded='Number of Passengers Boarded';
run;
quit;


