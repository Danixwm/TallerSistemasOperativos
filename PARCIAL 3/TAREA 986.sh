#!/bin/bash
# Menu para seleccionar y ejecutar los 18 scripts

# Trabajar siempre en la carpeta donde esta este menu
cd -- "$(dirname -- "${BASH_SOURCE[0]}")" || exit 1

# Ejecuta un script. Ctrl+C detiene solo el script, no el menu
ejecutar() {
    if [ ! -f "$1" ]
    then
        echo -e "\033[1;31mNo se encontro $1\033[0m"
        return
    fi

    clear
    echo -e "\033[1;33m>>> Ejecutando $1\033[0m"
    echo ""

    trap ':' INT
    bash "$@"
    trap - INT
}

# ---------- Diseño del menu ----------
AZ="\033[1;34m"   # marco
CY="\033[1;36m"   # texto
AM="\033[1;33m"   # numeros
RO="\033[1;31m"   # salir
VE="\033[1;32m"   # banner
FIN="\033[0m"

L61="-------------------------------------------------------------"
L30="------------------------------"

# Texto centrado dentro del marco (61 caracteres de ancho interior)
centrar() {
    local texto="$1" color="$2"
    local izq=$(( (61 - ${#texto}) / 2 ))
    local der=$(( 61 - ${#texto} - izq ))
    printf "${AZ}|${color}%*s%s%*s${AZ}|${FIN}\n" "$izq" "" "$texto" "$der" ""
}

# Una fila con dos opciones
fila() {
    # El relleno se calcula por caracteres (printf cuenta bytes con la ñ)
    local pad1=$(( 25 - ${#2} )) pad2=$(( 25 - ${#4} ))
    printf "${AZ}|${AM} %2s${CY}) %s%*s${AZ}|${AM} %2s${CY}) %s%*s${AZ}|${FIN}\n" \
        "$1" "$2" "$pad1" "" "$3" "$4" "$pad2" ""
}

dibujar_menu() {
    clear
    echo -e "${AZ}+${L61}+${FIN}"
    centrar ""
    centrar " __  __ _____ _   _ _   _ " "$VE"
    centrar "|  \\/  | ____| \\ | | | | |" "$VE"
    centrar "| |\\/| |  _| |  \\| | | | |" "$VE"
    centrar "| |  | | |___| |\\  | |_| |" "$VE"
    centrar "|_|  |_|_____|_| \\_|\\___/ " "$VE"
    centrar ""
    centrar "S C R I P T S   E N   B A S H" "$AM"
    centrar ""
    echo -e "${AZ}+${L30}+${L30}+${FIN}"
    fila  1 "Hola mundo"              10 "Select"
    fila  2 "Hola mundo variables"    11 "For"
    fila  3 "Variables"               12 "While"
    fila  4 "Otros usos variables"    13 "Until"
    fila  5 "Aritmeticas"             14 "Arrays"
    fila  6 "Logicas"                 15 "Funciones"
    fila  7 "Condicionales"           16 "Librerias"
    fila  8 "Comprobar archivo"       17 "Señales"
    fila  9 "Case"                    18 "Colores"
    echo -e "${AZ}+${L30}+${L30}+${FIN}"
    printf "${AZ}|${RO} %2s${CY}) %-56s${AZ}|${FIN}\n" "x" "Salir"
    echo -e "${AZ}+${L61}+${FIN}"
    echo ""
}

while true
do
    dibujar_menu

    read -r -p "  >> Selecciona una opcion: " SCRIPT

    case "$SCRIPT" in
        1)
            ejecutar hola_mundo.sh
            ;;
        2)
            ejecutar hola_mundo_variables.sh
            ;;
        3)
            read -r -p "Argumentos (opcional): " -a ARGS
            ejecutar variables.sh "${ARGS[@]}"
            ;;
        4)
            ejecutar otros_usos_variables.sh
            ;;
        5)
            ejecutar aritmeticas.sh
            ;;
        6)
            ejecutar logicas.sh
            ;;
        7)
            ejecutar condicionales.sh
            ;;
        8)
            read -r -p "Archivo a comprobar: " ARCHIVO
            ejecutar comprobar_archivo.sh "$ARCHIVO"
            ;;
        9)
            ejecutar case.sh
            ;;
        10)
            ejecutar select.sh
            ;;
        11)
            ejecutar for.sh
            ;;
        12)
            ejecutar while.sh
            ;;
        13)
            ejecutar until.sh
            ;;
        14)
            ejecutar arrays.sh
            ;;
        15)
            ejecutar funciones.sh
            ;;
        16)
            ejecutar librerias.sh
            ;;
        17)
            ejecutar señales.sh
            ;;
        18)
            ejecutar colores.sh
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
