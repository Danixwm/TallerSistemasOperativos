#!/bin/bash
# Obtener la carpeta donde esta este script
CARPETA=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)

# Importar las funciones del otro archivo
source "$CARPETA/funciones.sh"

muestrapantalla 69 123 "epa"

sumame 1337 3389 && echo "OK" || echo "Ocurrio un error"

echo "Resultado: $RESULTADO"