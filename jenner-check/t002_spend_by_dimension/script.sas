/* Adapted from "Analysis Code.sas" (SufiSheikh01/Customer-Segmentation-and-
   Purchase-Behavior-Analysis), the "Calculate overall spend based on
   products" / "total spend per state" / "total spend per payment method"
   section (original lines 122-161). GROUP BY + SUM + ORDER BY logic is the
   author's, unmodified; the "combined" input table is a mock stand-in for
   their Customer x Order join (built in autoexec.sas). The trailing
   "where monotonic() <= 5" row-limit clauses are replaced with
   "proc sql outobs=5" -- MONOTONIC() is an undocumented, unsupported
   PROC SQL function in real SAS, so OUTOBS= (documented) reproduces the
   author's intent (top-5 preview) faithfully. */

/* Calculate overall spend based on products */
proc sql;
    create table product_spend as
    select Product_ID, P_CATEGORY, sum(Selling_price) as Total_Spend
    from combined
    group by Product_ID, P_CATEGORY
    order by Total_Spend desc;
quit;
proc sql outobs=5;
  select Product_ID, P_CATEGORY, Total_Spend
  from product_spend;
quit;

/* Calculate total spend per state */
proc sql;
    create table state_spend as
    select State, sum(Selling_price) as Total_Spend
    from combined
    group by State
    order by Total_Spend desc;
quit;
proc sql outobs=5;
  select State, Total_Spend
  from state_spend;
quit;

/* Calculate total spend per payment method */
proc sql;
    create table payment_spend as
    select PaymentMethod, sum(Selling_price) as Total_Spend
    from combined
    group by PaymentMethod
    order by Total_Spend desc;
quit;
proc sql outobs=5;
  select PaymentMethod, Total_Spend
  from payment_spend;
quit;
