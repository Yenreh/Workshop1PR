
ESQUEMA:

Se presentan los modelos y ejemplos en MiniZinc (.mzn) y datos de instancia (.dzn) organizados por carpetas según el problema.

Carpetas y archivos:

- `Acertijo/`
	- `acertijo.mzn` : Modelo MiniZinc para el problema: acertijo lógico

- `Kakuro/`
	- `kakuro.mzn` : Modelo MiniZinc para el problema: Kakuro.
	- `ejemplo1.dzn` : Instancia de ejemplo 1 para `kakuro.mzn`.
	- `ejemplo2.dzn` : Instancia de ejemplo 2 para `kakuro.mzn`.
	- `ejemplo3.dzn` : Instancia de ejemplo 3 para `kakuro.mzn`.
	- `ejemplo4.dzn` : Instancia de ejemplo 4 para `kakuro.mzn`.
	- `ejemplo5.dzn` : Instancia de ejemplo 5 para `kakuro.mzn`.

- `Rectangulo/`
	- `rectangulo.mzn` : Modelo MiniZinc para el problema: construcción de un rectángulo.
	- `rectangulo_1.dzn` : Instancia de datos para `rectangulo.mzn`.

- `Reunion/`
	- `reunion.mzn` : Modelo MiniZinc para el problema: ubicación de personas en una reunión.
	- `FotoCorporativa.dzn` : Instancia de datos grande para `reunion.mzn`
	- `fotoCorporativaPequeña.dzn` : Instancia de datos más pequeña para `reunion.mzn`.
	- `fotoFamiliar.dzn` : Instancia de datos para una foto familiar.

- `Secuencia/`
	- `secuencia.mzn` : Modelo MiniZinc para un problema: secuencia mágica.
	- `Ejemplo1.dzn` : Instancia de ejemplo para `secuencia.mzn`.

- `Sudoku/`
	- `Sudoku!=.mzn` : Modelo MiniZinc para el problema: Sudoku.
	- `SudokuAD.mzn` : Modelo MiniZinc para el problema: Sudoku.
	- `Board1.dzn` : Instancia de tablero Sudoku 1.
	- `Board2.dzn` : Instancia de tablero Sudoku 2.
	- `Board3.dzn` : Instancia de tablero Sudoku 3.

EJECUCIÓN:

- Para su ejecución se debe abrir el archivo .mzn según el problema y cargar el respectivo .dzn para 
los que requieren variables de entrada

- En el caso del Sudoku hay que Comentar/Descomentar el solver en los archivos .mnz 
según la estrategia de búsqueda que se desee utilizar
