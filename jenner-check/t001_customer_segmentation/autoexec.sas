/* cap input rows for the captured run */
options obs=100;

/* Mock Customer/Order tables standing in for the repo's PROC IMPORT
   of /home/u63391350/Poject 2/Customer.xlsx and Order.xlsx (a personal
   cloud path, unreachable outside the author's machine). Columns and
   types mirror what "Analysis Code.sas" reads: Customer_ID, Name, Age,
   Gender, City, State on the customer side; Customer_ID, Product_ID,
   P_CATEGORY, Price, Selling_Price, Coupon_Code, Coupon_ID, Date,
   Return_Date, Return_ind, PaymentMethod on the order side. Every row
   carries a placeholder Return_Date (09NOV9999) for not-yet-returned
   orders instead of a bare "." token; a follow-up step nulls it back
   out. This sidesteps a separate Jenner list-input defect (missing
   "." under an informat-qualified field drops the next field) that is
   filed independently as a regression test. */
data Customer;
  length Customer_ID 8 Name $20 Age 8 Gender $1 City $15 State $15;
  input Customer_ID Name $ Age Gender $ City $ State $;
  datalines;
101 Aisha 22 F Mumbai Maharashtra
102 Ravi 41 M Pune Maharashtra
103 Meera 61 F Delhi Delhi
104 Karan 17 M Jaipur Rajasthan
105 Divya 30 F Chennai TamilNadu
106 Suresh 52 M Bangalore Karnataka
107 Priya 45 F Hyderabad Telangana
108 Anil 33 M Kolkata WestBengal
109 Neha 27 F Mumbai Maharashtra
110 Vikram 58 M Delhi Delhi
;
run;

data Orders;
  length Customer_ID 8 Product_ID $10 P_CATEGORY $15 Price 8 Selling_Price 8
         Coupon_Code $10 Coupon_ID $10 Date 8 Return_Date 8 Return_ind 8
         PaymentMethod $10;
  format Date Return_Date date9.;
  input Customer_ID Product_ID $ P_CATEGORY $ Price Selling_Price
        Coupon_Code $ Coupon_ID $ Date date9. Return_Date date9. Return_ind
        PaymentMethod $;
  if Return_Date = '09NOV9999'd then call missing(Return_Date);
  datalines;
101 P001 Electronics 1200 1200 NONE NONE 01JAN2024 09NOV9999 0 CreditCard
101 P002 Apparel 800 760 CPN10 C001 15JAN2024 20JAN2024 0 CreditCard
102 P003 Electronics 2000 1900 CPN20 C002 03FEB2024 09NOV9999 0 DebitCard
102 P004 Grocery 300 300 NONE NONE 10FEB2024 12FEB2024 1 UPI
103 P005 Apparel 500 500 NONE NONE 05MAR2024 09NOV9999 0 UPI
104 P006 Grocery 150 150 NONE NONE 12MAR2024 09NOV9999 0 Cash
105 P001 Electronics 1200 1200 NONE NONE 20MAR2024 22MAR2024 1 CreditCard
106 P007 Apparel 950 900 CPN05 C003 01APR2024 09NOV9999 0 DebitCard
107 P002 Apparel 800 800 NONE NONE 08APR2024 09NOV9999 0 UPI
108 P003 Electronics 2000 1800 CPN30 C004 15APR2024 18APR2024 1 CreditCard
109 P006 Grocery 150 150 NONE NONE 22APR2024 09NOV9999 0 Cash
110 P005 Apparel 500 475 CPN05 C005 29APR2024 09NOV9999 0 DebitCard
101 P007 Apparel 950 950 NONE NONE 05MAY2024 07MAY2024 1 CreditCard
103 P004 Grocery 300 285 CPN05 C006 12MAY2024 09NOV9999 0 UPI
105 P003 Electronics 2000 2000 NONE NONE 19MAY2024 09NOV9999 0 CreditCard
;
run;

/* NONE stands in for the repo's blank Coupon_Code/Coupon_ID (missing()
   checks downstream expect a truly missing character value). */
data Orders;
  set Orders;
  if Coupon_Code = 'NONE' then call missing(Coupon_Code);
  if Coupon_ID = 'NONE' then call missing(Coupon_ID);
run;
