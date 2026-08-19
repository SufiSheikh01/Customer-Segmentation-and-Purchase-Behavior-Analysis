/* cap input rows for the captured run */
options obs=100;

/* Mock "combined" table standing in for the repo's Customer x Order join
   (the join itself is exercised in t001_customer_segmentation). Columns
   match what "Analysis Code.sas" reads for the spend-by-dimension section:
   Product_ID, P_CATEGORY, State, PaymentMethod, Selling_price. */
data combined;
  length Product_ID $10 P_CATEGORY $15 State $15 PaymentMethod $10;
  input Product_ID $ P_CATEGORY $ State $ PaymentMethod $ Selling_price;
  datalines;
P001 Electronics Maharashtra CreditCard 1200
P002 Apparel Maharashtra CreditCard 760
P003 Electronics Maharashtra DebitCard 1900
P004 Grocery Maharashtra UPI 300
P005 Apparel Delhi UPI 500
P006 Grocery Rajasthan Cash 150
P001 Electronics TamilNadu CreditCard 1200
P007 Apparel Karnataka DebitCard 900
P002 Apparel Telangana UPI 800
P003 Electronics WestBengal CreditCard 1800
P006 Grocery Maharashtra Cash 150
P005 Apparel Delhi DebitCard 475
P007 Apparel Maharashtra CreditCard 950
P004 Grocery Delhi UPI 285
P003 Electronics TamilNadu CreditCard 2000
;
run;
