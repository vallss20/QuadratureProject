f1=@(x) 1/4*(2-3*x)/2;
a1=1; b1=4;
f2=@(x) asin((x.^3)./40-(exp(-x)));
a2=0; b2=3;
f3=@(x) (log(x.^2+4)-12*x)./(x.^4-7*x.^3+2*x-1);
a3=0; b3=6;
f4=@(x) sin(pi*log(3*x.^6));
a4=0.01; b4=0.8;
f5=@(x) x./(x.^2+4*x+4).^(1/5);
a5=-3; b5=2;

%funzione 1
[SF1,SEF1,nvalF1,flagF1]=trapcomp(a1,b1,f1,1e-12,30000); 
[SA1,SEA1,nvalA1,flagA1]=trapeziadattivo(a1,b1,f1,1e-12,30000);
[SG1,SEG1,n1,nvalG1,flagG1]=Gauss_Cheb_fin(a1,b1,f1,1e-12,30000,10);
rif1=integral(f1, a1, b1, 'AbsTol', 1e-4);
errF1=abs(SF1-rif1);
errA1=abs(SA1-rif1);
errG1=abs(SG1-rif1);

figure(1)
fplot(f1,[a1,b1])
title('funzione 1')
format long
disp('Integrale di riferimento: ')
rif1
disp('Stima intregrale con schema fisso: ')
SF1
format short e
SEF1
nvalF1
flagF1
errF1
format long
disp('Stima integrale con schema adattivo: ')
SA1
format short e
SEA1
nvalA1
flagA1
errA1
format long
disp('Stima integrale con formule di Gauss-Chebychev: ')
SG1
format short e
SEG1
nvalG1
flagG1
errG1
disp('Numero di nodi usati: ')
n1

%funzione 2
[SF2,SEF2,nvalF2,flagF2]=trapcomp(a2,b2,f2,1e-6,30000);
[SA2,SEA2,nvalA2,flagA2]=trapeziadattivo(a2,b2,f2,1e-6,30000);
[SG2,SEG2,n2,nvalG2,flagG2]=Gauss_Cheb_fin(a2,b2,f2,1e-6,30000,100);
rif2=integral(f2, a2, b2);
errF2=abs(SF2-rif2);
errA2=abs(SA2-rif2); 
errG2=abs(SG2-rif2);
figure(2)
fplot(f2, [a2,b2])
title('funzione 2')
format long
disp('Integrale di riferimento: ')
rif2
disp('Stima intregrale con schema fisso: ')
SF2
format short e
SEF2
nvalF2
flagF2
errF2
format long
disp('Stima integrale con schema adattivo: ')
SA2
format short e
SEA2
nvalA2
flagA2
errA2
format long
disp('Stima integrale con formule di Gauss-Chebychev: ')
SG2
format short e
SEG2
nvalG2
flagG2
errG2
disp('Numero di nodi usati: ')
n2

%funzione 3
[SF3,SEF3,nvalF3,flagF3]=trapcomp(a3,b3,f3,1e-8,30000);
[SA3,SEA3,nvalA3,flagA3]=trapeziadattivo(a3,b3,f3,1e-8,30000);
[SG3,SEG3,n3,nvalG3,flagG3]=Gauss_Cheb_fin(a3,b3,f3,1e-8,30000,100);
rif3=integral(f3, a3, b3);
errF3=abs(SF3-rif3);
errA3=abs(SA3-rif3);
errG3=abs(SG3-rif3);
figure(3)
fplot(f3, [a3,b3])
title('funzione 3')
format long
disp('Integrale di riferimento: ')
rif3
disp('Stima intregrale con schema fisso: ')
SF3
format short e
SEF3
nvalF3
flagF3
errF3
format long
disp('Stima integrale con schema adattivo: ')
SA3
format short e
SEA3
nvalA3
flagA3
errA3
format long
disp('Stima integrale con formule di Gauss-Chebychev: ')
SG3
format short e
SEG3
nvalG3
flagG3
errG3
disp('Numero di nodi usati: ')
n3


%funzione 4
[SF4,SEF4,nvalF4,flagF4]=trapcomp(a4,b4,f4,1e-2,30000);
[SA4,SEA4,nvalA4,flagA4]=trapeziadattivo(a4,b4,f4,1e-2,30000);
[SG4,SEG4,n4,nvalG4,flagG4]=Gauss_Cheb_fin(a4,b4,f4,1e-2,30000,100);
rif4=integral(f4, a4, b4);
errF4=abs(SF4-rif4);
errA4=abs(SA4-rif4);
errG4=abs(SG4-rif4);
figure(4)
fplot(f4, [a4,b4])
title('funzione 4')
format long
disp('Integrale di riferimento: ')
rif4
disp('Stima intregrale con schema fisso: ')
SF4
format short e
SEF4
nvalF4
flagF4
errF4
format long
disp('Stima integrale con schema adattivo: ')
SA4
format short e
SEA4
nvalA4
flagA4
errA4
format long
disp('Stima integrale con formule di Gauss-Chebychev: ')
SG4
format short e
SEG4
nvalG4
flagG4
errG4
disp('Numero di nodi usati: ')
n4


%funzione 5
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