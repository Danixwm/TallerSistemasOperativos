#!/usr/bin/env python3

import re
import subprocess
from pathlib import Path

# -----------------------------------------
# CONFIGURACION DEL RETO
# -----------------------------------------

# Carpeta donde se encuentra este programa
BASE_DIR = Path(__file__).resolve().parent

# Carpeta que funcionara como sandbox
SANDBOX_DIR = BASE_DIR / "sandbox"

# Archivo secreto
FLAG_FILE = SANDBOX_DIR / "flag.txt"

# Bandera personalizada
FLAG_CONTENT = "FLAG{tu_propio_texto}"


# -----------------------------------------
# CREAR SANDBOX Y ARCHIVO SECRETO
# -----------------------------------------

def crear_sandbox():

    SANDBOX_DIR.mkdir(exist_ok=True)

    # Crear la bandera solamente si no existe
    if not FLAG_FILE.exists():
        FLAG_FILE.write_text(
            FLAG_CONTENT + "\n",
            encoding="utf-8"
        )

    print("Sandbox preparado correctamente.")


# -----------------------------------------
# VALIDAR CARACTERES CON REGEX
# -----------------------------------------

# Se permiten: a, c, f, l, s, t, punto,
# asterisco, guion y espacios.
#
# Se bloquean letras como g y x, necesarias
# para escribir literalmente "flag.txt".

INVALID_CHAR = re.compile(r"[^acflst.*\-\s]")


def validar_comando(comando):

    # Revisar cada caracter que escribe el usuario
    for caracter in comando:

        if INVALID_CHAR.search(caracter):
            print("Caracter no permitido:", repr(caracter))
            print("El comando no cumple las reglas del Jail.")
            return False

    return True


# -----------------------------------------
# EJECUTAR COMANDOS DE FORMA CONTROLADA
# -----------------------------------------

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


# -----------------------------------------
# MOSTRAR CONTENIDO DE ARCHIVOS
# -----------------------------------------

def leer_archivo(patron):

    # No permitir rutas ni salir de la sandbox
    if "/" in patron or "\\" in patron or patron in {".", ".."}:
        print("Ruta no permitida.")
        return

    archivos = []

    # Buscar archivos usando comodines
    for archivo in SANDBOX_DIR.glob(patron):

        try:
            ruta = archivo.resolve(strict=True)

            # Comprobar que el archivo siga dentro
            # de la carpeta sandbox
            if SANDBOX_DIR.resolve() in ruta.parents and ruta.is_file():
                archivos.append(ruta)

        except (OSError, RuntimeError):
            continue

    if not archivos:
        print("No se encontraron archivos.")
        return

    # Ejecutar cat sin utilizar una shell
    ejecutar_seguro(["cat", "--", *map(str, archivos)])


# -----------------------------------------
# PROCESAR LOS COMANDOS
# -----------------------------------------

def procesar_comando(comando):

    partes = comando.split()

    if partes == ["ls"]:

        # Mostrar los archivos de la sandbox
        ejecutar_seguro(["ls", "-la", "--"])

    elif len(partes) == 2 and partes[0] == "cat":

        # Leer archivos utilizando un patron
        leer_archivo(partes[1])

    else:

        print("Comando no reconocido o formato incorrecto.")
        print("Comandos disponibles: ls y cat <patron>")


# -----------------------------------------
# MENU INTERACTIVO DEL JAIL
# -----------------------------------------

def main():

    crear_sandbox()

    print("\n-----------------------------")
    print("       PYTHON JAIL")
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

        # Salir del programa
        if comando.lower() in ("salir", "exit"):
            print("Cerrando Jail...")
            break

        # Validar los caracteres
        if not validar_comando(comando):
            print("Acceso denegado. Cerrando Jail...")
            break

        # Procesar el comando permitido
        procesar_comando(comando)


# -----------------------------------------
# INICIO DEL PROGRAMA
# -----------------------------------------

if __name__ == "__main__":
    main()
