function g=trasforma(a,b,h)
g=@(x) h((a+b+x*(b-a))/2)*(b-a)/2*sqrt(1-x^2);
end