% clear; clc;

x = [0 1 5];
f = [2 3 147];
xp = 1.5;

syms X;
n = length(x);
P = 0;

for i = 1:n
    L = 1;
    for j = 1:n
        if i ~= j
            L = L * (X - x(j)) / (x(i) - x(j));
        end
    end
    P = P + f(i) * L;
end

P_sym = simplify(P);
yp = double(subs(P_sym, X, xp));

disp('symbolic:');
disp(vpa(P_sym, 4));
disp('numeric:');
disp(yp);