% popisna statistika

clc; clear;

% zadanie

x = [0 1 2 3 4 6 7];
n = [10 15 15 12 7 3 2];

% vypocet rozsahu 
N = sum(n);
fprintf('Rozsah suboru: %d\n\n',N);




% tabulka pocetnosti
fprintf('Tabulka pocetnosti:\n');
fprintf(' k | x_k |   n_k   |   f_k   |   Kumulativna poc\n');

% f_k relativna pocetnost

cumulative = 0;
%length(x)
%disp(x)
for k = 1:length(x)
    %fprintf('%d %d\n',n(k),N);
    relative_freq = n(k) / N;
    cumulative = cumulative + n(k);
    fprintf(' %d | %d |   %d   |   %.4f   |   %d\n',k, x(k), n(k), relative_freq, cumulative);
end

fprintf('\n');

% aritmeticky priemer vazeny
mean_x = sum(x .* n) / N;
fprintf('Aritmeticky priemer: %.6f\n',mean_x);

% median 
all_values = [];
for k = 1:length(x)
    all_values = [all_values,repmat(x(k), 1, n(k))];
end

if mod(N,2) == 0
    median_x = (all_values(N/2) + all_values(N/2 + 1)) / 2;
else
    median_x = all_values((N + 1) / 2);
end
fprintf('Median: %.6f\n', median_x);

% modus
max_freq = max(n);
mode_indices = find(n == max_freq);
mode_x = x(mode_indices);
fprintf('Modus: ');
for k = 1:length(mode_x)
    fprintf('%d',mode_x(k));
end
fprintf(' (pocetnost: %d) \n',max_freq);

% variacne rozpatie
range_x = max(x) - min(x);
fprintf('Variacne rozpatie: %d\n',range_x);

% rozptyl (s^2)
variance_x = sum(n .* (x - mean_x).^2) / N;
fprintf('Rozptyl: %.6f\n', variance_x);

% smerodajna odchylka (s)
std_dev = sqrt(variance_x);
fprintf('Smerodajna odchylka: %.6f\n', std_dev);

% priemerna absolutna odchylka pre uplnost
mean_abs_dev = sum(n .* abs( x - mean_x)) / N;
fprintf('Priemerna absolutna odchylka: %.6f\n',mean_abs_dev);


