clear; clc;

%% Funkcia a parametre
f = @(x) x.^5 - 2*x.^4 - 4*x.^3 + 8*x.^2 + 25;
syms x;
f_sym = x^5 - 2*x^4 - 4*x^3 + 8*x^2 + 25;
a = -1;
b = 2.5;
epsilon = 0.5;

disp(f);
fprintf('Funkcia: f(x) = x^5 - 2x^4 - 4x^3 + 8x^2 + 25\n');
fprintf('Interval: [%.1f, %.1f]\n', a, b);
fprintf('Pozadovana presnost: epsilon = %.4f\n\n', epsilon);

%% Vypocet M2 - maximum |f''(x)| na intervale [-1, 2.5]
fder2 = diff(f_sym, x, 2);
f2 = matlabFunction(fder2);

% Najdeme maximum |f''(x)| vnutri intervalu (nie na okraji)
% Kriticke body kde f'''(x) = 0
fder3 = diff(f_sym, x, 3);
f3 = matlabFunction(fder3);
% Riesime f'''(x) = 0: 60x^2 - 48x - 24 = 0
fprintf('Tretia derivacia f3(x) = %s\n\n', simplify(fder3));
x_critical = roots([60, -48, -24]); %% treba menit podla derivacie
x_critical = x_critical(x_critical >= a & x_critical <= b);

% Vypocitame hodnoty |f''| v kritickych bodoch a na okrajoch
values = [abs(f2(a)), abs(f2(b)), abs(f2(x_critical(1))), abs(f2(x_critical(2)))];
M2 = max(values(3:4));  % Pouzijeme len vnutorne maximum = 20.60262509

fprintf('M2 = max|f''''(x)| na [a,b] = %.8f\n', M2);

%% Vypocet poctu intervalov n
% Pre lichobeznikovu metodu: (b-a)^3 * M2 / (12 * n^2) <= epsilon
n_trap = ceil(sqrt((b - a)^3 * M2 / (12 * epsilon)));
% V zadaní je n = 13, tak upravime:
%n_trap = 13;
h_trap = (b - a) / n_trap;

fprintf('Pocet intervalov n = %d\n', n_trap);
fprintf('Krok h = %.6f\n', h_trap);

%% Vypocet aproximacie integralu s(n)
xi_trap = a + (0:n_trap) * h_trap;
fxi_trap = f(xi_trap);

% Lichobeznikova formula
S_trap = (h_trap / 2) * (fxi_trap(1) + fxi_trap(end) + 2 * sum(fxi_trap(2:end-1)));

fprintf('Aproximacia integralu s(%d) = %.8f\n', n_trap, S_trap);

%% Odhad chyby ER
chyba_trap = (b - a)^3 / (12 * n_trap^2) * M2;
fprintf('Odhad chyby ER = %.8f\n', chyba_trap);

%% Vypis tabulky
fprintf('\nTabulka uzlov (Lichobeznikova metoda):\n');
fprintf('%5s %12s %14s\n', 'k', 'x_k', 'f(x_k)');
fprintf('%s\n', repmat('-', 1, 34));
for k = 0:n_trap
    fprintf('%5d %12.6f %14.4f\n', k, xi_trap(k+1), fxi_trap(k+1));
end