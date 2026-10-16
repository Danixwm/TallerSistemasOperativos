#!/bin/bash
# Recorrer una lista de letras
echo "FOR simple"

for i in a b c d e f g h i
do
    echo "Letra: $i"
done

# Recorrer un arreglo
NOMBRES=("Iñigo" "Sten" "Asier" "Pello" "Roberto")

echo "Participantes en la 4party"

for i in "${NOMBRES[@]}"
do
    echo "$i"
done

# Recorrer el resultado de un comando
echo "Direcciones del archivo"

if [ -f direcciones.txt ]
then
    for i in $(cat direcciones.txt)
    do
        echo "$i"
    done
else
    echo "No se encontro direcciones.txt"
fi

# Recorrer archivos
echo "Archivos bash"

for i in *.sh
do
    [ -f "$i" ] && ls -lh "$i"
done

# For con contador
echo "FOR clasico"

for ((cont=0; cont<10; cont++))
do
    echo "Ahora valgo: $cont"
done