/* Adapted from "Analysis Code.sas" (SufiSheikh01/Customer-Segmentation-and-
   Purchase-Behavior-Analysis). The PROC IMPORT of Customer.xlsx/Order.xlsx
   from a personal cloud path is replaced by the Customer/Orders tables
   built in autoexec.sas; the join, cleanup, and segmentation logic below
   are the author's, unmodified in substance. The original "data Order;
   set ; ..." step (an empty SET with no source dataset) is dropped as a
   script-level typo; the Customer_id-blank guard it intended is preserved
   directly. The dataset is named "Orders" rather than the author's "order"
   because Jenner's PROC SQL currently rejects an unquoted table named
   "order" in a FROM/JOIN clause even though SAS 9.4 permits ANSI reserved
   words as ordinary identifiers there; that gap is filed separately as a
   regression test and is not a limitation of this bundle's own logic.
   The row-limiting "where monotonic() <= 10" in the final SELECT is
   replaced with "proc sql outobs=10" -- MONOTONIC() is an undocumented,
   unsupported PROC SQL function in real SAS, so OUTOBS= (documented)
   reproduces the author's intent (preview the first N rows) faithfully. */

data Orders;
  set Orders;
  if missing(Customer_id) then Customer_id = 99999;
run;

proc sql;
  create table Combined as
  select *
  from customer
  inner join orders
  on customer.Customer_ID = orders.Customer_ID;
quit;

/* Age greater than 18 */
data Combined;
  set Combined;
  if Age <= 18 then Age = 18;
run;

/* Apply automatic discount of 5% where Price is equal to Selling Price and has a Coupon Code */
data Combined;
  set Combined;
  if Price = Selling_Price and missing(Coupon_Code) then do;
    Discount_Amount = 0.05 * Price;
    Selling_Price = Selling_Price - Discount_Amount;
  end;
run;

/* Create customer segments based on age, gender, and total spending */
proc sort data=combined;
  by Customer_id;
run;

data CustSegSpending;
  set combined;
  by Customer_id;
  retain Total_Spending 0;
  if first.Customer_id then Total_Spending = 0;
  Total_Spending + Selling_price;
  if Gender = 'F' then do;
    if Age < 35 then Segment = 'Young Females';
    else if Age < 55 then Segment = 'Mid-age Females';
    else Segment = 'Old Females';
  end;
  else if Gender = 'M' then do;
    if Age < 35 then Segment = 'Young Males';
    else if Age < 55 then Segment = 'Mid-age Males';
    else Segment = 'Old Males';
  end;
  if Total_Spending < 1000 then Spending_Segment = 'Low';
  else if Total_Spending < 5000 then Spending_Segment = 'Moderate';
  else Spending_Segment = 'High';
keep Customer_id Name City Age Gender Segment Spending_Segment Product_ID P_CATEGORY;
run;

proc sql outobs=10;
  select Customer_id, Gender, Age, City, Segment, Spending_Segment
  from CustSegSpending;
quit;
