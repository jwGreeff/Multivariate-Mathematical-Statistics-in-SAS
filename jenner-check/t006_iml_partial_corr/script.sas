*Adapted from "Assignment D.sas", Question 10 (unchanged logic, self-contained IML);
proc iml;
reset nolog;
print "QUESTION 10";

sig = { 4 0.5 -0.5 -1 0,
		0.5 6 1 1 -1,
		-0.5 1 4 -1 0,
		-1 1 -1 3 0,
		0 -1 0 0 2};

mu = {2, -1, 3, 4, 0};

/*Calculating Correlation Matrix*/
d = inv(sqrt(diag(sig)));
rho = d*sig*d;
print "QUESTION 10(a):";
print rho [Format=5.3];


/*Calculating Partial Covariances*/
sigB = sig[1,]//sig[3:4,]//sig[2,]//sig[5,];
sigB2 = sigB[,1]||sigB[,3:4]||sigB[,2]||sigB[,5];
sigC = sigB2[2:5,2:5];

sig11 = sigC[1:2,1:2];
sig12 = sigC[1:2,3:4];
sig21 = sig12`;
sig22 = sigC[3:4,3:4];

sig11_2 = sig11 - sig12*inv(sig22)*sig21;

/*Calculating Partial Correlation*/
d2 = inv(sqrt(diag(sig11_2)));
rho34_25 = d2*sig11_2*d2;
print "QUESTION 10(b):";
print rho34_25 [Format=5.3];

/*Calculating Partial Expected Values*/
mu1 = mu[3:4];
mu2 = mu[2]//mu[5];
y2 = {1, 1};
ey1_y2 = mu1 + sig12*inv(sig22)*(y2 - mu2);
print "QUESTION 10(c):";
print ey1_y2 [Format=5.3];

quit;
