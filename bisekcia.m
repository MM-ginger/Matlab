clear; clc;
% --- Vstupné údaje ---
f = @(x) 4*cos(x)-2*x+9;

g = @(x) 4*cos(x);
h = @(x) 2*x - 9;
hold on;
fplot(g);
fplot(h);
hold off;

a = 2; 
b = 4;
eps = 5 * 10^-3;

% Uloženie pôvodných hraníc pre vzorec odhadu chyby
a_init = a; 
b_init = b;

% --- Kontrola počiatočného intervalu ---
if f(a) * f(b) >= 0
    error('V danom intervale nie je možné zaručiť koreň.');
end

% --- Hlavička tabuľky ---
fprintf('%-5s | %-10s | %-10s | %-10s | %-10s | %-12s\n', 'k', 'a_k', 'b_k', 'c_k', 'b_k - a_k', 'Odhad chyby');
fprintf('----------------------------------------------------------------------------------\n');



k = 0;
while (b - a) >= 2*eps 
    c = (a + b) / 2;   
    width = b - a;     
    
    % Výpočet odhadu chyby: (b_init - a_init) / 2^(k+1)
    err_est = (b_init - a_init) / (2^(k+1));
    
    % Výpis aktuálneho kroku
    fprintf('%-5d | %-10.6f | %-10.6f | %-10.6f | %-10.6f | %-12.6f\n', k, a, b, c, width, err_est);
    
    % Logika zmeny intervalu
    if f(a) * f(c) < 0
        b = c; 
    else
        a = c; 
    end
    k = k + 1;
end

% --- EXTRA RIADOK: Finálna aproximácia x_final ---
x_final = (a + b) / 2;
width_final = b - a;
% Odhad chyby pre finálne x_final (k-ta iterácia po skončení cyklu)
err_est_final = (b_init - a_init) / (2^(k+1));

fprintf('%-5d | %-10.6f | %-10.6f | %-10.6f | %-10.6f | %-12.6f\n', k, a, b, x_final, width_final, err_est_final);

fprintf('----------------------------------------------------------------------------------\n');
fprintf('Výsledok: x ≈ %.6f po %d iteráciách.\n', x_final, k);

x_hviezda = c;
ep1 = (b - a) / 2;
ER_x = ep1;
fprintf('x(*) = %f\n', x_hviezda);
fprintf('ER(x(*)) = %f\n', ER_x);