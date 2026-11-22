#!/bin/bash
# Condicional if
VARIABLE=45

if [ "$VARIABLE" -gt 0 ]
then
    echo "$VARIABLE es mayor que 0"
fi

if [ -e /etc/shadow ]
then
    echo "Existe el archivo /etc/shadow"
fi

# Condicional if-else
OTRA=-23

if [ "$OTRA" -lt 0 ]
then
    echo "$OTRA es menor que 0"
else
    echo "$OTRA es mayor o igual que 0"
fi

# Comparar dos numeros
read -r -p "Mete un valor entero: " VALOR1
read -r -p "Mete otro valor entero: " VALOR2

if ! [[ $VALOR1 =~ ^-?[0-9]+$ && $VALOR2 =~ ^-?[0-9]+$ ]]
then
    echo "Debes escribir numeros enteros"
    exit 1
fi

if [ "$VALOR1" -gt "$VALOR2" ]
then
    echo "$VALOR1 es mayor que $VALOR2"
elif [ "$VALOR1" -lt "$VALOR2" ]
then
    echo "$VALOR1 es menor que $VALOR2"
else
    echo "$VALOR1 y $VALOR2 son iguales"
fi

# Crear el archivo si no existe
test -f ./fichero.txt || touch ./fichero.txt