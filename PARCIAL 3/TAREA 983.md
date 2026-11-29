# Tarea #983: X11, GNOME, KDE y Xfce en Linux

> Información consultada el 27 de noviembre de 2026.

## Índice

1. [Cómo funciona el entorno gráfico en Linux](#1-cómo-funciona-el-entorno-gráfico-en-linux)
2. [X11](#2-x11)
3. [GNOME](#3-gnome)
4. [KDE Plasma](#4-kde-plasma)
5. [Xfce](#5-xfce)
6. [Comparación](#6-comparación)
7. [Comandos útiles](#7-comandos-útiles)
8. [Conclusiones](#8-conclusiones)
9. [Fuentes](#9-fuentes)

---

## 1. Cómo funciona el entorno gráfico en Linux

La interfaz gráfica de Linux se organiza en capas que se pueden intercambiar:

```text
Aplicaciones (navegador, editor, terminal)
        ↓
Entorno de escritorio (GNOME, KDE Plasma, Xfce)
        ↓
Servidor o protocolo gráfico (X11 o Wayland)
        ↓
Kernel Linux y controladores
        ↓
Hardware (GPU, monitor, teclado, ratón)
```

Un **entorno de escritorio** es un conjunto integrado de programas: gestor de ventanas, paneles, menús, administrador de archivos y herramientas de configuración.

<div align="center">

<img src="capas.png" width="650" alt="Diagrama de las capas del entorno gráfico">

</div>

---

## 2. X11

### ¿Qué es?

**X Window System, versión 11 (X11)** es un sistema y protocolo para mostrar interfaces gráficas en sistemas tipo Unix. X nació en el MIT en 1984 y la versión 11 se publicó en 1987. Su implementación más usada en Linux es **X.Org Server**.

X11 **no es un entorno de escritorio**: proporciona la base para dibujar ventanas y recibir la entrada del teclado y el ratón.

### Arquitectura cliente-servidor

| Componente | Función |
|---|---|
| Servidor X | Controla pantalla, teclado y ratón |
| Cliente X | Aplicación que pide dibujar ventanas |
| Gestor de ventanas | Decide posición, bordes y comportamiento de las ventanas |
| Compositor (opcional) | Agrega transparencias, sombras y animaciones |

El **servidor** corre en la computadora que tiene la pantalla, y los **clientes** pueden correr en esa misma máquina o en otra a través de la red. Por ejemplo, con SSH:

```bash
ssh -X usuario@servidor
xclock
```

### Ventajas

- Muchos años de uso y gran compatibilidad con programas y hardware antiguo.
- Ejecución remota de aplicaciones gráficas.
- Herramientas de automatización como `xrandr`, `xdotool` y `xmodmap`.

### Desventajas

- Diseño antiguo y complejo.
- Poco aislamiento: un cliente puede observar la entrada o la pantalla de otros.
- El desarrollo de funciones nuevas se ha trasladado a Wayland.

### Wayland y XWayland

**Wayland** es el protocolo moderno que está reemplazando a X11. En él, el compositor hace también el trabajo de servidor gráfico. **XWayland** es un servidor X que funciona dentro de una sesión Wayland para seguir ejecutando aplicaciones hechas para X11.

<div align="center">

<img src="x11.png" width="650" alt="Arquitectura cliente-servidor de X11">

</div>

---

## 3. GNOME

- **Origen:** proyecto iniciado en 1997 por Miguel de Icaza y Federico Mena.
- **Biblioteca gráfica:** GTK.
- **Componentes:** GNOME Shell (interfaz), Mutter (compositor), Archivos/Nautilus, GDM (inicio de sesión).
- **Filosofía:** interfaz sencilla, uniforme y con pocas distracciones.
- **Uso:** vista de *Actividades* para buscar aplicaciones, ver ventanas y cambiar de área de trabajo.
- **Personalización:** limitada de fábrica; se amplía con extensiones y GNOME Tweaks.
- **Versión reciente:** GNOME 51, publicada el 16 de septiembre de 2026.
- **X11:** GNOME 50 (marzo de 2026) eliminó la sesión X11. GNOME funciona sobre Wayland y ejecuta aplicaciones X11 mediante XWayland.

**Ventajas:** diseño limpio y consistente, buena accesibilidad y soporte para pantallas táctiles.

**Desventajas:** consume más recursos que Xfce y varias opciones requieren extensiones.

<div align="center">

<img src="gnome.png" width="650" alt="Captura del escritorio GNOME">

<p><em>GNOME en Ubuntu.</em></p>

</div>

Fuente: [Wikimedia Commons] 

---

## 4. KDE Plasma

- **Origen:** KDE fue fundado en octubre de 1996 por Matthias Ettrich.
- **Nombres:** **KDE** es la comunidad y su software; **Plasma** es su entorno de escritorio.
- **Biblioteca gráfica:** Qt.
- **Componentes:** Plasma Shell, KWin (compositor), Dolphin (archivos), Konsole (terminal).
- **Filosofía:** ofrecer muchas funciones y opciones de personalización.
- **Uso:** por defecto tiene panel inferior y menú de aplicaciones, familiar para usuarios de Windows.
- **X11:** Plasma 6.8 (14 de octubre de 2026) eliminó la sesión X11. Las aplicaciones X11 siguen funcionando con XWayland. Plasma 6.7 fue la última serie con sesión X11.

**Ventajas:** muy configurable, con muchas funciones integradas.

**Desventajas:** la cantidad de opciones puede abrumar a quien empieza.

![Captura del escritorio KDE Plasma](PARCIAL 3/imagenes/kde.png)

<div align="center">

<img src="kde.png" width="650" alt="Captura del escritorio KDE Plasma">

<p><em>KDE Plasma 6.0.3 en Fedora Linux 40.</em></p>

</div>

---

## 5. Xfce

- **Origen:** creado por Olivier Fourdan; inició el proyecto a finales de 1996 y la primera versión salió en 1997.
- **Biblioteca gráfica:** GTK.
- **Componentes:** Xfwm4 (gestor de ventanas), Xfce Panel, Thunar (archivos), xfdesktop (escritorio).
- **Filosofía:** ligereza, rapidez, estabilidad y diseño modular.
- **Versión estable:** Xfce 4.20 (15 de diciembre de 2024). La 4.22 se espera previsiblemente a inicios de 2027.
- **X11 y Wayland:** usa X11 de forma habitual. El soporte para Wayland en 4.20 es experimental, y su compositor propio, **xfwl4**, está en fase preliminar.

**Ventajas:** bajo consumo de recursos, ideal para equipos modestos, y fácil de entender.

**Desventajas:** apariencia más tradicional, menos efectos y soporte de Wayland todavía incompleto.

<div align="center">

<img src="xfce.png" width="650" alt="Captura del escritorio Xfce">

<p><em>Escritorio Xfce.</em></p>

</div>

---

## 6. Comparación

| Característica | GNOME | KDE Plasma | Xfce |
|---|---|---|---|
| Biblioteca | GTK | Qt | GTK |
| Gestor o compositor | Mutter | KWin | Xfwm4 |
| Administrador de archivos | Archivos (Nautilus) | Dolphin | Thunar |
| Consumo de recursos (relativo) | Alto | Medio a alto | Bajo |
| Personalización de fábrica | Baja | Muy alta | Media a alta |
| Sesión X11 en versiones recientes | No | No (desde 6.8) | Sí |
| Wayland | Sí | Sí | Experimental |
| Recomendado para | Quien busca simplicidad | Quien quiere personalizar | Equipos con pocos recursos |

El consumo real depende de la distribución, la versión y la configuración.

---

## 7. Comandos útiles

Saber qué sesión y escritorio se están usando:

```bash
echo $XDG_SESSION_TYPE      # x11, wayland o tty
echo $XDG_CURRENT_DESKTOP   # GNOME, KDE, XFCE, etc.
```

Instalar un escritorio en Debian o derivados:

```bash
sudo apt update
sudo apt install gnome-core            # GNOME
sudo apt install kde-plasma-desktop    # KDE Plasma
sudo apt install xfce4                 # Xfce
```

Las versiones instaladas dependen de las que ofrezca cada distribución.

---

## 8. Conclusiones

- **X11** es la base gráfica tradicional; **GNOME, KDE Plasma y Xfce** son entornos de escritorio que funcionan por encima de la capa gráfica.
- La transición a **Wayland** está avanzada: GNOME y KDE Plasma ya retiraron sus sesiones X11, mientras Xfce sigue usando X11 principalmente.
- No hay un escritorio mejor para todos: la elección depende del hardware y de las preferencias de cada usuario.

---

## 9. Fuentes

- [X Window System (Wikipedia)](https://en.wikipedia.org/wiki/X_Window_System)
- [How the Linux desktop has grown (Opensource.com)](https://opensource.com/article/19/8/how-linux-desktop-grown)
- [Twenty Years of KDE (Planet KDE)](https://planet.kde.org/cornelius-schumacher-2016-10-14-twenty-years-of-kde/)
- [Xfce (Wikipedia)](https://en.wikipedia.org/wiki/Xfce)
- [GNOME 50 debuts with X11 axed (The Register)](https://www.theregister.com/software/2026/03/19/gnome-50-debuts-with-x11-axed-wayland-front-and-center/5224877)
- [GNOME 51 Released (Phoronix)](https://phoronix.com/news/GNOME-51-Released)
- [Prepping for Plasma's last X11-supported release (Planet KDE)](https://planet.kde.org/david-edmundson-2026-06-02-ex-11-prepping-for-plasmas-last-x11-supported-release/)
- [KDE Plasma 6.8 (The Register)](https://www.theregister.com/software/2026/10/15/kde-hits-30-decides-its-time-to-move-out-of-the-x11-era/5303293)
- [Noticias de Xfce](https://xfce.org/feed)
- [Blog de Xfce: xfwl4](https://blog.xfce.org/2026/08/)
- [Xfce 4.22 roadmap (Phoronix)](https://phoronix.com/news/Xfce-4.22-Roadmap)
