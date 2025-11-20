f=@(x) 4*cos(30*x);
[AIF, SEF, nvalF, flagF]=trapcomp(0, 10, f, 1e-1, 30000);
[AIA,SEA,nvalA,flagA]=trapeziadattivo(0,10,f,1e-1,30000);
[AIG,SEG,n,nvalG,flagG]=Gauss_Cheb_fin(0,10,f,1e-1,30000, 100);
rif=integral(f, 0,10);
errF=abs(rif-AIF);
errA=abs(rif-AIA);
errG=abs(rif-AIG);

disp('Riferimento: ')
format long
rif
disp('Schema fisso: ')
AIF
format short
SEF
nvalF
flagF
errF

disp('Schema adattivo: ')
format long
AIA
format short
SEA
nvalA
flagA
errA

disp('Gauss: ')
format long
AIG
format short
SEG
n
nvalG
flagG
errG
