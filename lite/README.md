# CW Striker Lite — README / LÉEME

**Un solo archivo bilingüe** (español primero, English below): es corto y así las dos versiones no se desfasan.
**One bilingual file** (Spanish first, English below): it is short, and this way the two versions cannot drift apart.

---

## Español

### Qué es

La versión **Lite** de CW-Striker en formato **mod** para el gestor de mods (Mod Menu) de Chakra Warriors. No toca ningún archivo del juego: es un único script (`50-CWStrikerLite.gd`) que se coloca en la carpeta `Mods` y se enciende desde Ajustes → Mods.

Trae lo que un mod externo sí puede hacer: **las ruedas** y **el esquema de mando completo**, hablando con el juego a través de sus propias acciones y funciones públicas.

### Requisitos

- Chakra Warriors (el juego original, sin modificar).
- El **gestor de mods (Mod Menu)** instalado: su `override.cfg` junto al .exe del juego y sus carpetas `ModMenu` y `Mods`.

### Instalación

1. Copia `50-CWStrikerLite.gd` en la carpeta **`Mods`** que está junto al ejecutable del juego (la misma donde van los demás mods).
2. Abre el juego → **Ajustes → Mods** → enciende **«CW Striker Lite»**.
3. A jugar. Para quitarla: apágala en ese mismo menú y, si quieres, borra el archivo. Al desactivarse, el mod retira todo lo que añadió (eventos de mando en los menús y la zona muerta del stick vuelven a su valor original).

### Qué incluye

- **Rueda de jutsus ×3** — Mantener **LB** / **RB** / **LB+RB** abre la rueda de esa build (cada rueda ES una build: sus jutsus asignados y aprendidos). Apunta con el stick derecho — la marca se queda aunque el stick vuelva al centro — y suelta para lanzar; lo lanzado queda **cargado** en ese botón, y un **toque** del botón lo vuelve a lanzar. Con la rueda abierta el juego va a cámara lenta (0.25) y la cámara se congela. El cargado de cada rueda se guarda en `user://striker_wheels.json`, el mismo archivo que usa la versión completa.
- **Rueda de herramientas** — Mantener **B**; soltar solo selecciona la herramienta (el toque de B la lanza).
- **Rueda de modos** — Mantener **cruceta ↑**: tus modos, con **«Apagar modo»** y **«Mundo mental»** siempre presentes cuando aplican (su hueco está reservado; si eliges Mundo mental con un modo activo, primero lo apaga y luego entra). También la etapa del Susanoo, si lo tienes. El toque de ↑ sigue siendo el toque de modos de siempre.
- **Esquema de mando completo** (ver la imagen del esquema del repositorio): stick izquierdo para moverse (analógico), stick derecho para la cámara (con la sensibilidad de tus ajustes), A saltar, X ataque, LT guardia, RT salto de chakra (mantener y soltar; en el aire, el salto aéreo del juego), clic del stick derecho para fijar objetivo, clic del stick izquierdo para el dash (aéreo, de pared o hacia el objetivo fijado), cruceta ←/→ poción y píldora, cruceta ↓ toque = Lay Low y mantener = cargar chakra, botón de las tres rayitas = menú ninja.
- **Sustitución con LT**: si te están pegando (hitstun), estás derribado, aturdido o atado, LT manda la sustitución del propio juego (Kawarimi / Kai / Nawanuke, según el estado y con sus costes) en vez de la guardia.
- **Capa CW con View mantenido**: cruceta ↓ interactuar, ← desenvainar/envainar, → dōjutsu (mantenerlo es el Susanoo del juego base), clic del stick izquierdo posturas de arma, tres rayitas mapa — con una **barrita de ayudas** en pantalla mientras View está mantenido. El toque de View no hace nada.
- **Diálogos con mando**: la primera opción recibe el foco (cruceta para moverte, A para elegir) y **B cierra el diálogo** de verdad. También completa los botones de mando en los menús (`ui_accept`/`ui_cancel`/cruceta): solo eventos de botón — el stick analógico sigue fuera de los menús, como lo dejó el autor del juego a propósito (anti-drift).

### Qué NO incluye (y por qué)

Todo esto vive **dentro** del código compilado del jugador y un mod externo no puede reescribirlo; es la diferencia con la versión completa:

- **Pase de agilidad** (velocidades, gravedad, salto): son constantes de `player.gd`.
- **Golpe fuerte con Y** (la rama «up»/launcher y el slam con Y+atrás): el juego base retiró esa rama; reactivarla exige editar `player_combat.gd`. En la Lite, **Y no tiene función**.
- **Cancelaciones tras el impacto** (ataque → guardia/esquiva, el «weave»), **juggle más flotante** y **lunge ×1.3** de la cadena.
- **Esquiva de guardia** con flick del stick y **recovery roll** al levantarse.
- **Wire kunai** (RT en el aire): en la Lite, RT en el aire hace el salto aéreo normal del juego.
- **Deflect** con RT en guardia (el juego base ya trae su bloqueo perfecto).
- **Carrera ninja sostenida desde el mando**: el juego base exige la tecla Shift *física* para correr (`Keys.held`), y él mismo suelta la acción si no la detecta; ningún mod puede simular una tecla física. El clic del stick izquierdo sí da el dash aéreo, el de pared y el dash de chakra hacia el objetivo fijado, que van por evento.
- **El HUD de la completa** (barra de 3 jutsus cargados, iconos de botón en los avisos, cero rastros de teclado) y el **foco inicial en el menú principal, la pausa y las pestañas ninja**: eso es código de `hud.gd`/`menus.gd`. La barra de ranuras del juego base se queda como está.

