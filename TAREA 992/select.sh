#!/bin/bash
echo "Seleccion de distribuciones Linux"

PS3="Selecciona una opcion: "

select resultado in Debian Ubuntu Navarrux Gentoo Mandriva
do
    if [ -n "$resultado" ]
    then
        break
    fi

    echo "Opcion incorrecta, intenta de nuevo"
done

echo "Sistema seleccionado: $resultado"
echo "Longitud del nombre: ${#resultado}"