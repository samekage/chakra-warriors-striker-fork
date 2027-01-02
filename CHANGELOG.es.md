# Registro de cambios

> 🌐 [English](CHANGELOG.md) · **Español**

## v2.2.1 — Hotfix: Auto run (2027-01-01)

- **Auto run (mando)**: doble empujón del stick izquierdo hacia adelante para alternar la carrera ninja — sin mantener el stick pulsado como botón. Otros dos empujones la apagan. El modo queda armado al soltar el stick, el turbo a los 5 segundos funciona como antes, y el método de mantener el stick pulsado sigue funcionando en paralelo. Aviso en pantalla: «Auto run: ON/OFF».

## v2.2 — Port a la v0.707.0 del juego, la build de sistemas (2027-01-01)

El fork entero, reconstruido sobre la **v0.707.0** del autor, más una segunda capa de sistemas que no existía en la v2.1. La distribución mantiene su forma: un único ZIP pequeño (~1,1 MB, 26 scripts) para el Integrated Mod Manager de Demon (build extendida para 0.707), soltado en `Mods/CorePatchPackages`, construido desde Ajustes → Mods → Core Script Patches y lanzado desde `CorePatches-v707`. Todo lo de la v2.1 se conserva (esquema de mando Striker, marionetas canon, clones casteadores de la línea anterior, creador, Relaciones, Frentes, la saga de guerra de Akatsuki).

### Sistemas nuevos

