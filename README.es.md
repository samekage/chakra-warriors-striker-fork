# CW-Striker — para Chakra Warriors v0.707.0

> 🌐 [Read in English](README.md) · **Leer en español**

**CW-Striker** reconstruye Chakra Warriors alrededor de un esquema de mando estilo Shinobi Striker — y añade el contenido que el juego base nunca tuvo: marionetas canónicas, clones de sombra que lanzan tus jutsus, un creador de personaje ampliado y una guerra de Akatsuki guionada. El port a la versión **v0.707.0** del juego lo conserva todo y suma una segunda capa entera de sistemas: una IA enemiga consciente del rango, un sistema Bunshin completo con su propia maestría, nacimientos de doble clan, una elección Ironman entre heredero o muerte, un selector «Special» en modo Vida, cuerpos de los Seis Caminos para el líder NPC de Akatsuki, una consola debug y una ayuda de apuntado suave. El combate vanilla queda **100% intacto** — CW-Striker sustituye la capa de mando y añade contenido.

**Nuevo en la 0.707:** un único ZIP pequeño que se aplica sobre tu propio juego oficial con el Integrated Mod Manager — y todo lo listado abajo en «Los sistemas de la 0.707».

![Controles](controls-0707.png)

## Controles — el esquema completo

### Mando (estilo Xbox)

- **3 ruedas de jutsus de 10 huecos** en LB / RB / LB+RB — **son** tus 3 builds (rueda 1 = build 1, 2 = 2, 3 = 3; no hay lista de ruedas aparte). Toque de bumper para lanzar el jutsu cargado, mantener para abrir la rueda. El arte de Jutsu Illustrations aparece dentro de las ruedas y el HUD si ese mod está instalado.
- **X** ataque ligero · **Y** ataque fuerte · **A** salto · **B** herramienta / mantener para la rueda de herramientas · **Start** mapa.
- **Wire kunai**: toque de RT para el salto de parkour, **RT mantenido en el aire para el wire**, mantenido en el suelo para el súper salto cargado.
- **Sustitución estilo Storm** con LT en hitstun, **esquiva de guardia** con un flick del stick, asistencia técnica con un flick al estar derribado.
- **Puerta de diálogos**: con un diálogo abierto, A solo confirma (nunca salta) y B lo cierra.
- **Radial de ojos** (mantener cruceta ←): Abrir / Mangekyō / Cerrar. Un toque simple de cruceta ← desenvaina la espada.
- **Bunshin**: cruceta → sola lanza el clon equipado — toque = la cantidad recordada, mantener = radial de cantidad (selección con el stick derecho).
- **Capa View**: View + → = píldora del soldado · View + ← = ungüento (salve).
- **Rueda de modos** (mantener cruceta ↑; un toque rápido conserva el toque vanilla de modo/grado): un **solo radial con dos anillos y sin páginas, jamás** — el anillo interior lleva las **familias** de modos (Puertas, Sabio, mantos Bijū, Dōjutsu…) y el exterior muestra los modos de la familia que estás apuntando. **LT / RT saltan entre anillos**; el stick solo elige por ángulo dentro del anillo activo. Apagar y Mundo mental viven también en la rueda, y el selector de etapa del Susanoo aparece cuando puedes usarlo. La rueda lista **solo los modos que el personaje actual tiene realmente disponibles** — 1, 10 o 400, todos en el mismo menú.
- **Carrera ninja**: deja el stick izquierdo **pulsado como botón** mientras avanzas; a los ~5 s entra la carrera turbo. El doble empujón hacia adelante es solo la embestida corta.
- **Pad Mode Toggle** (Auto / Always / Never): con teclado y ratón el juego vuelve a los controles y la interfaz vanilla.

### Teclado y ratón

- **Z (mantener)** — la **rueda Bunshin**: mantén Z y elige el tipo de clon y la cantidad con el **ratón** (el ángulo del puntero selecciona); suelta para lanzar. Es la gemela en teclado del radial de cruceta →.
- **B (mantener)** — la **rueda de modos**: un toque rápido de B conserva su comportamiento vanilla (modo/grado); **mantén B (~220 ms)** y se abre la misma rueda de modos de dos anillos, seleccionada con el **ratón** — aquí **el anillo sigue la distancia del puntero al centro** (cerca = familias, lejos = los modos de esa familia). Sin páginas tampoco.
- **Shift (mantener)** — carrera ninja, igual que el stick pulsado del mando.
- El resto del esquema de teclado sigue al juego, con la puerta de diálogos y las ruedas de la capa Striker reflejadas como arriba.

### Debug (opcional, inactivo salvo que lo actives tú)

