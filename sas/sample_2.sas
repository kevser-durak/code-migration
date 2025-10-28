title "Frequency Counts for All Columns";
proc freq data=sashelp.cars;    /*1*/
run;
title;

title "Frequency Counts for TYPE or ORIGIN";
proc freq data=sashelp.cars;    
    tables type origin;         /*2*/
run;
title;

title "Frequency Counts for Combination of TYPE and ORIGIN";
proc freq data=sashelp.cars;    
    tables type*origin;         /*3*/
run;
title;