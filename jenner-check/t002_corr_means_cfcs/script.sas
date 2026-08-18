/* Adapted from "Assignment A.sas", Question 1.
   Original: data cfcs; set '...'; (set to location of cfcs.sas7bdat file)
   Here: a small sample of the repo's own CFCS.csv (Datasets in other formats/CFCS.csv), inlined. */
data cfcs;
	input Q1 Q2 Q3 Q4 Q5 Q6 Q7 Q8 Q9 Q10 Q11 Q12 age gender accuracy country $;
	datalines;
4 2 4 3 5 1 4 3 2 2 3 3 21 2 80 US
4 4 2 1 2 4 5 4 1 1 2 4 23 1 90 AU
5 5 2 1 3 5 4 4 3 2 2 2 55 2 100 US
5 5 5 5 2 4 5 1 4 5 5 5 32 1 100 IN
1 1 4 4 5 1 4 1 5 5 4 5 34 2 80 AU
2 1 4 4 5 1 2 2 3 4 3 4 42 1 75 US
4 4 4 5 4 3 5 4 2 2 2 4 23 1 90 ES
4 5 2 4 5 3 4 3 4 5 2 3 17 1 75 US
3 2 5 4 4 3 5 2 2 2 4 4 17 1 84 NO
4 4 3 5 3 2 4 4 2 3 2 4 17 2 30 AU
5 2 1 1 4 4 5 1 1 1 1 2 30 2 100 ZA
2 2 5 5 4 3 4 4 5 2 4 4 15 2 99 US
4 4 1 2 2 4 4 4 2 2 2 4 42 2 95 CA
4 4 4 3 4 4 4 3 4 4 4 4 45 2 98 CA
5 5 3 2 3 5 5 4 1 1 1 2 15 2 100 US
4 4 3 3 4 4 5 1 2 4 3 3 18 2 80 US
4 4 2 2 3 4 4 4 2 3 3 4 14 2 90 CA
4 2 3 4 4 4 2 4 5 2 4 4 20 2 80 US
1 1 4 5 4 4 5 4 4 4 2 5 26 2 99 US
4 3 2 1 4 4 5 4 1 2 2 3 27 1 98 CA
;
run;

*(a);
proc corr cov data=cfcs;
var q8 q10;
run;

*(b);
proc corr data=cfcs;
var q8 q10;
run;

*(c)(i);
proc means mean std data=cfcs;
var q8;
where ((gender=1) and (age<=25));
run;

*(c)(ii);
proc means mean std data=cfcs;
var q8;
where ((gender=1) and (age>25));
run;

*(c)(iii);
proc means mean std data=cfcs;
var q8;
where ((gender=2) and (age<=25));
run;

*(c)(iv);
proc means mean std data=cfcs;
var q8;
where ((gender=2) and (age>25));
run;
