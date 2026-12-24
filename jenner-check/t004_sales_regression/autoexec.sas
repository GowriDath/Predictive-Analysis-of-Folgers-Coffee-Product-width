options obs=100; /* cap input rows for the captured run */
/* sample stand-in for Regression4 (weekly Folgers ground coffee aggregates) */
data Regression4;
  length Brand7 $8;
  Brand7 = 'FOLGERS';
  do Week = 1 to 52;
    TotUnits = 9000 + 300*sin(Week/4) + 40*mod(Week*3, 7);
    Tot_ounce = TotUnits*12 + 25*mod(Week*5, 9);
    Av_Price = 0.28 + 0.01*cos(Week/5) + 0.001*mod(Week, 4);
    Av_Pcut = 0.10 + 0.05*mod(Week*2, 6)/6;
    Av_F = 0.15 + 0.1*mod(Week*3, 8)/8;
    Av_D = 0.08 + 0.12*mod(Week*5, 7)/7;
    TotDollars = 2000 + 1.5*TotUnits - 4000*Av_Price + 3000*Av_F + 2500*Av_D + 120*mod(Week*11, 13);
    output;
  end;
run;
