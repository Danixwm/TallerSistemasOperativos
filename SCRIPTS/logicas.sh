#!/bin/bash
# Operaciones logicas
booleano=true

$booleano && echo "OK" || echo "No es true"

# Invertir el valor logico
if ! $booleano
then
    otrobool=true
else
    otrobool=false
fi

$otrobool || echo "Ahora es falso"

valor=6

test "$valor" -le 6 && echo "Se cumple"

nuevo=$valor

test "$nuevo" -eq "$valor" && echo "Son lo mismo"

echo "Ahora $nuevo es lo mismo que $valor"