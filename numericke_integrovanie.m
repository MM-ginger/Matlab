clc; clear;

% Obdlznikova metoda
syms x
polO = @(x) x.^3 - 4*x.^2 + 2*x - 7
% L = simplify(polO);
intervalO = [-2 1]; 
nO = 5;
h = (intervalO(1,2) - intervalO(1,1)) / nO
% chyba aproximacie
% delenie n tak aby epsilon = 0.005
% casova stranka vypoctu


% Lichobeznikova metoda
polL = 0;
intervalL = [0 1];
nL = 0;



% Simpsonova metoda
polS = 0;
intervalS = [0 1];
nS = 0;

%clc; clear;