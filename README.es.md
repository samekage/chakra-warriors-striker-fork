# Chakra Warriors × Striker (CW-Striker)

> 🌐 [Read in English](README.md) · **Leer en español**

Un **fork no oficial, hecho por un fan**, de [Chakra Warriors](https://github.com/Sokucushindo/Chakra-Warriors) (de **Sokucushindo**) que cambia la sensación de su combate por una inspirada en *Naruto to Boruto: Shinobi Striker*: rápido, vertical, a base de cancelaciones — y pensado **para mando desde el primer día**, con ruedas radiales de jutsus, herramientas y modos.

Sale en dos sabores: una **versión completa** (el juego entero recompilado, `.exe`) y una **versión Lite** (un mod para el juego original). El mismo esquema de mando, distinta profundidad — [el porqué, más abajo](#por-qué-una-es-un-exe-y-la-otra-un-mod).

![Esquema de mando](esquema-control.png)

## Capturas

<!-- TODO (mantenedor): deja las capturas reales en una carpeta `capturas/` y enlázalas aquí. Juego sugerido: la rueda de jutsus abierta, la rueda de modos con «Apagar» y «Mundo mental», la barrita de la capa con View mantenido, el wire kunai en el aire, un combo a mitad de juggle. -->

*(Muy pronto — aquí irán las capturas del juego.)*

## Versión completa (.exe)

El juego entero, recompilado con la capa Striker dentro de su código.

**Qué añade**

- **Pase de agilidad** — correr, dash, salto, wall-run y dash aéreo más rápidos, con un arco de salto más seco.
- **Esquema Striker** — X golpe ligero, **Y golpe fuerte** (rama launcher; Y + atrás = slam contra el suelo), B herramientas, LT guardia, RT salto de chakra / wire / deflect.
- **Cancelaciones (el «weave»)** — tras conectar un golpe, cancela a guardia o a esquiva de guardia; juggle más flotante y paso de combo más largo.
- **Esquiva de guardia** con flick del stick, **recovery roll** al levantarse, **deflect** con RT en guardia y **sustitución** con LT en hitstun o derribado.
- **Wire kunai** — RT en el aire lanza un kunai girando a la pared y te lleva hasta ella.
- **Tres ruedas de jutsus** (LB / RB / LB+RB) — cada rueda es una de tus builds; el toque lanza el jutsu cargado y mantener abre la rueda (cámara lenta, selección con el stick derecho y con memoria). Además, **rueda de herramientas** (mantener B) y **rueda de modos** (mantener cruceta ↑) donde **Apagar** y **Mundo mental** están siempre que aplican.
- **Capa CW con View mantenido** — interactuar, desenvainar, dōjutsu, posturas de arma y mapa, con su barrita de ayudas en pantalla mientras View está mantenido. El toque de View no hace nada.
- **Mando en todas partes** — menús y diálogos se navegan con la cruceta (la B cierra los diálogos de verdad), el HUD muestra tus 3 jutsus cargados con iconos reales de botón de Xbox y no queda ni un rastro de teclado mientras juegas con mando.

**Instalación**

1. Descarga el ZIP de la **versión completa** desde la [última Release](../../releases/latest) y descomprímelo donde quieras.
2. Ejecuta `ChakraWarriors.exe`. Sin launcher y sin instalación.
3. **Comparte guardado con el juego original** — haz una copia de tu carpeta de partidas antes si te da cosa.
4. El gestor Mod Menu viene preinstalado junto al .exe (con el mod *Kage Retirement* incluido): los mods se encienden en **Ajustes → Mods**.

## Versión Lite (mod)

Un solo archivo de script para el **juego original, sin modificar** — sin ejecutable nuevo.

**Qué añade**: las tres ruedas de jutsus, la rueda de herramientas, la rueda de modos (con Apagar y Mundo mental), el esquema de mando completo (movimiento analógico, cámara con el stick derecho, sustitución con LT en hitstun, la capa de View con su barrita de ayudas) y diálogos amables con el mando (foco + B para cerrar). El detalle completo — incluido exactamente qué *no* puede hacer — está en [lite/README.md](lite/README.md).

**Instalación**

1. Necesitas el juego original **y el gestor Mod Menu** instalado (su `override.cfg` y sus carpetas `ModMenu` y `Mods` junto al .exe del juego).
2. Descarga `50-CWStrikerLite.gd` desde la [última Release](../../releases/latest) y cópialo en esa carpeta **`Mods`**.
3. En el juego: **Ajustes → Mods → enciende «CW Striker Lite»**. Para quitarla, apágala y borra el archivo.

## Por qué una es un .exe y la otra un mod

Por dónde tienen que vivir los cambios. Las ruedas y el esquema de botones solo necesitan *hablar* con el juego — mandarle sus propias acciones, llamar a sus funciones públicas (`begin_cast`, la API de Modes), dibujar una capa por encima — y eso un mod sí puede hacerlo, corriendo sobre el juego original.

El resto vive **dentro del código compilado del jugador**: las constantes de movimiento, las ventanas de cancelación de los combos, la física del juggle, el wire, la rama del golpe fuerte que el juego base había retirado, incluso la carrera ninja sostenida (el juego base comprueba la tecla Shift *física*). Ningún script externo puede reescribir nada de eso — hay que **recompilar el juego con los cambios dentro**, y un juego recompilado es un .exe. Esa es toda la diferencia: **Lite = lo que cabe por encima; completa = lo que tuvo que ir dentro.**

## Guardados

Las dos versiones comparten la carpeta de partidas del juego original y son compatibles con sus guardados. El único archivo extra que escribe cualquiera de las dos es la memoria de jutsus cargados de las ruedas (`striker_wheels.json`), compartido por ambas. **Haz copia de seguridad antes de probar cualquiera** — es una build de fan, no una versión oficial.

## Requisitos

- PC con Windows.
- Un mando estilo Xbox (el esquema está construido alrededor de él; el teclado y el ratón siguen funcionando en la versión completa, y la Lite no los toca).

## Créditos

- **Chakra Warriors** — el juego, su mundo y sus sistemas son de **Sokucushindo** y sus colaboradores. Este fork existe porque el juego es de código abierto; todo el crédito del juego en sí es suyo.
- **Iconos de botón** — Kenney Input Prompts (CC0).
- **Mod Menu** y el mod **Kage Retirement** — de sus respectivos autores de la comunidad; incluidos en la build completa por comodidad.
- La capa de combate, las ruedas y el esquema de CW-Striker — construidos con ayuda de Claude (Muse).

*Trabajo de fan, no oficial y sin ánimo de lucro. Sin afiliación con Sokucushindo, Bandai Namco ni los titulares de la IP de Naruto.*