- Con un archivo llamado `cw_debug.flag` junto al ejecutable del juego, una **consola debug** se abre con **`** (tecla bajo Esc) o **F9** en cualquier pantalla — y el mundo del juego **se congela de verdad** mientras está abierta (Esc cierra). También aparece una **pestaña CW Debug** en Ajustes. Los comandos cubren estado, spawns, tiempo, eventos de mundo, rangos, bestias con colas y un gancho de prueba por cada sistema de CW-Striker (ver el changelog). Sin el archivo flag, nada de esto existe.

## La capa Striker (heredada de la v2.1)

- **Pase de agilidad**: correr 13, carrera ninja 21, gravedad 40, salto 17, pared 16, air dash 32.
- **Ratón virtual**: el stick derecho mueve un cursor grande y visible en Mapa, libro Bingo, Tiendas y Equipo.
- HUD: barra de 3 celdas con el jutsu cargado y barrido de enfriamiento, iconos reales de botón de mando en avisos y huecos.
- Las marionetas humanas conservan el ADN del original — aspecto, nivel, clan y jutsus al 60% de poder — con **tarjeta selectora en el menú Kuchiyose**: eliges qué 2 cuerpos salen. El **Sandaime Kazekage** pelea con sus cuatro firmas Satetsu reales (890 HP, 50 s).
- **Creador de personaje**: nace jinchūriki si tú lo eliges (bloqueado por aldea como en el canon; la tirada de nacimiento del 1% sigue ahí si lo dejas al azar), **elige tu familia** (ambos padres, solo madre, solo padre, huérfano con cuidador, hasta 3 hermanos) y **presets de personaje** que puedes guardar y recargar.
- **Relaciones con buscador**: por nombre y con filtros de aldea (Rogue tiene su propia sección), rango y estado. **Invita a un amigo a tu organización, cara a cara** — puede unirse, negarse… o delatarte ante su Kage. Unirse topa en 70% y delatar nunca baja del 1%.
- **Frentes de Aldeas** (8 contra 8, escalado a tu Poder) y la **saga de guerra contra Akatsuki**: el líder contra los cinco Kage, caza de dúos, los Seis Caminos contra tu aldea y el choque final con revividos Edo Tensei.

## Los sistemas de la 0.707

### IA enemiga — tres capas (A + B + C)

- **A — Perfiles por rango**: cada enemigo piensa y pelea según su nivel de rango (el tiempo de reacción y el suelo de habilidad escalan de genin a Kage; los miembros de Akatsuki están en los niveles altos, y su líder y sus Caminos en el más alto).
- **B — Adaptación intra-combate**: los enemigos de nivel medio y alto leen lo que repites dentro de una pelea y se ajustan — no se guarda memoria entre peleas.
- **C — Memoria de rival y huida**: los NPC con nombre del mundo te recuerdan entre encuentros. Un enemigo en desventaja puede romperse y huir al 30% / 20% / 10% de vida según su nivel, y los supervivientes vuelven un poco más finos. Los luchadores de tipo jefe o bloqueados por historia (Caminos, Edo, anfitriones de bestia, Kage, objetivos bingo, participantes de duelos y de guerra) nunca huyen.

### El sistema Bunshin

Los clones de sombra dejan de ser jutsus normales y se convierten en un sistema propio:

- Su propia maestría, **Bunshinjutsu** (0–300), visible en la pantalla de maestrías y en la tarjeta Bunshin sobre la barra de huecos. Crece **solo en combate**: +0,05 por clon que creas y +0,05 por clon tuyo que cae. Lanzar pide **solo Bunshinjutsu — nunca Ninjutsu**.
- Un tipo de clon **equipado** en la tarjeta («Equipped Bunshin»); se lanza con Z / cruceta →, con la cantidad elegida en el radial. Las técnicas de clon **salen por completo de la lista de jutsus**.
- **Kage Bunshin**: radial numérico, hasta **10** clones con un presupuesto del **45%**. **Taijū Kage Bunshin**: hasta **30** clones con un presupuesto del **88%** — a Bunshinjutsu 300 un Taijū completo cuesta el **88% de tu chakra máximo**. La familia elemental/resto paga su coste base por clon, con un descuento de hasta −50% según crece la maestría. **El número que eliges es el número que aparece** — lanzamiento y animación coinciden.
- **El modelo de coste**: pagas **solo al crear los clones** — no hay drenaje por segundo. Mientras los clones vivan, esa parte de tu **chakra máximo queda congelada** y tu **chakra no se regenera**. Cuando un clon muere, **su parte vuelve** a tu chakra actual y el máximo se descongela en esa misma medida, clon a clon — como en la serie.
- **Recastear solo disipa**: aprieta el lanzamiento otra vez con clones vivos y todos se disipan (con su chakra devuelto); los clones nuevos solo pueden crearse cuando no queda ninguno vivo — el interruptor vanilla, conservado.
- **Un solo ciclo de vida para todos los clones**: sin temporizadores dentro del sistema (el clon de Raiton incluido) — un clon dura hasta que lo matan o disipas el conjunto.
- **Los clones Training se unen al sistema** como su propia familia: equipables, escalables desde el radial, hostiles solo contra ti, con XP de combate real — y el entrenamiento **termina cuando tu salud llega al 30%**: ahí todos los clones Training desaparecen.

### Doble Clan

Al crear el personaje puedes nacer de **dos clanes de tu aldea**. Recibes un **50% al azar de las habilidades de cada clan — técnicas y pasivos** (las naturalezas kekkei genkai ruedan como unidades), tirado **una sola vez** y fijo para ese personaje. Los dōjutsu quedan fuera de la tirada: dos clanes con dōjutsu te dan **un ojo de cada uno**; un solo clan con dōjutsu da ambos ojos (50%) o un ojo (50%). Los hijos de un personaje de doble clan heredan **un solo clan**, al azar.

### Ironman (modo Vida)

La 0.707 vanilla trajo su propio interruptor Ironman; CW-Striker añade el momento que importa: cuando un personaje Ironman muere **con heredero**, un popup pregunta — **seguir viviendo como tu heredero, o morir** y terminar la historia (permadeath real: el slot se borra). Sin heredero no hay popup. Perder ante tu maestro nunca lo dispara.

### Selector «Special» (modo Vida)

Tres opciones combinables en la pantalla de Vida, fijadas antes de la tirada de vida:

- **Jinchūriki** — una bestia sellada garantizada (si la tirada ya te la dio, se respeta).
- **Rinnegan** — el paquete Nagato exacto: un huérfano de Amegakure con los parámetros del propio fundador vanilla.
- **Hybrid Clan** — estatus de doble clan desde el modo Vida; la pareja de clanes se sortea **80% de tu propia aldea / 20% de otra aldea**. Combinado con Rinnegan, en los ojos gana el Rinnegan.

### Los Seis Caminos del líder de Akatsuki

El líder **NPC** de Akatsuki ahora construye sus propios Seis Caminos, a la manera canónica: **reclama cadáveres** — el anfitrión muerto tras una extracción, y las presas de élite (rango ≥ 3) — **un cuerpo por evento**, en el orden de los Caminos, hasta seis. Cada cuerpo conserva la identidad del ninja caído como registro del mundo y se encarna con el kit vanilla de su Camino, el Rinnegan reflejado del líder y la **IA de nivel más alto (tier 4)**. Los cuerpos residen en la cueva de Akatsuki y acompañan al líder en la defensa de la estatua y en el duelo contra el líder. Un cuerpo destruido libera su hueco para el siguiente reclamo; uno caído permanece 120 s sin reencarnar. Si el líder es el jugador, muere, o la organización se disuelve, el módulo se retira.

### Ayuda de apuntado suave (solo jugador)

No se añade ningún lock-on y nada cambia sin un objetivo fijado — pero con uno:

- El **taijutsu** gira suavemente tu orientación (y con ella tu paso) hacia el objetivo fijado durante el golpe, con un tope de ~240°/s: un defensor que se desplaza lateral lo bastante rápido sigue haciéndote fallar, y las esquivas siguen esquivando.
- Las **herramientas arrojadizas** (kunai, shuriken, senbon, sellos…) se curvan ligeramente hacia el objetivo fijado — solo cuando el lanzamiento nace dentro de un cono de 25° respecto a él, y la propia esquiva del objetivo sigue cortando el guiado a mitad de vuelo.

Los enemigos no ganan nada de esto.

## Cómo instalar

Una sola ruta y una sola descarga pequeña — sobre el juego oficial **v0.707.0**:

- **Descarga:** `CW-Striker-CorePatch-v0.707.0.zip` de la última release.
- **Necesita:** el juego oficial actualizado a la **v0.707.0** y el **Integrated Mod Manager de Demon (build extendida para 0.707)** instalado en él.
- **Pasos:** suelta el ZIP en `Mods/CorePatchPackages` → abre el juego → Ajustes → Mods → Core Script Patches → **Refresh dropped patch ZIPs** → marca el paquete CW-Striker **y** la casilla de confianza (el contador debe decir «1 selected») → **Build selected core patches for next start** → «Built and verified» → cierra el juego por completo y lanza la edición desde `CorePatches-v707`.
- **Guardados:** la edición del Manager usa un **perfil separado** — tus guardados oficiales se pueden copiar a mano (en un solo sentido; mira las notas de la release).
- **PadIcons:** incluidos en el paquete, se instalan solos.

## Linux / SteamOS (Proton)

El juego y el Mod Manager son builds de Windows: en Linux / SteamOS todo corre vía **Proton, dentro del mismo prefijo**. Instala primero el juego oficial (con el launcher del autor, bajo Proton), después el Mod Manager en la carpeta del juego, suelta el ZIP en `Mods/CorePatchPackages` y haz el **Build desde el panel de Mods del juego**, igual que en Windows. Lanza el `.exe` de la edición desde el mismo prefijo una vez que el helper la ha preparado. Los guardados viven dentro del prefijo de Proton (el equivalente a `AppData/Roaming`), así que el tip de copia manual de las notas de la release aplica igual. **Aún no probado en Steam Deck — se agradecen reportes.**

**Legacy:** las descargas de la v2.1 quedan en la release v2.1 solo para la **v0.703.0** del juego, y las de la v2.0 solo para la **v0.702.0** — no sirven en la 0.707.

## Notas
- Todos los menús y textos añadidos están en **inglés por defecto**.
- Respalda tus guardados antes.
- Se recomienda mucho un mando estilo Xbox.
- Proyecto de fan; sin afiliación con el autor original.
