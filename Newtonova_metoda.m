clear; clc;


% newton

%funkcia
f = @(x)(((3/2).*(x.^(1/2))) - ((2/5)*x) - 1);
%rozdelenie funkcie
g2 = @(x)(((3/2).*(x.^(1/2))));
h2 = @(x)((2/5)*x) + 1;

hold on
fplot(g2);
fplot(h2);
legend('g', 'h');
hold off


%derivacie
syms x
f2s(x) = exp(x) + x.^2 - 9;
f2_diff = diff(f2s);
f2_diff2 = diff(f2s,2);

expresion = formula(f2_diff);
f1 = matlabFunction(expresion);
expresion = formula(f2_diff2);
f2 = matlabFunction(expresion);


%odchylka nanajvys
epsilon = 0.0005;
% interval
a=0.2;
b=3;

if f(a)*f(b) < 0
    if f(a)*f2(a) > 0
        x0 = a;
    else
        x0 = b;
    end

    A = [0,x0,f(x0),1];
    fe=1;
    k=0;

    while (fe>0)
        k=k+1;
        xk = A(k,2);
        xkk = xk - f(xk)/f1(xk);
        fe = f(xkk-epsilon)*f(xkk+epsilon);
        A = [A; k, xkk, f(xkk), fe];
    end

    disp(A);
else
    disp("prva podmienka: f(a)*f(b) < 0 nie je splnena");
end

%m=0;M=0;
Df1m(x) = diff((-1)*f(x));
expresion = formula(Df1m);
f1m = matlabFunction(expresion);

m=fminbnd(f1,a,b);
M=fminbnd(f1m,a,b);


m1 = min(abs(f1(m)),abs(f1(M)));
% odhad chyby
ER = abs(A(k+1,3))/m1