### Notas

- **Guardados**: la Lite no toca tus partidas; comparte guardado con el juego original, como cualquier mod. El único archivo que escribe es el de los jutsus cargados de las ruedas (el mismo de la versión completa, así que ambas recuerdan lo mismo).
- Si el juego no arranca tras poner un mod, saca el archivo de la carpeta `Mods` (instrucción del propio gestor).
- Solo usa el primer mando conectado.

---

## English

### What it is

The **Lite** version of CW-Striker as a **mod** for the Chakra Warriors mod manager (Mod Menu). It touches no game files: it is a single script (`50-CWStrikerLite.gd`) that goes into the `Mods` folder and is switched on from Settings → Mods.

It brings what an external mod genuinely can do: **the wheels** and **the full controller layout**, talking to the game through its own actions and public functions.

### Requirements

- Chakra Warriors (the original, unmodified game).
- The **mod manager (Mod Menu)** installed: its `override.cfg` next to the game's .exe, plus its `ModMenu` and `Mods` folders.

### Install

1. Copy `50-CWStrikerLite.gd` into the **`Mods`** folder next to the game executable (the same folder every other mod uses).
2. Open the game → **Settings → Mods** → turn on **"CW Striker Lite"**.
3. Play. To remove it: switch it off in that same menu and delete the file if you like. On disable, the mod removes everything it added (menu gamepad events and the stick deadzone go back to their original values).

### What's included

- **Jutsu wheels ×3** — Hold **LB** / **RB** / **LB+RB** to open that build's wheel (each wheel IS a build: its assigned, learned jutsu). Aim with the right stick — the highlight stays even if the stick returns to center — and release to cast; whatever you cast becomes that button's **loaded** jutsu, and a **tap** of the button casts it again. While a wheel is open the game runs in slow motion (0.25) and the camera freezes. Each wheel's loaded jutsu is saved to `user://striker_wheels.json`, the same file the Full version uses.
- **Tool wheel** — Hold **B**; releasing only selects the tool (a tap of B throws it).
- **Modes wheel** — Hold **D-pad ↑**: your modes, with **"Turn off mode"** and **"Mindscape"** always present when they apply (their slots are reserved; picking Mindscape with a mode on turns it off first, then enters). Also the Susanoo stage, if you have one. A tap of ↑ is still the usual mode tap.
- **Full controller layout** (see the scheme image in the repository): left stick to move (analog), right stick for the camera (using your settings' sensitivity), A jump, X attack, LT guard, RT chakra jump (hold & release; mid-air it is the game's air leap), right stick click to lock on, left stick click for dash (air dash, wall dodge, or chakra dash to the locked target), D-pad ←/→ potion and pill, D-pad ↓ tap = Lay Low and hold = charge chakra, the three-lines button = ninja menu.
- **Substitution on LT**: while you are in hitstun, knocked down, stunned or bound, LT sends the game's own substitution action (Kawarimi / Kai / Nawanuke, depending on state, with its normal costs) instead of guard.
- **CW layer on held View**: D-pad ↓ interact, ← draw/sheathe, → dōjutsu (holding it is the base game's Susanoo), left stick click weapon stances, three-lines button map — with an on-screen **hint bar** while View is held. Tapping View does nothing.
- **Gamepad dialogs**: the first option gets focus (D-pad to move, A to choose) and **B actually closes the dialog**. It also completes the menus' gamepad buttons (`ui_accept`/`ui_cancel`/D-pad): button events only — the analog stick stays out of menus, as the game's author deliberately left it (anti-drift).

### What's NOT included (and why)

All of this lives **inside** the player's compiled code, and an external mod cannot rewrite it; that is the difference with the Full version:

- **Agility pass** (speeds, gravity, jump): they are constants in `player.gd`.
- **Heavy attack on Y** (the "up"/launcher branch and the Y+back slam): the base game retired that branch; bringing it back means editing `player_combat.gd`. In Lite, **Y does nothing**.
- **Post-impact cancels** (attack → guard/dodge, the "weave"), the **floatier juggle** and the chain's **×1.3 lunge**.
- **Guard dodge** on a stick flick, and the **recovery roll** when getting up.
- **Wire kunai** (RT mid-air): in Lite, mid-air RT is the game's normal air leap.
- **Deflect** on RT while guarding (the base game already has its own perfect block).
- **Sustained ninja run from the gamepad**: the base game requires the *physical* Shift key to run (`Keys.held`), and it force-releases the action if it can't see it; no mod can fake a physical key. The left stick click does give you the air dash, the wall dodge and the chakra dash to a locked target, which are event-driven.
- **The Full version's HUD** (3-loaded-jutsu bar, real button icons in prompts, zero keyboard traces) and **initial focus in the main menu, pause and ninja tabs**: that is `hud.gd`/`menus.gd` code. The base game's slot bar stays as it is.

### Notes

- **Saves**: Lite never touches your saves; it shares them with the original game, like any mod. The only file it writes is the wheels' loaded-jutsu file (the same one the Full version uses, so both remember the same thing).
- If the game fails to start after adding a mod, move the file out of the `Mods` folder (the manager's own instruction).
- Only the first connected gamepad is used.
