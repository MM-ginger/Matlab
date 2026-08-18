function I = Lichobeznikova_metoda(f, a, b, n)
    % Lichobežníková metoda pre numerickú integráciu
    % VSTUPY:
    %   f - funkcia, ktorú chceme integrovať (function handle)
    %   a - dolná hranica integrálu
    %   b - horná hranica integrálu
    %   n - počet podintervalov (nepovinný parameter, predvolený = 100)
    % VÝSTUP:
    %   I - aproximácia určitého integrálu

    % Kontrola vstupných parametrov
    if nargin < 4
        n = 100;  % predvolený počet podintervalov
    end
    
    % Výpočet šírky podintervalu
    h = (b - a) / n;
    
    % Vytvorenie bodov pre integráciu
    x = a:h:b;
    
    % Výpočet funkčných hodnôt
    y = f(x);
    
    % Aplikácia lichobežníkovej metódy
    % I = h * ( (y(1) + y(end))/2 + sum(y(2:end-1)) )
    I = h * (sum(y) - (y(1) + y(end))/2);
    
    % Alternatívny výpočet:
    % I = h * (0.5*y(1) + sum(y(2:end-1)) + 0.5*y(end));
end

