function [AI, SE, nval, flag]=trapcomp(a, b, f, TOL, maxval)
h=b-a;
Told=(h/2)*(f(a)+f(b));
fplot(f, [a,b], 'c');
hold on
grid on

%plot(a,f(a), '*m');
%plot(b,f(b), '*m');

h=h/2;
xm=(a+b)/2;
Tnew=Told/2+h*(f(xm));
%plot(xm, f(xm), '*m')
SE=abs(Tnew-Told)/3;
nval=3;
m=2;

while(nval<=maxval && SE>TOL)
    h=h/2;
    Told=Tnew;
    s=0;
    for i=1:m
        s=s+f(a+(2*i-1)*h);
        %plot(a+(2*i-1)*h, f(a+(2*i-1)*h), '*m')
    end
    Tnew=Told/2+h*s;
    SE=abs(Tnew-Told)/3;
    nval=nval+m;
    m=2*m;  
end
AI=Tnew;

if(SE<TOL && nval<maxval)
    flag=0;
else 
    flag=-1;
end

