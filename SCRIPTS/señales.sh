#!/bin/bash
# Funcion que se ejecuta al recibir una señal
funcion() {
    echo
    echo "Se ha recibido una señal en $0"
    echo "Terminando el script"
    exit 0
}

trap funcion INT QUIT TSTP

echo "Presiona Ctrl+C para terminar"

while true
do
    sleep 2
    echo "Ufff, que sueño..."
done