*Adapted from "Assignment A.sas", Question 2 (unchanged logic, self-contained IML);
proc iml;
covMat = {50 36 18,
			36 36 0,
			18 0 72};

b = {2, 2, -1};
c = {1, -1, 3};
d = {1, 0, 1};

*(a);
varbx = b`*covMat*b;
print varbx;

*(b);
varcx = c`*covMat*c;
print varcx;

*(c);
covbc = b`*covMat*c;
print covbc;

*(d);
corbc = covbc/sqrt(varbx*varcx);
print corbc;

*(e);
AA = b` // c`;
covaax = AA*covMat*AA`;
print covaax;

*(f);
*i;
BB = b||c||d;
covbbx = BB`*covMat*BB;
print covbbx;
*ii;
lincov = d`*covMat*b;
print lincov;

*(g);
call eigen(lambda, H, covMat);
print lambda, H;

sigHalf = H*(sqrt(diag(lambda)))*H`;
print sigHalf;

det = det(covMat);
trace = trace(covMat);
print det, trace;
quit;
