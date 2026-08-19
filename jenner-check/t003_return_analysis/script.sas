/* Adapted from "Analysis Code.sas" (SufiSheikh01/Customer-Segmentation-and-
   Purchase-Behavior-Analysis), the return-count-by-dimension section
   (original lines 164-231): which age, product category, state, and
   discount level sees the most returns, using a correlated subquery
   (WHERE x = (SELECT MAX(x) FROM ...)) against a GROUP BY aggregate. Logic
   is the author's, unmodified; "combined" is a mock stand-in for their
   Customer x Order join (built in autoexec.sas). */

/* Calculate by age */
proc sql;
     create table return_count as
     select Age, sum(Return_ind) as Return_Count
     from combined
     group by Age;
quit;
proc sql;
     select Age
     from return_count
     where Return_Count = (select max(Return_Count) from return_count);
quit;

/* Calculate by product category */
proc sql;
     create table return_count_cat as
     select P_CATEGORY, sum(Return_ind) as Return_Count
     from combined
     group by P_CATEGORY;
quit;
proc sql;
     select P_CATEGORY
     from return_count_cat
     where Return_Count = (select max(Return_Count) from return_count_cat);
quit;

/* Calculate by state */
proc sql;
     create table return_count_state as
     select State, sum(Return_ind) as Return_Count
     from combined
     group by State;
quit;
proc sql;
     select State
     from return_count_state
     where Return_Count = (select max(Return_Count) from return_count_state);
quit;

/* Calculate by discount */
proc sql;
     create table return_count_discount as
     select Selling_price - Price as Discount, sum(Return_ind) as Return_Count
     from combined
     group by Discount;
quit;
proc sql;
     select Discount
     from return_count_discount
     where Return_Count = (select max(Return_Count) from return_count_discount);
quit;

/* Calculate by age, state, discount, and product category combined */
proc sql;
     create table return_count_combined as
     select Age, State, Selling_price - Price as Discount, P_CATEGORY, count(*) as Return_Count
     from combined
     where Return_ind = 1
     group by Age, State, Discount, P_CATEGORY;
quit;
proc sql;
     select Age, State, Discount, P_CATEGORY
     from return_count_combined
     where Return_Count = (select max(Return_Count) from return_count_combined);
quit;
