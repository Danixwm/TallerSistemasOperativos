#!/bin/bash
echo "Estructura until"

cont=15

# Termina cuando el contador es menor que cero
until [ "$cont" -lt 0 ]
do
    cont=$((cont - 1))
    echo "Valor del contador: $cont"
done

echo "Valor final del contador: $cont"