- **IA enemiga, tres capas.** **A — perfiles por rango**: el tiempo de reacción y el suelo de habilidad escalan por nivel de rango, de genin a Kage; los miembros de Akatsuki están arriba, y su líder y sus Caminos en lo más alto. **B — adaptación intra-combate**: los enemigos de nivel medio/alto se ajustan a lo que repites dentro de una pelea (sin memoria entre peleas). **C — memoria de rival y huida**: los NPC con nombre del mundo te recuerdan; un enemigo en desventaja puede huir al 30% / 20% / 10% de vida según su nivel, y los supervivientes vuelven un poco más finos. Los luchadores de tipo jefe o bloqueados por historia nunca huyen.
- **El sistema Bunshin.** Las técnicas de clon salen de la lista de jutsus y se convierten en un sistema propio, con su maestría — **Bunshinjutsu** (0–300, crecimiento solo en combate: +0,05 por clon creado, +0,05 por clon perdido). Un tipo de clon equipado en la tarjeta Bunshin; lanzamiento con Z / cruceta → y radial de cantidad. Kage Bunshin: hasta 10 con un presupuesto del 45%. Taijū: hasta 30 con un presupuesto del 88% (un lanzamiento completo a maestría 300 cuesta el 88% de tu chakra máximo). Lanzar pide solo Bunshinjutsu, nunca Ninjutsu.
- **Modelo de coste Bunshin.** Pagas solo al crear — sin drenaje por segundo. Mientras los clones vivan, su parte de tu **chakra máximo queda congelada** y el **chakra no se regenera**; cada clon que muere devuelve su parte y descongela esa medida del máximo. **Recastear solo disipa** el conjunto activo (con el chakra devuelto); clones nuevos solo cuando no quede ninguno vivo. **Sin temporizadores** dentro del sistema — los clones duran hasta que los matan o los disipas.
- **Los clones Training se unen al sistema Bunshin** como su propia familia (equipables, escalables, XP de combate real) — y el entrenamiento **termina al 30% de salud del jugador**: ahí todos los clones Training desaparecen.
- **Doble Clan.** Nacer de dos clanes de tu aldea: un 50% al azar, tirado una vez y fijo, de las técnicas **y** pasivos de cada clan (las naturalezas kekkei genkai ruedan como unidades). Los dōjutsu quedan fuera de la tirada — dos clanes con dōjutsu dan un ojo de cada uno; uno solo da ambos ojos o un ojo al 50/50. Los hijos heredan un solo clan al azar.
- **Ironman, la elección.** Sobre el interruptor Ironman que la 0.707 vanilla ya trae: una muerte Ironman **con heredero** abre un popup — seguir viviendo como tu heredero, o morir de verdad (el slot se borra). Sin heredero no hay popup; perder ante tu maestro nunca lo dispara.
- **Selector «Special» (modo Vida).** Tres opciones combinables antes de la tirada: **Jinchūriki** (bestia sellada garantizada), **Rinnegan** (el paquete Nagato exacto — huérfano de Amegakure, los parámetros del fundador) y **Hybrid Clan** (estatus de doble clan; pareja sorteada 80% misma aldea / 20% de otra aldea; con Rinnegan, en los ojos gana el Rinnegan).
- **Los Seis Caminos del líder de Akatsuki.** El líder NPC reclama cadáveres — el anfitrión muerto de una extracción, las presas de élite (rango ≥ 3) — un cuerpo por evento, en el orden de los Caminos, hasta seis. Los cuerpos conservan la identidad de mundo del ninja caído, se encarnan con el kit vanilla de su Camino, el Rinnegan reflejado del líder y la IA de tier 4, viven en la cueva y acompañan al líder en la defensa de la estatua y en el duelo contra el líder. Destruido libera el hueco; caído significa 120 s fuera.
- **Consola debug y pestaña CW Debug** (opcional, tras un archivo `cw_debug.flag` junto al .exe): una consola de comandos con **`** / **F9** en cualquier pantalla que **congela el mundo de verdad**, más una pestaña en Ajustes con la misma consola y el estado por sistema. Spawns, tiempo, eventos de mundo, misiones, rangos, bestias con colas, y una capa genérica `cw get/set/keys` sobre el estado del juego — con un gancho de prueba por cada sistema CW (tier de IA, maestría Bunshinjutsu, dual apply/reroll/clear, el popup Ironman sin morir, caminos del líder claim/list/destroy…).
- **Ayuda de apuntado suave (solo jugador).** Con un objetivo fijado, el taijutsu gira tu orientación — y tu paso — hacia él durante el golpe (tope ≈ 240°/s; los desplazamientos laterales rápidos y las esquivas lo siguen venciendo), y las herramientas arrojadizas se curvan ligeramente hacia él dentro de un cono de 25° (la esquiva del objetivo sigue cortando el guiado). Sin objetivo, vanilla puro. Los enemigos no ganan nada.

### Controles

- **Rueda de modos reconstruida como radial de dos anillos.** Un solo menú, **sin páginas**: anillo interior = familias de modos, anillo exterior = los modos de la familia apuntada. En mando (mantener cruceta ↑) **LT / RT saltan entre anillos** y el stick elige por ángulo; en teclado, **mantener B** abre la misma rueda y el anillo sigue la distancia del ratón al centro (un toque de B conserva el toque vanilla de modo/grado). Apagar, Mundo mental y el selector de Susanoo siguen en la rueda.
- **Rueda Bunshin de teclado**: mantener **Z** y elegir tipo y cantidad con el ratón — la gemela del radial de cruceta →.
- **Ruedas espejo de builds confirmadas como regla**: rueda 1 = build 1, 2 = 2, 3 = 3 — las ruedas son las builds, sin lista de ruedas aparte.
- Cruceta → sola es solo Bunshin; píldora en View + →, ungüento en View + ← (la mezcla anterior de capas de la cruceta quedó revertida).

### Arreglos encontrados en las pruebas en vivo (0.707)

- **Freeze de la consola**: el vigía anti-atasco del HUD forzaba la reanudación del juego bajo la consola debug; la consola ahora está registrada como capa de UI legítima y el freeze se mantiene.
- **Conteos reales de clones**: Kage Bunshin y Taijū invocaban en silencio los 2 / 16 vanilla mientras la animación mostraba los números del sistema — el número del radial ahora llega al invocador real y la animación coincide con el spawn.
- **Modelo de coste aplicado**: la primera build de la 0.707 cobraba de menos el Taijū y dejaba regenerar chakra con clones vivos (parte de los clones de la vía multitud escapaba del registro del sistema); el registro ahora cubre todas las rutas de spawn.
- La maestría de clones se renombró a **Bunshinjutsu** en toda la interfaz; la fila de la tarjeta Bunshin ahora dice «Equipped Bunshin».
- **Clones fantasma**: la multitud fantasma de ~1 segundo al lanzar Taijū (la multitud decorativa vanilla) ya no aparece en los lanzamientos del sistema.
- **Gatillos en la rueda de modos**: LT/RT ejecutaban sus acciones normales (salto / guardia) al cambiar de anillo con la rueda abierta — con la rueda abierta, los gatillos ahora solo cambian de anillo.

## v2.1 — Port a la v0.703.0 del juego, distribución nueva (2026-12-31)

El fork entero, reconstruido sobre la **v0.703.0** del autor. Los 16 scripts reemplazados se re-fusionaron contra la versión nueva y se verificaron en vivo (la instalación de prueba B2). El combate vanilla queda intacto, igual que en la v2.0. Lo que cambia es cómo lo consigues:

### Distribución — completamente nueva
- **Un único ZIP pequeño (~742 KB), una sola ruta.** `CW-Striker-CorePatch-v0.703.0.zip` es un paquete CorePatch para el **Integrated Mod Manager v2.1 «OpenCreator»** de Demon: suéltalo en `Mods/CorePatchPackages`, márcalo (con la casilla de confianza), Build, y lanza con `CorePatches-v703/Launch Core Patches.cmd`. Sin pasos de aprobación ni registro. Los 19 **PadIcons** van dentro del paquete como assets declarados y se instalan solos junto al .exe de la edición.
- **Guardados:** la edición del Manager corre con un **perfil de guardado separado** (tus guardados oficiales se pueden copiar a mano, en un solo sentido — mira las notas de la release).
- Las descargas de la v2.0 (Full en 3 partes 7z, Lite) quedan en la release v2.0 para la v0.702.0 del juego; no sirven en la 0.703.

### Arreglo
- **Rueda de modos:** la rueda (mantener cruceta ↑) ahora lista **todos los modos disponibles para el personaje actual** — la lista anterior tenía un tope silencioso y podía ocultar modos que tenías. El contenido ahora cambia por personaje, igualando exactamente lo que ese personaje puede usar. Apagar, Mundo mental y el selector de etapa del Susanoo siguen ahí.

### Heredado de la v2.0 (contenido sin cambios)
El esquema de mando Striker completo (3 ruedas de 10, wire kunai, sustitución Storm, esquiva de guardia, puerta de diálogos, radial de ojos, pase de agilidad), las marionetas canon con la tarjeta selectora de Kuchiyose, el Sandaime Kazekage, los clones de sombra casteadores, el selector jinchūriki, la elección de familia y los presets de personaje en el creador, los filtros de Relaciones, las invitaciones a la organización, los Frentes de Aldeas y la saga de guerra de Akatsuki. Todos los menús y textos añadidos están en inglés por defecto.

## v2.0 — Port a la v0.702.0 del juego (2026-12-31)

El fork entero, reconstruido sobre la versión nueva del autor. El combate vanilla de la 0.702 (tiempos de combo, Balance) queda intacto — CW-Striker sustituye la capa de mando y añade contenido. Los guardados de la 0.635 cargan sin cambios. Todos los menús y textos añadidos están en inglés por defecto.

### Lista completa de lo que añade CW-Striker

**Controles (el esquema Striker, en sustitución de la capa oficial de mando)**
- Mapeo completo estilo Xbox: X ataque ligero, Y ataque fuerte (la rama pesada del propio juego), A salto, B herramienta / mantener para la rueda de herramientas, Start = mapa.
- **3 ruedas de jutsus de 10 huecos** (LB, RB, LB+RB) — SON tus 3 builds; toque de bumper para lanzar el jutsu cargado, mantener para abrir la rueda; cámara lenta 0,25 con la rueda abierta; memoria de selección por rueda.
- Las ruedas se guardan **por personaje** (en el guardado), nunca se comparten entre personajes.
- **Rueda de modos** (mantener cruceta ↑): todos los modos que tienes, más Apagar, Mundo mental y un selector de etapa del Susanoo.
- **Radial de ojos** (mantener cruceta ←): Abrir ojos / Mangekyō / Cerrar — se acabó el ciclo por toques.
- **Radial de Sigilo / Meditación** (mantener cruceta ↓); toque de ↓ = interactuar. Toque de cruceta ← = ungüento, → = píldora.
- **Puerta de diálogos**: con un diálogo abierto, A solo confirma (nunca salta) y B cierra el diálogo.
- **Capa View** (mantener View): desenvainar, posturas, mapa — con una barra de pistas en pantalla sobre el HUD.
- **Ratón virtual**: el stick derecho mueve un cursor grande y visible en Mapa, libro Bingo, Tiendas y Equipo; A = clic, X = clic derecho; el foco y el cursor se entregan el control limpiamente.
- **Pad Mode Toggle**: Auto / Always / Never — con teclado y ratón el juego vuelve a los controles y la interfaz vanilla.
- HUD: barra de 3 celdas con el jutsu cargado y barrido de enfriamiento, iconos reales de botón en avisos y huecos, y **arte de Jutsu Illustrations dentro de las ruedas y las celdas del HUD** cuando ese mod de la comunidad está instalado.

**Movimiento y sensación de combate (el sistema de combate en sí sigue vanilla)**
- Pase de agilidad: correr 13, carrera ninja 21, gravedad 40, salto 17, carrera por pared 16, air dash 32.
- **Wire kunai**: toque de RT = salto de parkour al punto marcado; **RT mantenido en el aire = wire kunai** (abanico de 13 rayos de anclaje, tirón a 42 m/s, 50 m de alcance); RT mantenido en el suelo = súper salto cargado.
- **Esquiva de guardia**: flick del stick guardando para una embestida en el suelo (economía de evasión compartida con las evasiones vanilla de aire/pared).
- **Sustitución estilo Storm**: aprieta LT en hitstun para sustituir (relanza la sustitución del propio juego, con su bloqueo de Balance).
- Asistencia técnica: flick al estar derribado para alimentar la ventana de ukemi vanilla.

**Marionetas (canon)**
- Las marionetas humanas capturan el **registro completo** del caído (aspecto, nivel, clan, ojos, jutsus), no solo un nombre: pelean como enemigos completos al **60% de poder durante 60 s**, mortales, con hilos de chakra y órdenes (J).
- **Tarjeta selectora en el menú Kuchiyose**: un archivo de cuerpos visible (hasta 6) con borrado, y 2 huecos para elegir qué cuerpos salen.
- **Sandaime Kazekage** como marioneta canon fija: solo sus cuatro firmas Satetsu, aspecto de Kazekage, **890 HP, 50 s**.
- Todas las duraciones de marionetas duplicadas frente a las genéricas del juego base.
- Arreglo extra: el archivo de los Seis Caminos recibe su **botón de borrar** que faltaba (la función existía en vanilla sin interfaz).

**Clones de sombra que lanzan**
- **Todos** los clones de Kage Bunshin (2) y Tajū Kage Bunshin (16) lanzan tus jutsus: Kage Bunshin al 50% de tus stats, Tajū al 20%.
- 1 HP, sin temporizador, un **fondo de chakra cerrado** (sin regeneración — cuando se acaba, el clon pelea a golpes), drenaje del dueño como vanilla.
- Excluidos por diseño: técnicas de clon, invocaciones, modos/transformaciones, resurrecciones, Edo Tensei, Shōten, Izanagi/Izanami, Rinne Tensei. Doro Hōshi y Kisei se quedan clásicos.

**Creador de personaje**
- **Selector jinchūriki**: nace anfitrión de la bestia de tu aldea (bloqueo canon por aldea), sellado y sin control; la tirada de nacimiento del 1% sigue aplicando cuando eliges «None».
- **Elige tu familia**: ambos padres / solo madre / solo padre / huérfano con cuidador (abuela, abuelo, tía, tío), y hasta 3 hermanos (sexo y mayor/menor cada uno).
- **Presets de personaje**: guarda y carga tus decisiones completas de creación (aspecto, clan, aldea, familia, jinchūriki) desde el creador.

**Social**
- **Filtros de Relaciones**: buscador por nombre + chips de aldea (con **Rogue como sección propia**), rango y estado (disponible / en equipo / herido / fuera / en prisión / muerto / jinchūriki), orden por vínculo, nombre o rango.
- **Invita a un amigo a tu organización, cara a cara**: una tabla de probabilidad por vínculo — ≥60: 70% unirse / 1% delatar; 30–59: 50% / 6%; 0–29: 25% / 15%; <0: 5% / 40% — con modificadores de lealtad y renegado, y el techo del 70% y el suelo del 1% siempre reaplicados. Delatar te reporta a su Kage (−15 de reputación de aldea, el vínculo baja, calor solo si ya tenías).

**Eventos (guionados)**
- **Frentes de Aldeas**: cuando tu aldea está en guerra con otra gran aldea, pueden llamarte al frente — 7 + un capitán por bando (capitanes a +12), todos escalados a tu Poder, 1.200 + 45 × Poder ryō por la victoria, entrada de diario incluida.
- **La saga de guerra de Akatsuki**: un mensajero declara la guerra cuando Akatsuki existe y tienes una bestia sellada. Fase 1: el Líder (no puede morir) contra los cinco Kage, contigo a su lado — si caen 2 o más Kage, él desaparece victorioso y la guerra termina, con muertes y sucesiones en el registro. Fase 2: 2–3 dúos de la organización viva. Fase 3: los Seis Caminos atacan tu aldea. Fase 4: la Akatsuki restante + Edo Hashirama y Tobirama contra la Alianza Shinobi (+30.000 ryō, +30 de relaciones con las cinco aldeas).

**Distribución**
- Full: el juego ya parcheado en 3 partes 7z (el límite de 2 GB por archivo de GitHub).
- Lite: el esquema de mando como un solo mod de Mod Manager 2.0 para el juego sin modificar.

## v1.1 — Actualización de contenido «Vanilla+» (v0.635.0 del juego, 2026-12-31)
Marionetas humanas canon y el Sandaime con Satetsu real; clones de sombra casteadores; el ratón virtual para los menús con mando; el Pad Mode Toggle (Auto/Always/Never, wire contextual con K en teclado); el selector jinchūriki en el creador; Frentes de Aldeas; la saga de guerra de Akatsuki. Lite v1.2 (núcleo del toggle) + mods compañeros 60–95.

## v1.0 — Primera release (v0.635.0 del juego, 2026-12-30)
La conversión de mando Striker: el esquema completo, las 3 ruedas de builds, la rueda de modos con etapa de Susanoo, wire kunai, esquiva de guardia y deflect, roll de recuperación, cancelaciones (weave, juggle, slam), el pase de agilidad, el HUD de 3 celdas con iconos de botón, y el mod Lite (ruedas + esquema para el juego sin modificar).
