function [AI,SE,n,nval,flag]=Gauss_Cheb_fin(a,b,g,TOL,maxval, m)

fplot(g, [a,b], 'c')
hold on
grid on

f=trasforma(a,b,g);
AI_old=pi*f(0); %cos(pi/2)=0
%plot(0, f(0), '*m');

AI_new=pi/2*(f(cos(pi/4))+f((cos(3/4*pi))));
%plot(cos(pi/4), f(cos(pi/4)), '*m')
%plot(cos(3/4*pi), f(cos(3/4*pi)), '*m')
SE=abs(AI_new-AI_old);

nval=3; 
n=2;
while (SE>TOL && nval<maxval) 
    n=n+m;
    AI_old=AI_new;
    AI_new=0;
    for i=1:n
        AI_new=AI_new+f((cos((2*i-1)*pi/(2*n))));
        %plot(cos((2*i-1)*pi/(2*n)), f((cos((2*i-1)*pi/(2*n)))), '*m')
    end
    AI_new=AI_new*pi/n;
    SE=abs(AI_old-AI_new);
    nval=nval+n;
end
AI=AI_new;
if (SE>TOL)
    flag=-1;
else
    flag=0;
end
end