/*1.a*/
libname hw '.';
proc format;	
	value sizefmt
	low-<2='Less than 2.0 L'
	2-4  ='Between 2.0 and 4.0 L'
	4<-high='More than 4.0 L';
	
ods listing file='cars1.lst';	
proc report data=hw.cars;
title 'List Report of Vehicle Prices';
options pageno=1;
column MSRP Type EngineSize;
define Type / width=10 'Type of Vehicle';
define EngineSize / format=sizefmt. width=22;
define MSRP / format=dollar8.0 width=25 'Manufacture‘s 
										Suggested Retail Price';
run;
ods listing close;

/*1.b*/
ods listing file='cars2.lst';

proc report data=hw.cars headline;
title 'Summary Report of Vehicle Prices';
options pageno=1;
column MSRP Type EngineSize;
define Type / group width=10 'Type of Vehicle';
define EngineSize / group format=sizefmt. width=22;
define MSRP/ mean format=dollar8.0 width=25 'Manufacture‘s 
											Suggested Retail Price';
break after Type / summarize ol dul;
rbreak after / summarize dol;
run;

ods listing close;

