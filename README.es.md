# Chakra Warriors × Striker (CW-Striker)

> 🌐 [Read in English](README.md) · **Leer en español**

Un **fork no oficial, hecho por un fan**, de [Chakra Warriors](https://github.com/Sokucushindo/Chakra-Warriors) (de **Sokucushindo**) que cambia la sensación de su combate por una inspirada en *Naruto to Boruto: Shinobi Striker*: rápido, vertical, a base de cancelaciones — y pensado **para mando desde el primer día**, con ruedas radiales de jutsus, herramientas y modos.

La **v1.1** lo hace crecer de un rediseño de combate a contenido nuevo: marionetas canon, clones de sombra que lanzan tus jutsus, una saga guionizada de guerra contra Akatsuki, frentes de guerra entre aldeas y la opción de nacer jinchūriki.

Sale en dos sabores: una **versión completa** (el juego entero recompilado, `.exe`) y una **versión Lite** (un mod para el juego original). El mismo esquema de mando, distinta profundidad — [el porqué, más abajo](#por-qué-una-es-un-exe-y-la-otra-un-mod).

![Esquema de mando](esquema-control.png)

## Capturas

<!-- TODO (mantenedor): deja las capturas reales en una carpeta `capturas/` y enlázalas aquí. Juego sugerido: la rueda de jutsus abierta, la rueda de modos con «Apagar» y «Mundo mental», la barrita de la capa con View mantenido, el wire kunai en el aire, un combo a mitad de juggle. -->

*(Muy pronto — aquí irán las capturas del juego.)*

## Versión completa (.exe)

El juego entero, recompilado con la capa Striker dentro de su código.

**La capa de combate (de la v1.0)**

- **Pase de agilidad** — correr, dash, salto, wall-run y dash aéreo más rápidos, con un arco de salto más seco.
- **Esquema Striker** — X golpe ligero, **Y golpe fuerte** (rama launcher; Y + atrás = slam contra el suelo), B herramientas, LT guardia, RT salto de chakra / wire / deflect.
- **Cancelaciones (el «weave»)** — tras conectar un golpe, cancela a guardia o a esquiva de guardia; juggle más flotante y paso de combo más largo.
- **Esquiva de guardia** con flick del stick, **recovery roll** al levantarse, **deflect** con RT en guardia y **sustitución** con LT en hitstun o derribado.
- **Wire kunai** — RT en el aire lanza un kunai girando a la pared y te lleva hasta ella.
- **Tres ruedas de jutsus** (LB / RB / LB+RB) — cada rueda es una de tus builds; el toque lanza el jutsu cargado y mantener abre la rueda (cámara lenta, selección con el stick derecho y con memoria). Además, **rueda de herramientas** (mantener B) y **rueda de modos** (mantener cruceta ↑) donde **Apagar** y **Mundo mental** están siempre que aplican.
- **Capa CW con View mantenido** — interactuar, desenvainar, dōjutsu, posturas de arma y mapa, con su barrita de ayudas en pantalla mientras View está mantenido. El toque de View no hace nada.
- **Mando en todas partes** — menús y diálogos se navegan con la cruceta (la B cierra los diálogos de verdad), el HUD muestra tus 3 jutsus cargados con iconos reales de botón de Xbox y no queda ni un rastro de teclado mientras juegas con mando.

**Nuevo en la v1.1**

- **Marionetas canon** — la marioneta humana se construye desde el registro completo del ninja caído: su aspecto (con piel de madera), su nivel, su clan y sus jutsus de verdad, al **60 % de poder durante 60 s**. El **Sandaime Kazekage** pelea como él mismo: sus cuatro técnicas firma de Satetsu, sus hilos de chakra y su anillo de arena de hierro, con 890 HP. Toda la familia de marionetas dura **el doble** que en el juego base. *(Verificado en vivo, y con el balance ajustado tras la prueba — la primera versión quedó demasiado fuerte.)*
- **Clones de sombra que castean** — **todos** los clones de Kage Bunshin y de Tajū Kage Bunshin lanzan los jutsus de tu build activa: los de Kage Bunshin al 50 % de tus stats y los de Tajū al 20 %, con HP 1 y sin límite de tiempo — se quedan hasta caer, drenando tu chakra mientras tanto. *(Verificado en vivo.)*
- **Un ratón para tu mando** — en el mapa, la pestaña de Bingo, las tiendas y los menús de equipo, el **stick derecho mueve un cursor** y **A hace clic** (X = clic derecho). Un arbitraje foco/cursor hace que la cruceta y el cursor no se peleen nunca más por el mismo botón.
- **Toggle de modo mando** — juega con **teclado y ratón** y el juego vuelve a los **controles y la interfaz vanilla** (barra de 9 ranuras incluida), con un regalo: la **tecla K contextual** (wire kunai en el aire; menú de Jutsus en el suelo). Toma el **mando** y vuelve el esquema Striker completo. El combate y la agilidad Striker se quedan en ambos dispositivos. Ajuste en Ajustes → Controles: **Automático / Siempre / Nunca**.
- **Nacer jinchūriki a elección** — el creador de personaje gana un **selector «JINCHŪRIKI»**, con **bloqueo por aldea** como en el canon: Kurama solo Konoha, Shukaku solo Suna, Matatabi y Gyūki solo Kumo, Isobu y Saiken solo Kiri, Son Gokū y Kokuō solo Iwa, Chōmei solo Taki. La bestia nace sellada **sin control**: el mundo mental se gana como en un sellado real. La tirada aleatoria de nacimiento del juego base (1 %) no se toca. *(Verificado en vivo.)*
- **Frente de aldeas** — cuando tu aldea está en guerra con otra gran aldea, puedes ser llamado al **frente**: batallas **8 contra 8** (7 ninjas + un capitán por bando), con todos los combatientes escalados a **tu Poder** (tropa ±3, capitanes +12), peleando entre ellos desde el primer segundo. Si tu bando gana: **1,200 + 45 × tu Poder** en ryō; si cae y sobrevives, te retiras y el evento se cierra sin bonificación. Se engancha a las guerras reales del juego.
- **La guerra de Akatsuki** — una saga guionizada por fases, como el examen Chūnin, con detonante propio (un mensajero te busca cuando la organización existe en tu mundo y guardas al menos una bestia con cola):
  1. **Declaración de guerra.**
  2. **El líder de Akatsuki contra los cinco Kage**, contigo peleando junto a ellos: si el líder mata a **2 o más Kage**, desaparece vencedor, la guerra termina ahí y las muertes quedan registradas por el propio juego, con sucesión en cada aldea. Si lo vences, **no muere**: desaparece, y la guerra continúa.
  3. **2–3 combates contra dúos** de la organización viva de tu mundo.
  4. **Los Seis Caminos** contra tu aldea.
  5. **Final**: todos los Akatsuki restantes y dos revividos por Edo Tensei (Hashirama y Tobirama) contra la Alianza Ninja.

  *(El Frente de aldeas y la saga de guerra son la novedad de esta versión — construidos y revisados en código; sus primeras partidas completas en vivo están empezando.)*

**Instalación**

1. Descarga el ZIP de la **versión completa** desde la [última Release](../../releases/latest) y descomprímelo donde quieras.
2. Ejecuta `ChakraWarriors.exe`. Sin launcher y sin instalación.
3. **Comparte guardado con el juego original** — haz una copia de tu carpeta de partidas antes si te da cosa.
4. El gestor Mod Menu viene preinstalado junto al .exe (con el mod *Kage Retirement* incluido): los mods se encienden en **Ajustes → Mods**.

## Versión Lite (mod)

Un solo archivo de script para el **juego original, sin modificar** — sin ejecutable nuevo.

**Qué añade**: las tres ruedas de jutsus, la rueda de herramientas, la rueda de modos (con Apagar y Mundo mental), el esquema de mando completo (movimiento analógico, cámara con el stick derecho, sustitución con LT en hitstun, la capa de View con su barrita de ayudas), diálogos amables con el mando (foco + B para cerrar), las duraciones de marionetas al doble, el ratón virtual con arbitraje foco/cursor y un Sandaime Kazekage de reemplazo con su set de Satetsu. La **Lite v1.2** añade el núcleo del toggle de modo mando (la histéresis de dispositivo y el gating, con su fila Automático/Siempre/Nunca en la pestaña Mods). El detalle completo — incluido exactamente qué *no* puede hacer — está en [lite/README.md](lite/README.md).

**Mods compañeros** — el resto del contenido nuevo también llega al juego vanilla como archivos sueltos del Mod Menu, cada uno independiente (se copia en la carpeta `Mods` y se enciende en Ajustes → Mods):

- `60-SandaimeSatetsu.gd` — el Sandaime con sus hilos de chakra y su anillo de arena de hierro dibujados por el propio mod, más la física de marioneta (aléjate más de 30 m y se desploma).
- `70-HitokugutsuCanon.gd` — la marioneta humana canon: copias completas del ninja que mataste, al 60 %, con hilos propios.
- `80-JinchurikiNacimiento.gd` — nacer jinchūriki en una partida nueva, a elección en un diálogo al primer arranque (con bloqueo por aldea y solo bestias libres).
- `85-ClonesCasteadores.gd` — clones de sombra que lanzan tus jutsus. **Experimental.**
- `90-FrenteDeAldeas.gd` — el evento de Frente de aldeas.
- `95-GuerraAkatsuki.gd` — la saga de guerra contra Akatsuki.

> ⚠️ **Nota de honestidad**: toda la línea Lite (la Lite v1.2 y cada compañero) está construida y revisada en código, pero **nunca se ha ejecutado en una partida vanilla limpia**. Si la pruebas, cualquier reporte vale oro. La versión **completa** es la probada en vivo.

**Instalación**

1. Necesitas el juego original **y el gestor Mod Menu** instalado (su `override.cfg` y sus carpetas `ModMenu` y `Mods` junto al .exe del juego).
2. Descarga `50-CWStrikerLite.gd` — y los compañeros que quieras — desde la [última Release](../../releases/latest) y cópialos en esa carpeta **`Mods`**.
3. En el juego: **Ajustes → Mods → enciende «CW Striker Lite»** (y cada compañero). Para quitar uno, apágalo y borra su archivo.

## Por qué una es un .exe y la otra un mod

Por dónde tienen que vivir los cambios. Las ruedas y el esquema de botones solo necesitan *hablar* con el juego — mandarle sus propias acciones, llamar a sus funciones públicas (`begin_cast`, la API de Modes), dibujar una capa por encima — y eso un mod sí puede hacerlo, corriendo sobre el juego original.

El resto vive **dentro del código compilado del jugador**: las constantes de movimiento, las ventanas de cancelación de los combos, la física del juggle, el wire, la rama del golpe fuerte que el juego base había retirado, incluso la carrera ninja sostenida (el juego base comprueba la tecla Shift *física*). Ningún script externo puede reescribir nada de eso — hay que **recompilar el juego con los cambios dentro**, y un juego recompilado es un .exe. Esa es toda la diferencia: **Lite = lo que cabe por encima; completa = lo que tuvo que ir dentro.** Los compañeros quedan en medio: vigilan el juego desde fuera y sustituyen lo que aparece por creaciones propias — por eso alguno va etiquetado como experimental.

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
