*Adapted from "Assignment B.sas", Question 5 (unchanged logic, self-contained IML);
proc iml;
reset nolog;
print "QUESTION 5";

seed = j(300,1000,0);
d = normal(seed);
avg = d[+,]/nrow(d);
avg2 = avg[,+]/ncol(avg);

print "Average of averages: " avg2 " theoretical average: 0" ;

dev = avg`-j(nrow(avg`),1,avg2);
s = dev`*dev/(nrow(dev)-1);

print "Standard deviation: " (sqrt(s))
"theoretical value is: " (1/sqrt(nrow(d))),
"since sample size is: " (nrow(d));

quit;
