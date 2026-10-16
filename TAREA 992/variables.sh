#!/bin/bash
# Ejemplo de variables
una_variable=666
MI_NOMBRE="Richard"
NOMBRES="Iñigo Asier Sten Roberto Pello"
BOOLEANO=true

echo "Un numero: $una_variable"
echo "Un nombre: $MI_NOMBRE"
echo "Un grupo de nombres: $NOMBRES"
echo "Booleano: $BOOLEANO"

# Argumentos recibidos al ejecutar el script
echo "Nombre del script: $0"
echo "Primer argumento: $1"
echo "Me has pasado $# argumentos"
echo "Argumentos: $@"

echo "ID del proceso: $$"
echo "Directorio actual: $PWD"
echo "ID del usuario: $UID"