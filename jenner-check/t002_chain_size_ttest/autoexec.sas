options obs=100; /* cap input rows for the captured run */
/* sample stand-in for hypo1_t5 (Folgers ground coffee in six chains) */
data hypo1_t5;
  length Chain_size $5;
  do chain = 1 to 6;
    do Week = 1 to 12;
      if chain <= 3 then Chain_size = 'Large'; else Chain_size = 'Small';
      Avg_Feature = 0.10 + 0.02*chain + 0.01*mod(Week*chain, 5);
      Avg_Display = 0.05 + 0.015*chain + 0.01*mod(Week+chain, 4);
      WtdAvgPrice = 0.30 + 0.01*mod(Week*chain, 7) - 0.005*chain;
      output;
    end;
  end;
  drop chain;
run;
