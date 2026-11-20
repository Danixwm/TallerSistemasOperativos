#!/usr/bin/env python3
#Tarea 985 - Taller de Sistemas Operativos
} 
import os

# Colores solo si la salida es una terminal y no se pidio NO_COLOR
if os.isatty(1) and "NO_COLOR" not in os.environ:
    VERDE = "\033[32m"
    ROJO = "\033[31m"
    AMARILLO = "\033[33m"
    FIN = "\033[0m"
else:
    VERDE = ROJO = AMARILLO = FIN = ""


def ok(mensaje):
    print(VERDE + mensaje + FIN)


def error(mensaje):
    print(ROJO + "Error: " + str(mensaje) + FIN)


def aviso(mensaje):
    print(AMARILLO + mensaje + FIN)


def tabla(encabezados, filas, col_numero=None):
    anchos = [len(h) for h in encabezados]
    for fila in filas:
        for i, celda in enumerate(fila):
            anchos[i] = max(anchos[i], len(str(celda)))

    linea = "+" + "+".join("-" * (a + 2) for a in anchos) + "+"

    def formato(fila, con_color):
        celdas = []
        for i, c in enumerate(fila):
            texto = str(c).ljust(anchos[i])
            if con_color and i == col_numero:
                texto = AMARILLO + texto + FIN
            celdas.append(" " + texto + " ")
        return "|" + "|".join(celdas) + "|"

    print(linea)
    print(formato(encabezados, False))
    print(linea)
    for fila in filas:
        print(formato(fila, True))
    print(linea)


def entradas(ruta=".", ocultos=True):
    carpetas = []
    archivos = []
    for nombre in sorted(os.listdir(ruta), key=str.lower):
        if not ocultos and nombre.startswith("."):
            continue
        if os.path.isdir(os.path.join(ruta, nombre)):
            carpetas.append(nombre)
        else:
            archivos.append(nombre)
    return carpetas, archivos


def mostrar_directorio():
    print("Directorio actual:", os.getcwd())


def listar_contenido():
    ruta = input("Ruta a listar (Enter = actual): ").strip() or "."
    try:
        carpetas, archivos = entradas(ruta)
    except OSError as e:
        error(e)
        return

    filas = []
    for nombre in carpetas:
        filas.append(["Carpeta", nombre, "-"])
    for nombre in archivos:
        try:
            peso = os.path.getsize(os.path.join(ruta, nombre))
        except OSError:
            peso = "?"
        filas.append(["Archivo", nombre, peso])

    if filas:
        tabla(["Tipo", "Nombre", "Bytes"], filas)
    else:
        print("(carpeta vacia)")


def cambiar_directorio():
    ruta = input("Nuevo directorio: ").strip()
    try:
        os.chdir(os.path.expanduser(ruta))
        ok("Ahora estas en: " + os.getcwd())
    except OSError as e:
        error(e)


def crear_archivo():
    nombre = input("Nombre del archivo a crear: ").strip()
    texto = input("Contenido inicial (opcional): ")
    try:
        fd = os.open(nombre, os.O_WRONLY | os.O_CREAT | os.O_EXCL, 0o644)
        os.write(fd, texto.encode("utf-8"))
        os.close(fd)
        ok("Archivo creado: " + nombre)
    except OSError as e:
        error(e)


def crear_directorio():
    nombre = input("Nombre del directorio a crear: ").strip()
    try:
        os.mkdir(nombre)
        ok("Directorio creado: " + nombre)
    except OSError as e:
        error(e)


def borrar_archivo():
    nombre = input("Archivo a borrar: ").strip()
    if not os.path.isfile(nombre):
        aviso("No existe o no es un archivo comun")
        return
    if input(f"Seguro que quieres borrar '{nombre}'? (s/n): ").lower() != "s":
        aviso("Cancelado")
        return
    try:
        os.remove(nombre)
        ok("Archivo borrado")
    except OSError as e:
        error(e)


def borrar_directorio():
    nombre = input("Directorio vacio a borrar: ").strip()
    try:
        os.rmdir(nombre)
        ok("Directorio borrado")
    except OSError as e:
        error(e)


def renombrar():
    viejo = input("Nombre actual: ").strip()
    nuevo = input("Nombre nuevo: ").strip()
    if os.path.exists(nuevo):
        aviso("Ya existe un elemento con ese nombre")
        return
    try:
        os.rename(viejo, nuevo)
        ok(f"Renombrado: {viejo} -> {nuevo}")
    except OSError as e:
        error(e)


def mover():
    origen = input("Archivo/directorio a mover: ").strip()
    destino = os.path.expanduser(input("Directorio destino: ").strip())
    if not os.path.isdir(destino):
        aviso("El destino no es un directorio existente")
        return
    nuevo = os.path.join(destino, os.path.basename(origen))
    if os.path.exists(nuevo):
        aviso("Ya existe un elemento con ese nombre en el destino")
        return
    try:
        os.rename(origen, nuevo)
        ok("Movido a: " + nuevo)
    except OSError as e:
        error(e)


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


def mostrar_menu():
    filas = [[clave, texto] for clave, (texto, _) in OPCIONES.items()]
    filas.append(["0", "Salir"])
    tabla(["#", "Opcion"], filas, 0)


def main():
    mostrar_menu()
    while True:
        print()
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
            aviso("Opcion invalida")


if __name__ == "__main__":
    try:
        main()
    except (EOFError, KeyboardInterrupt):
        print("\nHasta luego")