* Creating a differenced variable;
data TS3; 
set TS2; 
dTotDollars=dif(TotDollars); 
lTotDollars=lag(TotDollars);
ldTotDollars=lag(dTotDollars);
run; 

%let ylist = TotDollars;
%let dylist = dTotDollars;
%let time = week;
%let lylist = lTotDollars;
%let trend = trend;
%let xlist = TotUnits WP WD WF;



proc means data=TS3;
var &ylist &dylist &time;
run;
/*Durbin Watson Autocorrelation test*/

proc autoreg data=TS3;
   model TotDollars = Week/dwprob;
run;
proc arima data=TS3;
identify var=&ylist stationarity=(adf);
run;

