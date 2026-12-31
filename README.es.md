# CW-Striker v2.1 — portado a Chakra Warriors v0.703.0

> 🌐 [Read in English](README.md) · **Leer en español**

**CW-Striker** reconstruye Chakra Warriors alrededor de un esquema de mando estilo Shinobi Striker — y añade el contenido que el juego base nunca tuvo: marionetas canónicas, clones de sombra que lanzan tus jutsus, un creador de personaje ampliado y una guerra de Akatsuki guionada. El port a la versión **v0.703.0** del juego lo conserva todo, reconstruido sobre la versión nueva del autor. El combate vanilla queda **100% intacto** — CW-Striker sustituye la capa de mando y añade contenido.

**Nuevo en la v2.1:** la instalación es ahora **un único ZIP pequeño (~742 KB)** que se aplica sobre tu propio juego oficial — se acabaron las descargas de varios GB. Y la **rueda de modes** ahora lista **todos los modes que tu personaje tiene realmente disponibles**, sin tope: cambia de un personaje a otro.

![Controles](controls-0702.png)

## El esquema Striker
- **3 ruedas de jutsus de 10 huecos** en LB / RB / LB+RB — tus 3 builds, con el arte de Jutsu Illustrations dentro de las ruedas y el HUD (si ese mod está instalado).
- **Wire kunai**: toque de RT para el salto de parkour, **RT mantenido en el aire para el wire**, mantenido en el suelo para el súper salto cargado.
- **Sustitución estilo Storm** con LT en hitstun, **esquiva de guardia** con un flick del stick, puerta de diálogos (A confirma y nunca salta; B cierra), radial de ojos de 3 estados (Abrir / Mangekyō / Cerrar), iconos de botón en toda la interfaz y un pase de agilidad (correr 13, carrera ninja 21, gravedad 40, salto 17, pared 16, air dash 32).
- **Rueda de modes** (D-Pad ↑ mantenido): **todos** los modes que el personaje actual tiene disponibles — más Apagar, Mundo mental y el selector de etapa del Susanoo.

## Marionetas y clones, canon
- Las marionetas humanas conservan el ADN del original — aspecto, nivel, clan y jutsus al 60% — con **tarjeta selectora en el menú Kuchiyose**: eliges qué 2 cuerpos salen.
- El **Sandaime Kazekage** pelea con sus cuatro firmas Satetsu reales (890 HP, 50 s).
- **Todos** los clones de Kage Bunshin / Tajū lanzan tus jutsus (stats al 50% / 20%, 1 HP, fondo de chakra cerrado — cuando se acaba, pelean a golpes).

## Un creador más grande
- **Nace jinchūriki si tú lo eliges**, bloqueado por aldea como en el canon, sellado y sin control (la tirada de nacimiento del 1% sigue ahí si lo dejas al azar).
- **Elige tu familia**: ambos padres, solo madre, solo padre, huérfano con cuidador, y hasta 3 hermanos.
- **Presets de personaje**: guarda tus decisiones de creación y recárgalas en otra partida.

## Social
- **Relaciones con buscador**: por nombre y con filtros de aldea (Rogue tiene su propia sección), rango y estado.
- **Invita a un amigo a tu organización, cara a cara** — puede unirse, negarse… o delatarte ante su Kage. Unirse topa en 70% y delatar nunca baja del 1%.

## Eventos
- **Frente de aldeas**: cuando tu aldea esté en guerra, te llaman a un frente de 8 contra 8 escalado a tu Poder.
- **La saga de guerra contra Akatsuki**: el líder contra los cinco Kage (si caen dos Kage, él gana y desaparece), caza de dúos, los Seis Caminos contra tu aldea y el choque final con revividos Edo Tensei contra la Alianza Shinobi.

## Cómo instalar

Una sola ruta y una sola descarga pequeña — sobre el juego oficial **v0.703.0**:

- **Descarga:** `CW-Striker-CorePatch-v0.703.0.zip` (~742 KB) de la última release.
- **Necesita:** el juego oficial actualizado a la **v0.703.0** y el **Integrated Mod Manager v2.1 «OpenCreator»** instalado en él.
- **Pasos:** suelta el ZIP en `Mods/CorePatchPackages` → Ajustes → Mods → Core Script Patches → marca CW-Striker + la casilla de confianza → **Build** → cierra el juego y lanza con `CorePatches-v703/Launch Core Patches.cmd`.
- **Guardados:** la edición del Manager usa un **perfil separado** — tus guardados oficiales se pueden copiar a mano (en un solo sentido; mira las notas de la release).
- **PadIcons:** incluidos en el paquete, se instalan solos.

## Linux / SteamOS (Proton)

El juego y el Mod Manager son builds de Windows: en Linux / SteamOS todo corre vía **Proton, dentro del mismo prefijo**. Instala primero el juego oficial (con el launcher del autor, bajo Proton), después el Mod Manager en la carpeta del juego, suelta el ZIP en `Mods/CorePatchPackages` y haz el **Build desde el panel de Mods del juego**, igual que en Windows. El `.cmd` no corre en Linux — para lanzar la edición, añade `CorePatches-v703/Launch Core Patches.exe` como **juego no-Steam** con Proton, o lanza el `.exe` de la edición desde el mismo prefijo una vez que el helper la ha preparado. Los guardados en SteamOS viven dentro del prefijo de Proton (el equivalente a `AppData/Roaming`), así que el tip de copia manual de las notas de la release aplica igual buscando la carpeta del prefijo. **Aún no probado en Steam Deck — se agradecen reportes.**

**Legacy:** las descargas de la v2.0 (la Full ya parcheada en partes 7z y la línea Lite) quedan en la release v2.0 solo para la **v0.702.0** del juego — no sirven en la 0.703.

## Notas
- Todos los menús y textos añadidos están en **inglés por defecto**.
- Respalda tus guardados antes.
- Se recomienda mucho un mando estilo Xbox.
- Proyecto de fan; sin afiliación con el autor original.
