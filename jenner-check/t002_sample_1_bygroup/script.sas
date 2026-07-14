data work.summary;
    set sales.transactions;
    by customer_id;
    if first.customer_id then total_sales = 0;
    total_sales + amount;
    if last.customer_id then output;
    keep customer_id total_sales;
run;

proc print data=work.summary;
    title "Total sales per customer";
run;
title;
