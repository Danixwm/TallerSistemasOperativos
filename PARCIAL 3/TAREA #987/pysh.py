#!/usr/bin/env python3

import re
import subprocess
from pathlib import Path

# Rutas del reto
BASE_DIR = Path(__file__).resolve().parent
SANDBOX_DIR = BASE_DIR / "sandbox"
FLAG_FILE = SANDBOX_DIR / "flag.txt"

# Bandera del reto
FLAG_CONTENT = "FLAG{ENCONTRASTE-LA-BANDERA}"


# Crear la carpeta y el archivo secreto
def crear_sandbox():
    SANDBOX_DIR.mkdir(exist_ok=True)
    FLAG_FILE.write_text(FLAG_CONTENT + "\n", encoding="utf-8")
    print("Sandbox preparado correctamente.")


# Caracteres permitidos
INVALID_CHAR = re.compile(r"[^acflst.*\-\s]")


# Validar cada caracter
def validar_comando(comando):
    for caracter in comando:
        if INVALID_CHAR.search(caracter):
            print("Caracter no permitido:", repr(caracter))
            return False

    return True


# Ejecutar comandos sin shell
def ejecutar_seguro(argumentos):
    try:
        resultado = subprocess.run(
            argumentos,
            cwd=SANDBOX_DIR,
            shell=False,
            capture_output=True,
            text=True,
            timeout=3,
            check=False
        )

        if resultado.stdout:
            print(resultado.stdout, end="")

        if resultado.stderr:
            print(resultado.stderr, end="")

    except subprocess.TimeoutExpired:
        print("El comando supero el tiempo permitido.")

    except Exception as error:
        print("Error al ejecutar:", error)


# Buscar archivos dentro de la sandbox
def leer_archivo(patron):
    if "/" in patron or "\\" in patron or patron in {".", ".."}:
        print("Ruta no permitida.")
        return

    archivos = []

    for archivo in SANDBOX_DIR.glob(patron):
        try:
            ruta = archivo.resolve(strict=True)

            if SANDBOX_DIR.resolve() in ruta.parents and ruta.is_file():
                archivos.append(ruta)

        except (OSError, RuntimeError):
            continue

    if not archivos:
        print("No se encontraron archivos.")
        return

    ejecutar_seguro(["cat", "--", *map(str, archivos)])


# Procesar los comandos permitidos
def procesar_comando(comando):
    partes = comando.split()

    if partes == ["ls"]:
        ejecutar_seguro(["ls", "-la", "--"])

    elif len(partes) == 2 and partes[0] == "cat":
        leer_archivo(partes[1])

    else:
        print("Comando no reconocido. Usa ls o cat <patron>.")


# Iniciar el Jail
def main():
    crear_sandbox()

    print("\n-----------------------------")
    print("          PYTHON JAIL")
    print("-----------------------------")
    print("Escribe 'salir' para terminar.")
    print("Escribe 'ls' para ver los archivos.")

    while True:
        try:
            comando = input("\nPYJAIL >> ").strip()

        except (EOFError, KeyboardInterrupt):
            print("\nSaliendo del Jail...")
            break

        if not comando:
            continue

        if comando.lower() == "salir":
            print("Cerrando Jail...")
            break

        if not validar_comando(comando):
            print("Acceso denegado. Cerrando Jail...")
            break

        procesar_comando(comando)


if __name__ == "__main__":
    main()