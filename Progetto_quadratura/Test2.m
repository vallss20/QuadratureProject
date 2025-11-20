f5=@(x) x./(x.^2+4*x+4).^(1/5);
a5=-3; b5=2;

[SF5,SEF5,nvalF5,flagF5]=trapcomp(a5,b5,f5,1e-3,30000); 
[SA5,SEA5,nvalA5,flagA5]=trapeziadattivo(a5,b5,f5,1e-3,30000);
[SG5,SEG5,n5,nvalG5,flagG5]=Gauss_Cheb_fin(a5,b5,f5,1e-3,30000,100);
rif5=integral(f5, a5, b5, 'AbsTol', 1e-4);
errF5=abs(SF5-rif5);
errA5=abs(SA5-rif5);
errG5=abs(SG5-rif5);
figure(5)
fplot(f5, [a5,b5])
title('funzione 2')
format long
disp('Integrale di riferimento: ')
rif5
disp('Stima intregrale con schema fisso: ')
SF5
format short e
SEF5
nvalF5
flagF5
errF5
format long
disp('Stima integrale con schema adattivo: ')
SA5
format short e
SEA5
nvalA5
flagA5
errA5
format long
disp('Stima integrale con formule di Gauss-Chebychev: ')
SG5
format short e
SEG5
nvalG5
flagG5
errG5
disp('Numero di nodi usati: ')
n5