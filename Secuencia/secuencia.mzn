%Parámetro: Longitud de la secuencia
int: n;

%Variables: el array de la secuencia mágica 
array[0..n-1] of var 0..n-1: x;

%Restricción Principal: Para cada número i (de 0 a n-1), el número i debe aparecer exactamente x[i] veces en la secuencia 
constraint forall(i in 0..n-1) (
  count(x, i) = x[i]
);

%Restricciones redundantes para mejorar la propagación

% Restricción redundante 1: La suma total debe ser n
constraint sum(x) = n;

% Restricción redundante 2: La suma ponderada debe ser 0
constraint sum(i in 0..n-1)((i-1)*x[i]) = 0;

%Ruptura de simetrías

% Restricción de orden parcial: x[0] debe ser al menos 1
% Elimina soluciones donde ningún número aparece 0 veces
constraint x[0] >= 1;

%Estrategias de búsqueda

% Estrategia 1: First-fail con selección de valor mínimo
% Selecciona primero las variables con dominio más pequeño
% y prueba valores de menor a mayor
%solve :: int_search(x, first_fail, indomain_min)
%      satisfy;

% Estrategia 2: Ordenamiento por ocurrencias esperadas
% Prioriza la asignación de valores extremos (0 y n-1)
% que tienden a aparecer con mayor frecuencia
 solve :: int_search([x[0], x[n-1]] ++ [x[i] | i in 1..n-2], 
                     input_order, indomain_min)
       satisfy;

output ["Secuencia Mágica: \(x)\n"];

