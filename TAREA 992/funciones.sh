#!/bin/bash
RESULTADO=0

# Mostrar los parametros recibidos
muestrapantalla() {
    echo "Valores: $1, $2 y $3"
}

# Sumar dos numeros
sumame() {
    echo "Estamos en la funcion: ${FUNCNAME[0]}"
    echo "Parametros: $1 y $2"

    RESULTADO=$(expr "$1" + "$2")
    return 0
}

# Ejemplo de recursion con limite
boom() {
    local veces=$1

    echo "Llamada recursiva: $veces"

    if [ "$veces" -gt 0 ]
    then
        boom "$((veces - 1))"
    fi
}

# Ejecutar los ejemplos solamente al abrir este script directamente
if [[ "${BASH_SOURCE[0]}" == "$0" ]]
then
    muestrapantalla 3 4 "epa"

    sumame 45 67 && echo "OK" || echo "Ocurrio un error"

    echo "Resultado: $RESULTADO"

    boom 3
fi