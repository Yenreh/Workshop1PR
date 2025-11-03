include "globals.mzn";

int: n = 9;
array[1..n, 1..n] of int: board;
array[1..n, 1..n] of var 1..9: sudoku;

% ==============================
% RESTRICCIONES PRINCIPALES
% ==============================

% 1. Respetar las celdas dadas
constraint forall(i, j in 1..n where board[i, j] > 0)(sudoku[i, j] = board[i, j]);

% 2. Todas las filas diferentes
constraint forall(i in 1..n, j1, j2 in 1..n where j1 < j2)(sudoku[i, j1] != sudoku[i, j2]);

% 3. Todas las columnas diferentes
constraint forall(j in 1..n, i1, i2 in 1..n where i1 < i2)(sudoku[i1, j] != sudoku[i2, j]);

% 4. Subcuadrículas 3x3 diferentes
constraint forall(bi, bj in 0..2)(
    forall(i1, i2 in (1 + 3*bi)..(3 + 3*bi),
           j1, j2 in (1 + 3*bj)..(3 + 3*bj)
        where i1*9 + j1 < i2*9 + j2) (
        sudoku[i1, j1] != sudoku[i2, j2]
    )
);

% ==============================
% ESTRATEGIA DE BÚSQUEDA
% ==============================

% --- Default:
solve satisfy;

% --- Estrategia 1: Heurística por fallo primero (first_fail)
%solve :: int_search(sudoku, first_fail, indomain_min, complete) satisfy;

% --- Estrategia 2 (para comparar): Orden de entrada
%solve :: int_search(sudoku, input_order, indomain_min, complete) satisfy;

% ==============================
% SALIDA
% ==============================
output [
  if j = n then show(sudoku[i, j]) ++ "\n"
  else show(sudoku[i, j]) ++ " "
  endif
  | i, j in 1..n
];