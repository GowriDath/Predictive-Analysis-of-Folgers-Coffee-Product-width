data SampleTest;
set SampleTest;
Brand_test = scan(L5, 1);
run;

Data Quest_3;
set SampleTest;
if Brand_test = 'FOLGERS' then Brand_F = 'FOLGERS';
else if Brand_test='MAXWELL' then Brand_M='MAXWELL HOUSE';
else if Brand_test='PRIVATE' then  Brand_P='PRIVATE LABEL';
else if Brand_test='STARBUCKS' then Brand_S='STARBUCKS';
else if Brand_test='EIGHT' then Brand_E='EIGHT O CLOCK';
else if Brand_test='CHOCK' then Brand_C='CHOCK FULL O NUTS';
else Brand_0='OTHERS';
run;

proc print data=Quest_3 (obs=10) ; run;
proc freq data=Quest_3; table Brand_F Brand_M Brand_P Brand_S Brand_E Brand_0 Brand_C;run;
options missing='';
data q3_cat;
set Quest_3;
Brand7=catx("",Brand_F,Brand_M,Brand_P,Brand_S,Brand_E,Brand_C,Brand_0);
run;
proc freq data=q3_cat; table Brand7;run;

