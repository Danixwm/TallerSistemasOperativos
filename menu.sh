#!/bin/bash

while true
do
    clear
    echo -e "\033[1;34m=============================="
    echo "       MENU DE SCRIPTS"
    echo -e "==============================\033[0m"
    echo ""
    echo -e "\033[1;36m1.- Hola mundo"
    echo "2.- Arbol"
    echo -e "3.- Saludo\033[0m"
    echo -e "\033[1;31mx.- Salir\033[0m"
    echo ""

    read -r -p "Selecciona una opcion: " SCRIPT

    case "$SCRIPT" in
        1)
            bash hola_mundo.sh
            ;;
        2)
            bash arbol.sh
            ;;
        3)
            bash saludo.sh
            ;;
        x|X)
            echo "Hasta luego"
            break
            ;;
        *)
            echo -e "\033[1;31mEsa opcion no existe\033[0m"
            ;;
    esac

    echo ""
    read -r -p "Presiona Enter para continuar..."
done