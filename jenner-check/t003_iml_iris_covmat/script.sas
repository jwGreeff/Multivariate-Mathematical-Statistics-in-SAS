*Adapted from "Assignment A.sas", Question 3;
*Original: PROC IMPORT datafile = "..." (location of Iris.xls) dbms = xls replace out = setosa;
*Here: a sample of the repo's own Iris.csv (Datasets in other formats/Iris.csv), inlined under the same "setosa" name the author used;
data setosa;
	input Type PW PL SW SL;
	datalines;
0 2 14 32 46
0 5 17 33 51
2 15 47 31 67
0 3 17 38 57
0 2 15 31 46
0 2 15 35 52
0 2 13 32 44
0 4 16 34 50
0 4 17 39 54
2 13 41 30 56
0 1 14 36 49
0 4 15 37 51
0 3 15 38 51
0 3 14 30 48
2 15 49 31 69
0 2 16 32 47
0 2 19 34 48
0 1 15 31 49
0 2 14 42 55
0 2 17 34 54
;
run;

proc iml;
reset nolog;
use setosa;

read all var{PW PL SW SL} into x; *x is a nx4 matrix;

n = nrow(x); *n= nr of rows in matrix x;
print n;
j1 = j(n,1,1); *150x1 column vector filled with 1's;

xbar=(1/n)#x`*j1;
print xbar;

S = (1/(n-1))#x`*(I(n)-(1/n)#j1*j1`)*x;
print S;

D=inv(sqrt(diag(S)));
R=D*S*D;
print R;

quit;
