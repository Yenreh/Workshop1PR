include "alldifferent.mzn";

/***************
 * PARÁMETROS
 ***************/
int: nCells;                     % número de celdas blancas
set of int: CELLS = 1..nCells;

int: maxLen;                     % longitud máxima de cualquier run

int: nH; int: nV;
set of int: H = 1..nH;
set of int: V = 1..nV;

array[H] of int: sumH;           % suma objetivo de cada run horizontal
array[V] of int: sumV;           % suma objetivo de cada run vertical

% cellsH[h,j] / cellsV[v,j] = índice global de la j-ésima celda del run (0=vacío)
array[H, 1..maxLen] of int: cellsH;
array[V, 1..maxLen] of int: cellsV;

array[H] of int: lenH;           % longitud efectiva de cada run H
array[V] of int: lenV;           % longitud efectiva de cada run V

/***************
 * OPCIONES
 ***************/
int: IMPLEMENTACION ;   % 1=alldifferent+suma ; 2= + romper simetría
int: SEARCH ;           % 1=first_fail ; 2=input_order+split

/***************
 * AYUDAS
 ***************/
array[1..9] of int: minSum = [l*(l+1) div 2 | l in 1..9];
array[1..9] of int: maxSum = [ (19 - l) * l div 2 | l in 1..9];

/***************
 * VARIABLES
 ***************/
array[CELLS] of var 1..9: x;

/***************
 * PREDICADOS
 ***************/
predicate strictly_inc(array[int] of var int: a) =
  let { set of int: I = index_set(a) } in
    forall(i in I where i < max(I))( a[i] < a[i+1] );

predicate run_constraints(array[int] of var int: rvars, int: target, int: L) =
  let { int: lo = minSum[L]; int: hi = maxSum[L] } in
    % redundantes (poda por cotas de suma)
    sum(rvars) >= lo /\
    sum(rvars) <= hi /\
    % implementación principal
    alldifferent(rvars) /\
    sum(rvars) = target /\
    (IMPLEMENTACION = 2 -> strictly_inc(rvars));

/***************
 * RESTRICCIONES
 ***************/
constraint
  forall(h in H)(
    let {
      array[1..lenH[h]] of var int: rv =
        [ x[cellsH[h,j]] | j in 1..maxLen where cellsH[h,j] != 0 ]
    } in run_constraints(rv, sumH[h], lenH[h])
  );

constraint
  forall(v in V)(
    let {
      array[1..lenV[v]] of var int: rv =
        [ x[cellsV[v,j]] | j in 1..maxLen where cellsV[v,j] != 0 ]
    } in run_constraints(rv, sumV[v], lenV[v])
  );

/***************
 * BÚSQUEDA
 ***************/
solve ::
  ( if SEARCH = 1 then
        int_search(x, first_fail, indomain_min, complete)
    else
        int_search(x, input_order, indomain_split, complete)
    endif )
satisfy;

/***************
 * SALIDA
 ***************/
output [ "x = ", show(x), "\n" ];
