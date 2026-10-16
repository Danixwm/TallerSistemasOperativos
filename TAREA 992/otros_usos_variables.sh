#!/bin/bash
# Obtener partes de una cadena
NOMBRE="Navarrux Live edition"

echo "Nombre completo: $NOMBRE"
echo "Una parte: ${NOMBRE:8}"
echo "Otra parte: ${NOMBRE:8:4}"

# Mostrar valores por defecto sin guardarlos
SINVALOR=
unset VACIO

echo "${SINVALOR:-31337}"
echo "${VACIO:-Miguel Indurain}"
echo "SINVALOR sigue vacia: $SINVALOR"

# Asignar un valor si la variable esta vacia
echo "${SINVALOR:=31337}"
echo "${VACIO:=Miguel Indurain}"
echo "Ahora SINVALOR vale: $SINVALOR"

# Mostrar una alternativa si la variable tiene valor
PROGRAMA="sniffit"

echo "Alternativa: ${PROGRAMA:+tcpdump}"
echo "Valor original: $PROGRAMA"

# Mostrar un error si EJEMPLO no tiene valor
echo "${EJEMPLO:?Debes definir la variable EJEMPLO}"

# Mostrar nombres de variables que empiezan con P
for i in ${!P*}
do
    echo "$i"
done