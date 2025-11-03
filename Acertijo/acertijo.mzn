% --- ACERTIJO LÓGICO ---

% Conjuntos base
set of int: PERSONAS = 1..3;
enum Nombre = {Juan, Oscar, Dario};
enum Apellido = {Gonzalez, Garcia, Lopez};
enum Musica = {Clasica, Pop, Jazz};
set of int: Edades = 24..26;

% Variables
array[PERSONAS] of var Nombre: nombres;
array[PERSONAS] of var Apellido: apellidos;
array[PERSONAS] of var Musica: gustos;
array[PERSONAS] of var Edades: edades;

% Restricciones básicas: todos distintos
constraint forall(i,j in PERSONAS where i < j)( nombres[i] != nombres[j] );
constraint forall(i,j in PERSONAS where i < j)( apellidos[i] != apellidos[j] );
constraint forall(i,j in PERSONAS where i < j)( gustos[i] != gustos[j] );

% 1. Juan es más viejo que González, a quien le gusta la clásica.
constraint
    forall(i in PERSONAS, j in PERSONAS)(
        nombres[i] = Juan /\ apellidos[j] = Gonzalez ->
        edades[i] > edades[j] /\ gustos[j] = Clasica
    );

% 2. El fan del pop no es García ni tiene 24.
constraint
    forall(i in PERSONAS)(
        gustos[i] = Pop ->
        apellidos[i] != Garcia /\ edades[i] != 24
    );

% 3. Oscar, que no es López, tiene 25.
constraint
    forall(i in PERSONAS)(
        nombres[i] = Oscar ->
        edades[i] = 25 /\ apellidos[i] != Lopez
    );

% 4. La música favorita de Darío no es el jazz.
constraint
    forall(i in PERSONAS)(
        nombres[i] = Dario -> gustos[i] != Jazz
    );

% Estrategia de búsqueda
solve satisfy;

output [
  "Solución:\n"
] ++
[
  "Persona " ++ show(i) ++ ": " ++ show(nombres[i]) ++ " " ++ show(apellidos[i]) ++
  ", " ++ show(edades[i]) ++ " años, le gusta la música " ++ show(gustos[i]) ++ "\n"
  | i in PERSONAS
];