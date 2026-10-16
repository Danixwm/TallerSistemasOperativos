#!/bin/bash
read -r -p "Dame un nombre: " NOMBRE

case "$NOMBRE" in
    iñigo)
        echo "$NOMBRE dice: me dedico a Navarrux"
        ;;
    sten)
        echo "$NOMBRE dice: tengo un blog friki"
        ;;
    asier)
        echo "$NOMBRE dice: .NET me gusta"
        ;;
    pello)
        echo "$NOMBRE dice: el shell mola"
        ;;
    *)
        echo "A $NOMBRE no lo conozco"
        ;;
esac