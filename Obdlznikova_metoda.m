function [I, x, y] = Obdlznikova_metoda(f, a, b, n, typ)
    % Pokročilá obdĺžniková metoda s grafickým zobrazením
    % VSTUPY:
    %   f   - funkcia, ktorú chceme integrovať (function handle)
    %   a   - dolná hranica integrálu
    %   b   - horná hranica integrálu
    %   n   - počet podintervalov (nepovinný, predvolený = 100)
    %   typ - typ obdĺžnikovej metódy: 'left', 'right', 'mid'
    %   graf - logická hodnota pre vykreslenie grafu (nepovinná)
    % VÝSTUPY:
    %   I - aproximácia určitého integrálu
    %   x - vektor bodov pre výpočet funkcie
    %   y - vektor funkčných hodnôt

    % Kontrola vstupných parametrov
    if nargin < 4 || isempty(n)
        n = 100;
    end
    
    if nargin < 5 || isempty(typ)
        typ = 'mid';
    end
    
    % Výpočet šírky podintervalu
    h = (b - a) / n;
    
    % Výber bodov pre jednotlivé typy obdĺžnikov
    switch lower(typ)
        case 'left'
            % Ľavé obdĺžniky
            x = a:h:b-h;
            
        case 'right'
            % Pravé obdĺžniky
            x = a+h:h:b;
            
        case 'mid'
            % Stredové obdĺžniky
            x = a+h/2:h:b-h/2;
            
        otherwise
            error('Neznámy typ obdĺžnikovej metódy. Použite ''left'', ''right'' alebo ''mid''.');
    end
    
    % Výpočet funkčných hodnôt
    y = f(x);
    
    % Aplikácia obdĺžnikovej metódy
    I = h * sum(y);
   
    syms x;
    xx = linspace(a,b,1000);
    yy = f(xx);
    dy = diff(yy) ./ diff(xx);
    dy = [dy, dy(end)];
    
    M1 = max(abs(dy));
    err = ((b - a)/2) * h * M1;
    
    % Výpis výsledku
    fprintf('%s: I = %.8f (n = %d)\n', I, n);
    fprintf('error = %.8f\n',err);
end

