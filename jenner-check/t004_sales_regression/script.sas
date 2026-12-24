Data Regression5;
set Regression4;
Display_PCut= Av_D*Av_Pcut;
Display_Feat= Av_D*Av_F;
Dis_F_Pcut = Av_Pcut*Av_D*Av_F;
run;

proc reg data= Regression5;
model TotDollars = Av_price Av_Pcut Av_D Av_F Tot_ounce TotUnits Display_PCut Display_Feat Dis_F_Pcut/vif stb;
run;

proc means data=Regression5;
var TotDollars Av_price Av_Pcut Av_D Av_F Tot_ounce TotUnits Display_PCut Display_Feat Dis_F_Pcut;
run;

