#!/bin/bash

# ---------- Easy: ID único del sistema ----------
id_sistema() {
    local hash
    hash=$(md5sum /etc/passwd | cut -c1-6)
    echo "ID del sistema: ${hash}"
}

# ---------- Intermedio: cambio en monedas ----------
dar_cambio() {
    local entrada enteros decimales total
    read -rp "Cantidad (ej. 1.68): " entrada

    if ! [[ $entrada =~ ^[0-9]+(\.[0-9]{1,2})?$ ]]; then
        echo "Formato invalido"
        return 1
    fi

    # Separar parte entera y decimal, y pasar todo a centavos (solo enteros)
    enteros=${entrada%%.*}
    decimales=""
    [[ $entrada == *.* ]] && decimales=${entrada#*.}
    decimales=$(printf '%-2s' "$decimales")   # rellena a 2 dígitos
    decimales=${decimales// /0}
    total=$(( 10#$enteros * 100 + 10#$decimales ))

    local monedas=(25 10 5 1) cantidades=() m
    for m in "${monedas[@]}"; do
        cantidades+=( $(( total / m )) )
        total=$(( total % m ))
    done

    echo "25c: ${cantidades[0]} | 10c: ${cantidades[1]} | 5c: ${cantidades[2]} | 1c: ${cantidades[3]}"
}

# ---------- Difícil: raíz cuadrada (método de Newton) ----------
raiz_cuadrada() {
    local valor
    read -rp "Numero: " valor

    if ! [[ $valor =~ ^[0-9]+(\.[0-9]+)?$ ]]; then
        echo "Numero no valido"
        return 1
    fi

    bc -l <<EOF
n = $valor
x = n
prev = 0
epsilon = 0.000001
pasos = 0

define valor_abs(v) {
    if (v < 0) return (-v)
    return (v)
}

while (valor_abs(x - prev) > epsilon) {
    prev = x
    x = (x + n / x) / 2
    pasos += 1
}

print "Raiz: ", x, " (iteraciones: ", pasos, ")\n"
EOF
}

# ---------- Menú ----------
mostrar_menu() {
    echo ""
    echo "=== MENU O.2 ==="
    echo "1. Easy - Unique System ID"
    echo "2. Intermedio - Making Change"
    echo "3. Dificil - Square Root"
    echo "4. Salir"
}

menu() {
    local opcion
    while true; do
        mostrar_menu
        read -rp "Opcion: " opcion

        case $opcion in
            1) id_sistema ;;
            2) dar_cambio ;;
            3) raiz_cuadrada ;;
            4) break ;;
            *) echo "Opcion no valida" ;;
        esac
    done
}

menu