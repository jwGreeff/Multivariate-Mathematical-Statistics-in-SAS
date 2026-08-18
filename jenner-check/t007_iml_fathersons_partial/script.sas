*Adapted from "Assignment E.sas", Question 14;
*Original: PROC IMPORT datafile = "D:\Dropbox\...\FatherSons.txt" dbms = TAB replace out = FatherSons;
*Here: a sample of the repo's own FatherSons.txt (Datasets in other formats/FatherSons.txt), inlined;
data FatherSons;
	input x1 x2 x3;
	datalines;
59.235191 70.371048 65.654172
82.981555 75.852545 80.906046
58.557723 49.268193 48.286683
71.891502 61.341710 65.582793
60.660810 53.330090 55.374647
65.300312 59.853142 65.447552
61.895026 57.622251 63.103210
68.941523 70.139349 71.839602
72.519873 59.910581 63.319616
58.581992 68.953180 64.067946
51.546760 56.067331 54.568994
62.984177 61.792743 62.067981
77.291121 92.840931 74.649876
74.757594 59.379035 65.907864
59.824896 63.774406 62.609918
71.351483 59.660661 67.829092
74.829362 69.332197 79.435975
54.694580 58.416192 47.628204
64.387621 66.350543 66.498661
55.437554 52.746687 51.315025
;
run;

proc iml;
reset nolog;
use FatherSons;
read all var{x1 x2 x3} into x;

print "QUESTION 14";
/*n = nrow(x);*/
/*print n;*/

cov = cov(x);
print cov;

/*a*/
print "QUESTION 14(a)";
cor12 = cov[1, 2]/sqrt(cov[1, 1]*cov[2, 2]); /*mle of correlation is just the a12/sqrt(a11*a22)*/
print cor12 [Format=5.3];

/*b*/
sig11 = cov[1:2, 1:2];
sig12 = cov[1:2, 3];
sig21 = sig12`;
sig22 = cov[3, 3];

covb = sig11 - sig12*inv(sig22)*sig12`; /*getting covariance of x1,x2 given x3*/
corb = covb[1, 2]/sqrt(covb[1, 1]*covb[2, 2]);
print "QUESTION 14(b)";
print corb [Format=5.3];

/*c*/
csig11 = cov[1, 1];
csig12T = cov[1, 2:3];
csig22 = cov[2:3, 2:3];

RSq = ((csig12T*inv(csig22)*csig12T`)/csig11);
R = sqrt(Rsq);
print "QUESTION 14(c)";
print R [Format=5.3];

/*d*/
mean = mean(x);
print mean;
mu1 = mean[1:2];
mu2 = mean[3];
x3 = 72;

EV = mu1 + sig12*inv(sig22)*(x3-mu2);
print "QUESTION 14(d)";
print EV;
quit;
