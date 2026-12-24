options obs=100; /* cap input rows for the captured run */
/* sample stand-in for SampleTest (the output of PROC SURVEYSELECT on the merged scanner data) */
data SampleTest;
  length L5 $40;
  do i = 1 to 40;
    k = mod(i*7, 8);
    if k = 0 then L5 = 'FOLGERS CLASSIC ROAST';
    else if k = 1 then L5 = 'MAXWELL HOUSE ORIGINAL';
    else if k = 2 then L5 = 'PRIVATE LABEL GROUND';
    else if k = 3 then L5 = 'STARBUCKS HOUSE BLEND';
    else if k = 4 then L5 = 'EIGHT O CLOCK BEAN';
    else if k = 5 then L5 = 'CHOCK FULL O NUTS';
    else if k = 6 then L5 = 'FOLGERS BLACK SILK';
    else L5 = 'DUNKIN DONUTS';
    Dollars = 5 + mod(i*13, 11);
    output;
  end;
  drop i k;
run;
