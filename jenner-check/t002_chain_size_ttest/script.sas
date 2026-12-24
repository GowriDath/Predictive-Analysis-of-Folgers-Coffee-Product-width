proc ttest data=hypo1_t5;
var Avg_Feature;
class Chain_Size; run; 

proc ttest data=hypo1_t5;
var Avg_Display;
class Chain_Size; run;

proc ttest data=hypo1_t5;
var WtdAvgPrice;
class Chain_Size; run;

proc means data =hypo1_t5;
var WtdAvgPrice;
class Chain_Size;
run;
