/* Adapted from "Analysis Code.sas" (SufiSheikh01/Customer-Segmentation-and-
   Purchase-Behavior-Analysis), the "Profile Based on Timing" section
   (original lines 235-258): derive OrderHour via hour(time), then bucket
   into EarlyBird/DayShift/WorkClass/NightOwl. Logic is the author's,
   unmodified. "combined" is a mock stand-in for their Customer x Order
   join (built in autoexec.sas). The original "format OrderHour Time_Hour.;"
   line is dropped -- Time_Hour. is never defined anywhere in the source
   script (no PROC FORMAT creates it), so it's a leftover reference to a
   format the author never built, not something Jenner should apply. */

data combined;
    set combined;
    OrderHour = hour(time);
run;

data customer_profiles;
    set combined;

    if OrderHour >= 5 and OrderHour < 12 then do;
        OrderTiming = "EarlyBird";
    end;
    else if OrderHour >= 12 and OrderHour < 17 then do;
        OrderTiming = "DayShift";
    end;
    else if OrderHour >= 17 and OrderHour < 21 then do;
        OrderTiming = "WorkClass";
    end;
    else do;
        OrderTiming = "NightOwl";
    end;
    keep Customer_id Age Gender Transaction_ID OrderHour OrderTiming;
run;

proc print data=customer_profiles;
run;
