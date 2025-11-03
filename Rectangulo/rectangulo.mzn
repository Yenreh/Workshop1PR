include "globals.mzn";
% --- CONSTRUCCIÓN DE UN RECTÁNGULO ---

int: n;                               % número de cuadrados
array[1..n] of int: tamanos;          % tamaños de cada cuadrado
int: ancho;                           % ancho del rectángulo
int: alto;                            % alto del rectángulo

% Variables: coordenadas
array[1..n] of var 0..ancho: x;
array[1..n] of var 0..alto: y;

% Todos deben caber dentro del rectángulo
constraint
    forall(i in 1..n)(
        x[i] + tamanos[i] <= ancho /\
        y[i] + tamanos[i] <= alto
    );

% No solapamiento entre cuadrados
% constraint
%     forall(i,j in 1..n where i < j)(
%         x[i] + tamanos[i] <= x[j] \/
%         x[j] + tamanos[j] <= x[i] \/
%         y[i] + tamanos[i] <= y[j] \/
%         y[j] + tamanos[j] <= y[i]
%     );

% Restrinccion global para el manejo de solapamientos
constraint diffn(x, y, tamanos, tamanos);

% solve satisfy;

solve :: int_search(x ++ y, first_fail, indomain_min, complete) satisfy;

output [
  "Rectángulo de " ++ show(ancho) ++ "x" ++ show(alto) ++ "\n"
] ++
[
  "Cuadrado " ++ show(i) ++ " (" ++ show(tamanos[i]) ++ "x" ++ show(tamanos[i]) ++ "): (" ++
  show(x[i]) ++ ", " ++ show(y[i]) ++ ")\n"
  | i in 1..n
];
