# `Bitácora de Clase / Jose Daniel`

[![Materia](https://img.shields.io/badge/Materia-Sistemas%20Operativos-blue)](#clase-1---sistemas-operativos)
[![Linux](https://img.shields.io/badge/Linux-Terminal-black?logo=linux&logoColor=white)](#comandos-aprendidos)
[![Bash](https://img.shields.io/badge/Bash-Scripts-green?logo=gnubash&logoColor=white)](SCRIPTS/)
[![TryHackMe](https://img.shields.io/badge/TryHackMe-Completado-red?logo=tryhackme&logoColor=white)](#evidencias)

> **Materia:** Sistemas Operativos
> **Alumno:** Jose Daniel
> **Tema principal:** Sistemas Operativos y Linux

> [!NOTE]
> Esta bitácora reúne los temas de las clases y las tareas de práctica realizadas en la materia.

---

## Índice

* [Clase 1 - Sistemas Operativos](#clase-1---sistemas-operativos)
* [Clase 2 - Linux y la Terminal](#clase-2---linux-y-la-terminal)
* [Clase 3 - Comandos de Linux](#clase-3---comandos-de-linux)
* [Tareas Realizadas](#tareas-realizadas)
* [Comandos Aprendidos](#comandos-aprendidos)
* [Conceptos Importantes](#conceptos-importantes)
* [Glosario](#glosario)
* [Windows vs Linux](#windows-vs-linux)
* [Actividades Realizadas](#actividades-realizadas)
* [Dificultades](#dificultades)
* [Lo que más aprendí](#lo-que-más-aprendí)
* [Reflexión General](#reflexión-general)
* [Evidencias](#evidencias)
* [Criterios de Evaluación](#criterios-de-evaluación)
* [Conclusión](#conclusión)

---

# Clase 1 - Sistemas Operativos

En la primera clase vimos qué son los **sistemas operativos**, para qué sirven y cuáles son sus principales características.

También aprendimos sobre las **distribuciones** y las diferentes **versiones** de los sistemas operativos.

### Temas vistos

* Sistemas operativos
* Distribuciones
* Versiones
* Windows
* macOS
* Linux

### Lo que aprendí

Aprendí que un sistema operativo es el software encargado de administrar los recursos de una computadora y permitir que el usuario pueda interactuar con ella.

También aprendí que existen diferentes sistemas operativos y que Linux cuenta con diferentes distribuciones.

### Lo que más me llamó la atención

Me llamó la atención que Linux no es solamente un sistema operativo, sino que existen diferentes distribuciones que pueden tener diferentes características y herramientas.

---

# Clase 2 - Linux y la Terminal

En la segunda clase vimos **Linux** y su **terminal**.

Aprendimos a utilizar algunos comandos básicos para navegar entre directorios y trabajar desde la terminal.

También comparamos algunas diferencias entre **Windows y Linux**.

### Temas vistos

* Linux
* Terminal
* Directorios
* Navegación
* Windows
* Diferencias entre Windows y Linux

### Lo que aprendí

Aprendí que la terminal permite interactuar con el sistema operativo mediante comandos.

También aprendí que muchas tareas que normalmente realizamos mediante una interfaz gráfica pueden hacerse directamente desde la terminal.

### Actividad realizada

Durante la clase practicamos la navegación entre carpetas utilizando diferentes comandos de Linux.

```bash
pwd
ls
cd
```

---

# Clase 3 - Comandos de Linux

En la última clase vimos diferentes **comandos de Linux** y practicamos su utilización desde la terminal.

Aprendimos comandos para consultar información, navegar entre directorios y trabajar con archivos y carpetas.

### Temas vistos

* Comandos
* Archivos
* Directorios
* Terminal
* Navegación

### Lo que aprendí

Aprendí que los comandos permiten realizar diferentes acciones de manera rápida desde la terminal.

También aprendí que es importante escribir correctamente los comandos porque un pequeño error puede hacer que no funcionen.

> [!TIP]
> Si no recuerdas qué hace un comando, usa `man comando` para ver su manual.

---

# Tareas Realizadas

Además de las clases, realicé diferentes tareas para practicar **Linux, la terminal y los scripts en bash**.

### Progreso de tareas

- [x] Tarea #996 - Ejercicios de Bandit en OverTheWire (entrega 09/10)
- [x] Tarea #993 - Menú en bash (entrega 16/10)
- [x] Tarea #992 - 18 bash scripts de `shell_linux.pdf` (entrega 16/10)
- [x] Tarea #990 - Investigación de la unidad 1 (entrega 16/10)
- [x] Tarea #989 - Módulo Linux Fundamentals de TryHackMe (entrega 23/10)
- [x] Tarea #988 - Módulo Windows Fundamentals de TryHackMe (entrega 23/10)
- [x] Tarea #991 - Compartir una noticia (tarea diaria)

---

## Tarea #996 - Ejercicios de Bandit (OverTheWire)

Me conecté por **SSH** al servidor de Bandit y fui resolviendo los niveles uno por uno, usando la contraseña de cada nivel para entrar al siguiente.

### Temas vistos

* SSH
* Búsqueda de archivos
* Permisos
* Redirecciones
* Codificación de datos

### Lo que aprendí

Aprendí a combinar comandos para encontrar información oculta dentro del sistema. También reforcé el uso de la terminal.

<details>
<summary>Ver los comandos que usé en Bandit</summary>

```bash
ls
cat
find
grep
sort
uniq
strings
base64
```

</details>

---

## Tarea #993 - Menú en bash

Desarrollé un script en bash con un **menú interactivo** que muestra varias opciones al usuario.

### Temas vistos

* Scripts en bash
* Condicional `case`
* Ciclo `while`
* Entrada de datos con `read`
* Permisos de ejecución

### Lo que aprendí

Aprendí a crear un programa que se repite hasta que el usuario elige salir. También aprendí a validar opciones incorrectas para que el script no falle.

<details>
<summary>Ver ejemplo del código del menú</summary>

```bash
#!/bin/bash
while true; do
  echo "1) Opción uno"
  echo "2) Opción dos"
  echo "3) Salir"
  read -p "Elige una opción: " op
  case $op in
    1) echo "Elegiste la opción uno";;
    2) echo "Elegiste la opción dos";;
    3) exit 0;;
    *) echo "Opción inválida";;
  esac
done
```

</details>

Para ejecutarlo:

```bash
chmod +x menu.sh
./menu.sh
```

---

## Tarea #992 - 18 bash scripts de shell_linux.pdf

Realicé los **18 scripts** del PDF y probé cada uno en la terminal.

### Temas vistos

* Variables
* Condicionales (`if`)
* Ciclos (`for`, `while`)
* Argumentos
* Operaciones aritméticas
* Manejo de archivos

### Lo que aprendí

Aprendí que un error pequeño de sintaxis puede hacer que el script no funcione, por lo que es importante revisar bien el código.

---

## Tarea #990 - Investigación de la unidad 1

Investigué los temas de la **unidad 1** en fuentes confiables y documentación oficial.

### Lo que aprendí

Aprendí a organizar la información con mis propias palabras, destacar los conceptos principales y agregar las referencias consultadas.

---

## Tarea #989 - Módulo Linux Fundamentals (TryHackMe)

Completé las salas del módulo usando la máquina virtual de TryHackMe desde el navegador.

### Temas vistos

* Navegación por el sistema de archivos
* Comandos esenciales
* Edición de archivos
* Procesos
* Permisos
* Tareas automatizadas

### Lo que aprendí

Aprendí a practicar los comandos de Linux en un entorno real y a responder las preguntas de cada sala.

---

## Tarea #988 - Módulo Windows Fundamentals (TryHackMe)

Realicé las salas del módulo para conocer mejor el sistema operativo **Windows**.

### Temas vistos

* Estructura del sistema
* Usuarios y permisos
* Administrador de tareas
* Registro de Windows
* Herramientas administrativas
* Medidas de seguridad integradas

### Lo que aprendí

Aprendí cómo funciona Windows por dentro y pude compararlo con Linux, lo que se relaciona con la sección de **Windows vs Linux**.

---

## Tarea #991 - Compartir una noticia (diaria)

Esta es una tarea diaria que cuenta como **participación**.

Cada día busqué una noticia relacionada con tecnología, ciberseguridad o Linux, la leí y compartí el enlace con un breve comentario sobre por qué me pareció relevante.

---

# Comandos Aprendidos

| Comando | Función                              |
| ------- | ------------------------------------ |
| `pwd`   | Muestra el directorio actual         |
| `ls`    | Muestra los archivos y carpetas      |
| `cd`    | Permite cambiar de directorio        |
| `mkdir` | Crea un directorio                   |
| `touch` | Crea un archivo                      |
| `clear` | Limpia la terminal                   |
| `rm`    | Elimina archivos                     |
| `cp`    | Copia archivos o directorios         |
| `mv`    | Mueve o cambia el nombre de archivos |
| `cat`   | Muestra el contenido de un archivo   |

> [!WARNING]
> El comando `rm` elimina archivos de forma permanente, sin enviarlos a una papelera. Úsalo con cuidado.

---

# Conceptos Importantes

### Sistema Operativo

Es el software principal de una computadora. Se encarga de administrar los recursos del sistema y permitir la interacción entre el usuario y el hardware.

### Linux

Es un sistema operativo de código abierto basado en el kernel de Linux. Cuenta con diferentes distribuciones.

### Distribución

Es una versión de Linux que incluye el kernel junto con diferentes programas, herramientas y configuraciones.

### Terminal

Es una interfaz que permite comunicarse con el sistema operativo mediante comandos.

### Directorio

Es una carpeta utilizada para organizar archivos y otros directorios.

---

# Glosario

| Término | Significado                                                              |
| ------- | ------------------------------------------------------------------------ |
| Kernel  | Núcleo del sistema operativo, comunica el software con el hardware       |
| Script  | Archivo con una lista de comandos que se ejecutan automáticamente        |
| Bash    | Intérprete de comandos más usado en Linux                                |
| SSH     | Protocolo para conectarse de forma segura a otra computadora             |
| Permisos| Reglas que indican quién puede leer, escribir o ejecutar un archivo      |

---

# Windows vs Linux

| Característica   | Windows | Linux |
| ---------------- | ------- | ----- |
| Interfaz gráfica | Sí      | Sí    |
| Terminal         | Sí      | Sí    |
| Código abierto   | No      | Sí    |
| Distribuciones   | No      | Sí    |
| Personalización  | Media   | Alta  |
| Uso de comandos  | Sí      | Sí    |

---

# Actividades Realizadas

Durante las clases realizamos diferentes actividades relacionadas con los sistemas operativos y Linux.

### Actividades principales

* Identificación de diferentes sistemas operativos.
* Introducción a Linux.
* Uso de la terminal.
* Creación y navegación entre directorios.
* Creación y manejo de archivos.
* Comparación entre Windows y Linux.
* Práctica de comandos básicos.
* Resolución de niveles de Bandit en OverTheWire.
* Creación de un menú y de scripts en bash.
* Realización de los módulos Linux Fundamentals y Windows Fundamentals de TryHackMe.

---

# Dificultades

Al principio puede resultar complicado recordar todos los comandos y su función.

Una de las principales dificultades fue acostumbrarme a utilizar la terminal en lugar de realizar las acciones mediante una interfaz gráfica.

También fue difícil depurar los errores de sintaxis al hacer los scripts en bash y avanzar en los niveles de Bandit.

Sin embargo, con la práctica los comandos se vuelven más fáciles de recordar y utilizar.

---

# Lo que más aprendí

> La terminal es una herramienta muy útil para administrar un sistema operativo y realizar diferentes tareas de manera rápida mediante comandos.

---

# Reflexión General

Durante estas clases aprendí los conceptos básicos relacionados con los **sistemas operativos**, sus distribuciones y versiones.

También aprendí a utilizar **Linux y su terminal**, además de diferentes comandos para trabajar con archivos y directorios.

Estos conocimientos me ayudaron a comprender mejor cómo funciona un sistema operativo y cómo podemos interactuar con él utilizando comandos.

---

# Evidencias

Todos los archivos de las tareas están en este mismo repositorio.

### Bandit (OverTheWire)

Registro de los niveles resueltos: [bandit.txt](bandit.txt)

### Menú en bash

* Script: [menu.sh](menu.sh)
* Carpeta con el proyecto: [Menu](Menu/)

### Scripts de shell_linux.pdf

Los 18 scripts están en la carpeta [SCRIPTS](SCRIPTS/).

### Investigación de la unidad 1

Documento: [Investigación](Investigaci%C3%B3n.md)

### TryHackMe - Linux Fundamentals

![Linux Fundamentals completado](TryHackme-Linux.jpg)

### TryHackMe - Windows Fundamentals

![Windows Fundamentals completado](TryHackme-Windows.jpg)
---

# Criterios de Evaluación

| Criterio      | Porcentaje |
| ------------- | ---------- |
| Examen        | 30%        |
| Tareas        | 30%        |
| Participación | 30%        |
| Asistencia    | 10%        |
| **Total**     | **100%**   |

---

# Conclusión

Esta bitácora reúne los principales temas y actividades realizadas durante las clases de **Sistemas Operativos**, junto con las tareas de práctica en Linux, bash, Bandit y TryHackMe.

El aprendizaje de Linux y la terminal será útil para continuar desarrollando conocimientos relacionados con la informática, programación y administración de sistemas.

---

## Fin de la Bitácora

> *Aprender sistemas operativos es aprender cómo funciona una parte fundamental de la computadora.*

**© Jose Daniel — Bitácora de Clase**

<img width="330" height="304" alt="Walking Polar Bear Sticker - Walking polar bear - Descubre y comparte GIF" src="https://github.com/user-attachments/assets/14f5121b-cfbf-4cda-9f7d-ebfcc7590991" />
