#!/bin/bash
# Recibir el nombre del archivo como argumento
if [ "$#" -eq 0 ]
then
    echo "Uso: bash comprobar_archivo.sh archivo"
    exit 1
fi

if [ -e "$1" ] && [ -f "$1" ]
then
    echo "OK, el archivo existe y es un archivo comun"
else
    echo "No existe o no es un archivo comun"
fi

# Comprobar la negacion
if [ ! -e "$1" ]
then
    echo "El archivo no existe"
fi