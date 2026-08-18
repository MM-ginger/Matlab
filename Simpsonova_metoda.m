function I = Simpsonova_metoda(f, a, b, n)
    % Simpsonova metóda pre numerickú integráciu
    % VSTUPY:
    %   f - funkcia, ktorú chceme integrovať (function handle)
    %   a - dolná hranica integrálu
    %   b - horná hranica integrálu
    %   n - počet podintervalov (musí byť párny)
    % VÝSTUP:
    %   I - aproximácia určitého integrálu

    % Kontrola vstupných parametrov
    if nargin < 4
        n = 100;  % predvolený počet podintervalov
    end
    
    % Simpsonova metóda vyžaduje párny počet intervalov
    if mod(n, 2) ~= 0
        warning('Simpsonova metóda vyžaduje párny počet intervalov. Používam n = %d.', n+1);
        n = n + 1;
    end
    
    % Výpočet šírky podintervalu
    h = (b - a) / n;
    
    % Vytvorenie bodov pre integráciu
    x = a:h:b;
    
    % Výpočet funkčných hodnôt
    y = f(x);
    
    % Aplikácia Simpsonovho pravidla
    % I = h/3 * (y(1) + y(end) + 4*sum(y(2:2:end-1)) + 2*sum(y(3:2:end-2)))
    
    % Indexy pre jednotlivé členy
    y_0 = y(1);                     % prvý bod
    y_n = y(end);                   % posledný bod
    y_neparne = y(2:2:end-1);       % nepárne indexy (vnitorné body)
    y_parne = y(3:2:end-2);         % párne indexy (vnitorné body)
    
    % Výpočet integrálu
    I = (h/3) * (y_0 + y_n + 4*sum(y_neparne) + 2*sum(y_parne));
    
    fprintf('I = %.10f (n = %d)\n', I, n);
end