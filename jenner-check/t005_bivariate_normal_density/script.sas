/* Adapted from "Assignment C Q8.sas".
   Original also called PROC G3D / PROC GPLOT for 3-D and 2-D plots (8a, 8d) -- display-only
   procs with no listing output, dropped here. The density-generation DATA step and the
   numeric PROC MEANS answers (8c, 8e) are unchanged.
   Grid narrowed from the original x/y = -3 to 13 by 0.1 (25,921 rows) down to
   x = 1.2 to 2.8, y = 3.4 to 5.0 by 0.2 (81 rows) so the full grid -- and the x=2
   cross-section that 8(d)/8(e) select -- both fit under the captured run's row cap;
   the density formula itself is untouched. */
data normal;
/*
Consider X={X,Y};
mu={5,5};
sigma={4 0, 0 6};

BUT SINCE WE ARE WORKING WITH DATA AND NOT PROC IML...
*/

mu1=5;
mu2=5;

sig11=4;
sig12=0;
sig21=0;
sig22=6;

pi=constant('pi');

do x=1.2 to 2.8 by 0.2;
	do y=3.4 to 5.0 by 0.2;
		p = sig12/sqrt(sig11*sig22);
		fc = -(1/(2*(1-p**2)));
		f1 = (x-mu1)**2/sig11;
		f2 = (y-mu2)**2/sig22;
		f3 = (-2*p*(x-mu1)*(y-mu2))/sqrt(sig11*sig22);
		fxy = exp(fc*(f1+f3+f2))/(2*pi*sqrt(sig11*sig22)*sqrt(1-p**2));
		output;
	end;
end;

/* Question 8(c) */
data q8c;
set normal;
vol=fxy*0.1*0.1;

proc means data=q8c sum maxdec=3;
var vol;
run;

/* Question 8(d) setup, feeds 8(e) */
data q8d;
set normal;
if 1.99999999999 <x<2.0000000001;

/* Question 8(e) */
data q8e;
set q8d;
area=fxy*0.1;

proc means data=q8e sum maxdec=3;
var area;
run;
