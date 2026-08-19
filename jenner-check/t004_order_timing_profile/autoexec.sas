/* cap input rows for the captured run */
options obs=100;

/* Mock "combined" table standing in for the repo's Customer x Order join.
   Columns match what "Analysis Code.sas" reads for the order-timing
   section: Customer_id, Age, Gender, Transaction_ID, time (a SAS time
   value, read here via a time9. informat). */
data combined;
  length Gender $1 Transaction_ID $10;
  input Customer_id Age Gender $ Transaction_ID $ time time9.;
  format time time9.;
  datalines;
101 22 F T0001 06:15:00
102 41 M T0002 13:40:00
103 61 F T0003 18:05:00
104 18 M T0004 23:50:00
105 30 F T0005 09:20:00
106 52 M T0006 14:55:00
107 45 F T0007 19:30:00
108 33 M T0008 02:10:00
109 27 F T0009 07:45:00
110 58 M T0010 16:00:00
;
run;
