/* cap input rows for the captured run */
options obs=100;

/* Mock the external SALES library the script reads from.
   sample_1.sas expects sales.transactions sorted by customer_id,
   with numeric customer_id and amount columns. */
data sales_transactions;
    input customer_id amount;
    datalines;
1001 120.50
1001 75.00
1001 30.25
1002 200.00
1002 45.75
1003 15.00
1003 60.00
1003 22.50
1003 10.00
1004 500.00
1005 12.00
1005 88.00
;
run;

proc sort data=sales_transactions;
    by customer_id;
run;

libname sales (work);
data sales.transactions;
    set sales_transactions;
run;
