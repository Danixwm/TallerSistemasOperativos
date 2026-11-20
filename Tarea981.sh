#!/bin/bash

MESES=(enero febrero marzo abril mayo junio julio agosto septiembre octubre noviembre diciembre)

# Describe 3 caracteres de permisos (rwx)
describir() {
    local p="$1" salida="" extra=""

    [ "${p:0:1}" = "r" ] && salida="Lectura"

    if [ "${p:1:1}" = "w" ]
    then
        [ -n "$salida" ] && salida="$salida, "
        salida="${salida}Escritura"
    fi

    case "${p:2:1}" in
        x|s|t)
            [ -n "$salida" ] && salida="$salida, "
            salida="${salida}Ejecucion"
            ;;
    esac

    # Bits especiales: setuid, setgid y sticky
    case "${p:2:1}" in
        s|S) extra=" [bit especial: setuid/setgid]" ;;
        t|T) extra=" [bit especial: sticky]" ;;
    esac

    [ -z "$salida" ] && salida="Ninguno"
    echo "$salida$extra"
}

# Muestra el detalle de un archivo. Devuelve 1 si no existe
mostrar_detalle() {
    local archivo="$1"

    if [ ! -e "$archivo" ] && [ ! -L "$archivo" ]
    then
        echo "Error: '$archivo' no existe"
        return 1
    fi

    local permisos usuario grupo bytes enlaces epoch octal
    permisos=$(stat -c %A -- "$archivo")   # ejemplo: -rwxrwxr-x
    usuario=$(stat -c %U -- "$archivo")
    grupo=$(stat -c %G -- "$archivo")
    bytes=$(stat -c %s -- "$archivo")
    enlaces=$(stat -c %h -- "$archivo")
    epoch=$(stat -c %Y -- "$archivo")
    octal=$(stat -c %a -- "$archivo")

    # Nombre y ruta absoluta
    local nombre directorio ruta
    nombre=$(basename -- "$archivo")
    directorio=$(cd -- "$(dirname -- "$archivo")" && pwd)
    if [ "$directorio" = "/" ]
    then
        ruta="/$nombre"
    else
        ruta="$directorio/$nombre"
    fi

    # Tipo (primer caracter de los permisos)
    local tipo
    case "${permisos:0:1}" in
        -) tipo="archivo" ;;
        d) tipo="directorio" ;;
        l) tipo="enlace simbolico" ;;
        c) tipo="dispositivo de caracteres" ;;
        b) tipo="dispositivo de bloques" ;;
        p) tipo="tuberia (FIFO)" ;;
        s) tipo="socket" ;;
        *) tipo="desconocido" ;;
    esac

    # Fecha en español
    local dia mes anio hora
    dia=$(date -d "@$epoch" +%-d)
    mes=$(date -d "@$epoch" +%-m)
    anio=$(date -d "@$epoch" +%Y)
    hora=$(date -d "@$epoch" +%H:%M)

    echo "Nombre: $nombre"
    echo "Ruta absoluta: $ruta"
    echo "Tipo: $tipo"

    if [ -L "$archivo" ]
    then
        echo "Apunta a: $(readlink -- "$archivo")"
    fi

    echo "Fecha de creacion: $dia de ${MESES[$((mes - 1))]} de $anio ($hora)"
    echo "Tamaño en bytes: $bytes bytes"
    echo "Enlaces: $enlaces"
    echo "Permisos: $permisos ($octal)"
    echo "User($usuario): $(describir "${permisos:1:3}")"
    echo "Group($grupo): $(describir "${permisos:4:3}")"
    echo "Others: $(describir "${permisos:7:3}")"
}

# ---------- Programa principal ----------
if [ "$#" -gt 1 ]
then
    echo "Uso: bash $0 [archivo]"
    exit 1
fi

# Modo con parametro (el que pide la tarea)
if [ "$#" -eq 1 ]
then
    mostrar_detalle "$1"
    exit $?
fi

# Modo interactivo: pide el archivo y permite analizar otros
echo "=== Detalle de archivos ==="

while true
do
    echo
    read -r -p "Nombre del archivo (o 'salir'): " ARCHIVO

    case "$ARCHIVO" in
        "")
            echo "Debes escribir un nombre"
            continue
            ;;
        salir|SALIR)
            echo "Hasta luego"
            break
            ;;
    esac

    echo
    mostrar_detalle "$ARCHIVO"
done