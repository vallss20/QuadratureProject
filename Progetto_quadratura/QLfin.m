function [Q,SE]=QLfin(a,b,fa,fb,fm)
h=b-a;
T1=h/2*(fa+fb);

h=h/2;
T2=h/2*(fa+2*fm+fb);

Q=T2;
SE=abs(T2-T1)/3;
end