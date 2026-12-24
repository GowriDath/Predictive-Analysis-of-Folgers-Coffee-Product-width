options obs=100; /* cap input rows for the captured run */
/* sample stand-in for TS2 (weekly Folgers ground coffee sales) */
data TS2;
  do Week = 1 to 60;
    TotDollars = 50000 + 150*Week + 4000*sin(Week/3) + 1500*mod(Week*7, 5);
    output;
  end;
run;
