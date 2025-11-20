%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%Algoritmo adattivo
%Prende in ingresso:
%  - la funzione integranda
%  - gli estremi di integrazione
%  - l'accuratezza richiesta
%  - il massimo numero di valutazioni di funzione da effettuare prima di arrestare l'esecuzione.
%Restituisce:
% - la stima dell'integrale
% - la stima dell'errore
% - il numero di valutazioni effettuate
% - un flag
%Il flag assumerà valore 0 se l'algoritmo si conclude senza problemi,
%ottendo l'accuratezza richiesta; -1 se viene raggiunto il numero massimo
%di valutazioni prima di raggiungere l'accuratezza richiesta; -2 se si
%incontra un punto di singolarità.

%L'algoritmo applica la formula dei trapezi prima sull'intero
%intervallo, poi su due metà dell'intervallo. Ogni volta sceglie il sottointervallo con stima dell'errore 
%maggiore e lo divide a sua volta in due. In questo modo gli intervalli considerati per il calcolo della 
%stima dipendono dalla funzione integranda.
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
function [AI,SE,nval,flag]=trapeziadattivo(a,b,f,TOL,maxval) 
field1='a';
field2='b';
field3='q';
field4='err';
field5='fa';
field6='fb';
field7='fm';

value1=[];
value2=[];
value3=[];
value4=[];
value5=[];
value6=[];
value7=[];
s=struct(field1, value1, field2, value2, field3,value3, field4, value4, field5, value5, field6, value6, field7, value7);

lmin=(b-a)*1e-6;
m=0;
int=[];

flag=0;
fplot(f, [a,b], 'k')
hold on
grid on

fa=f(a);
fb=f(b);
%plot(a, fa, '*r')
%plot(b, fb, '*r')
xm=(a+b)/2;
fm=f(xm);
%plot(xm, fm, '*r')

[Q, S_err]= QLfin(a, b, fa, fb, fm);
n=1;
s(n).a=a; 
s(n).b=b;
s(n).q=Q;
s(n).err=S_err;
s(n).fa=fa;
s(n).fb=fb;
s(n).fm=fm;
nval=3;
AI=Q;
SE=S_err;

if (nval>=maxval)
    flag=-1;
end

while (SE>TOL && nval<maxval && flag==0)
    c=s(n).a;
    d=s(n).b;
    Q=s(n).q;
    S_err=s(n).err;
    fc=s(n).fa;
    fd=s(n).fb;
    fm=s(n).fm;
    n=n-1;

    if (d-c<lmin)
        m=m+1;
        int(m, 1:3)=[c lmin d-c];
        break
    else
        m1=(c+(c+d)/2)/2;
        f1=f(m1);
        %plot(m1,f1,'*r')
        m2=((c+d)/2+d)/2;
        f2=f(m2);
        %plot(m2, f2, '*r')
        [Q1, SE1]=QLfin(c, (c+d)/2, fc,fm, f1);
        [Q2, SE2]=QLfin((c+d)/2, d, fm, fd, f2);

        AI=AI-Q+Q1+Q2;
        SE=SE-S_err+SE1+SE2;
    
        s(n+1).a=(c+d)/2;
        s(n+1).b=d;
        s(n+1).q=Q2;
        s(n+1).err=SE2;
        s(n+1).fa=fm;
        s(n+1).fb=fd;
        s(n+1).fm=f2;
    
        s(n+2).a=c;
        s(n+2).b=(c+d)/2;
        s(n+2).q=Q1;
        s(n+2).err=SE1;
        s(n+2).fa=fc;
        s(n+2).fb=fm;
        s(n+2).fm=f1;
        n=n+2;
        nval=nval+2;

        if(nval>=maxval)
            flag=-1;
        end
    end

    if (flag==0 && SE>TOL)
        max=s(1).err;
        pos=1;
        for i=2:n
            if (s(i).err>max)
                max=s(i).err;
                pos=i;
            end
        end
        if (pos~=n)
            tmp=s(pos);
            s(pos)=s(n);
            s(n)=tmp;
        end
    end

end
if (m>=1 || isnan(AI))
    disp('singolarità trovata')
    flag=-2;
    if(m>=1)
        int(m,:)
    end
end
end