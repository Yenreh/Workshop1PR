include "alldifferent.mzn";
include "globals.mzn";


% Parámetros de entrada
enum PERSONAS;
int: N = card(PERSONAS);

% Arrays de restricciones
int: k;  % número de pares en next
array[1..k, 1..2] of PERSONAS: next;

int: s;  % número de pares en separate
array[1..s, 1..2] of PERSONAS: separate;

int: w;  % número de restricciones de distancia
array[1..w, 1..2] of PERSONAS: distance_personas;
array[1..w] of int: distance_max;

% Variables de decisión: posición de cada persona en la fila
array[PERSONAS] of var 1..N: pos;

% Array auxiliar para mostrar la fila ordenada
array[1..N] of var PERSONAS: fila;

% Relación entre pos y fila (son inversos)
constraint inverse(fila, pos);

% Restricción fundamental: permutación (cada persona en una posición única)
constraint alldifferent(pos);

% Restricción: personas que deben estar juntas (adyacentes)
constraint forall(i in 1..k) (
    abs(pos[next[i, 1]] - pos[next[i, 2]]) = 1
);

% Restricción: personas que deben estar separadas (no adyacentes)
constraint forall(i in 1..s) (
    abs(pos[separate[i, 1]] - pos[separate[i, 2]]) != 1
);

% Restricción: distancia máxima entre personas
constraint forall(i in 1..w) (
    abs(pos[distance_personas[i, 1]] - pos[distance_personas[i, 2]]) <= distance_max[i] + 1
);

% Ruptura de simetrías: fijar la primera persona en la mitad izquierda
% Solo aplicable si no hay restricciones next que involucren a la primera persona
constraint pos[min(PERSONAS)] <= (N + 1) div 2;

% Estrategias de búsqueda

% Estrategia 1: First-fail - selecciona variables con menor dominio
% Útil cuando hay muchas restricciones que reducen dominios
solve :: int_search(pos, first_fail, indomain_min)
      satisfy;

% Estrategia 2: Input order - procesa personas en el orden dado
% Puede ser útil si las personas están ordenadas por importancia
% solve :: int_search(pos, input_order, indomain_min)
%       satisfy;

% Estrategia 3: Smallest domain first con split
% Divide el dominio por la mitad para exploración balanceada
% solve :: int_search(pos, dom_w_deg, indomain_split)
%       satisfy;

% Estrategia 4: Most constrained - prioriza variables más restringidas
% solve :: int_search(pos, most_constrained, indomain_min)
%       satisfy;

output ["Fila: "] ++ [show(fila[i]) ++ " " | i in 1..N] ++ ["\n"] ++
       ["Posiciones: "] ++ [show(p) ++ "=" ++ show(pos[p]) ++ " " | p in PERSONAS] ++ ["\n"];