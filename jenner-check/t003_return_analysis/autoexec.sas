/* cap input rows for the captured run */
options obs=100;

/* Mock "combined" table standing in for the repo's Customer x Order join.
   Columns match what "Analysis Code.sas" reads for the return-analysis
   section: Age, State, P_CATEGORY, Selling_price, Price, Return_ind. */
data combined;
  length State $15 P_CATEGORY $15;
  input Age State $ P_CATEGORY $ Price Selling_price Return_ind;
  datalines;
22 Maharashtra Electronics 1200 1200 0
41 Maharashtra Apparel 800 760 1
61 Delhi Electronics 2000 1900 0
18 Rajasthan Grocery 300 300 1
30 TamilNadu Apparel 500 500 0
52 Karnataka Grocery 150 150 0
22 Maharashtra Electronics 1200 1200 1
45 Telangana Apparel 950 900 0
33 WestBengal Apparel 800 800 0
27 Maharashtra Electronics 2000 1800 1
58 Delhi Grocery 150 150 0
22 Delhi Apparel 500 475 0
41 Maharashtra Apparel 950 950 1
61 Delhi Grocery 300 285 0
30 TamilNadu Electronics 2000 2000 1
;
run;
