#!/usr/bin/env python3
"""Tarea #985 - Herramienta en Python para interactuar con el sistema de archivos.

Usa unicamente el modulo `os`. Operaciones disponibles:
  1) Mostrar directorio actual      (os.getcwd)
  2) Listar contenido               (os.listdir)
  3) Cambiar de directorio          (os.chdir)
  4) Crear archivo                  (os.open / os.write / os.close)
  5) Crear directorio               (os.mkdir)
  6) Borrar archivo                 (os.remove)
  7) Borrar directorio vacio        (os.rmdir)
  8) Renombrar archivo/directorio   (os.rename)
  9) Mover archivo/directorio       (os.rename a otra ruta)
"""
import os


def mostrar_directorio():
    print("Directorio actual:", os.getcwd())


def listar_contenido():
    ruta = input("Ruta a listar (Enter = actual): ").strip() or "."
    try:
        for nombre in sorted(os.listdir(ruta)):
            completa = os.path.join(ruta, nombre)
            tipo = "[DIR] " if os.path.isdir(completa) else "      "
            print(tipo + nombre)
    except OSError as error:
        print("Error:", error)


def cambiar_directorio():
    ruta = input("Nuevo directorio: ").strip()
    try:
        os.chdir(os.path.expanduser(ruta))
        print("Ahora estas en:", os.getcwd())
    except OSError as error:
        print("Error:", error)


def crear_archivo():
    nombre = input("Nombre del archivo a crear: ").strip()
    texto = input("Contenido inicial (opcional): ")
    try:
        # O_EXCL evita sobrescribir un archivo que ya existe
        fd = os.open(nombre, os.O_WRONLY | os.O_CREAT | os.O_EXCL, 0o644)
        os.write(fd, texto.encode("utf-8"))
        os.close(fd)
        print("Archivo creado:", nombre)
    except OSError as error:
        print("Error:", error)


def crear_directorio():
    nombre = input("Nombre del directorio a crear: ").strip()
    try:
        os.mkdir(nombre)
        print("Directorio creado:", nombre)
    except OSError as error:
        print("Error:", error)


def borrar_archivo():
    nombre = input("Archivo a borrar: ").strip()
    if not os.path.isfile(nombre):
        print("No existe o no es un archivo comun")
        return
    if input(f"Seguro que quieres borrar '{nombre}'? (s/n): ").lower() != "s":
        print("Cancelado")
        return
    try:
        os.remove(nombre)
        print("Archivo borrado")
    except OSError as error:
        print("Error:", error)


def borrar_directorio():
    nombre = input("Directorio vacio a borrar: ").strip()
    try:
        os.rmdir(nombre)
        print("Directorio borrado")
    except OSError as error:
        print("Error:", error)


def renombrar():
    viejo = input("Nombre actual: ").strip()
    nuevo = input("Nombre nuevo: ").strip()
    if os.path.exists(nuevo):
        print("Ya existe un elemento con ese nombre")
        return
    try:
        os.rename(viejo, nuevo)
        print(f"Renombrado: {viejo} -> {nuevo}")
    except OSError as error:
        print("Error:", error)


def mover():
    origen = input("Archivo/directorio a mover: ").strip()
    destino = input("Directorio destino: ").strip()
    if not os.path.isdir(destino):
        print("El destino no es un directorio existente")
        return
    nuevo = os.path.join(destino, os.path.basename(origen))
    if os.path.exists(nuevo):
        print("Ya existe un elemento con ese nombre en el destino")
        return
    try:
        os.rename(origen, nuevo)
        print(f"Movido a: {nuevo}")
    except OSError as error:
        print("Error:", error)


OPCIONES = {
    "1": ("Mostrar directorio actual", mostrar_directorio),
    "2": ("Listar contenido", listar_contenido),
    "3": ("Cambiar de directorio", cambiar_directorio),
    "4": ("Crear archivo", crear_archivo),
    "5": ("Crear directorio", crear_directorio),
    "6": ("Borrar archivo", borrar_archivo),
    "7": ("Borrar directorio vacio", borrar_directorio),
    "8": ("Renombrar", renombrar),
    "9": ("Mover", mover),
}


def main():
    while True:
        print("\n=== Herramienta de archivos ===")
        for clave, (texto, _) in OPCIONES.items():
            print(f" {clave}) {texto}")
        print(" 0) Salir")

        try:
            eleccion = input("Opcion: ").strip()
        except EOFError:
            break

        if eleccion == "0":
            print("Hasta luego")
            break
        if eleccion in OPCIONES:
            OPCIONES[eleccion][1]()
        else:
            print("Opcion invalida")


if __name__ == "__main__":
    main()