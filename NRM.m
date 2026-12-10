function [root]=NRM(a)
syms x
k=a
f= (x^2+2*x+1+k);
df= diff(f,x);
F=matlabFunction(f);
Df=matlabFunction(df);
x0=0.5
tol=0.0005
for n=1:100
    x1=x0-F(x0)/Df(x0)
    if abs(x1-x0)<tol
        break
        root=x1;
    end
    x0=x1
end
end
zeros(2,3)