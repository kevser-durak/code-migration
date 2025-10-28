proc sort data=sashelp.class out=class_sort; 
    by Age desending Height;              /*1*/
run;

title "Listing of SASHELP.CLASS Sorted by Age, Height";
proc print data=class_sort;               /*2*/
run;
title;