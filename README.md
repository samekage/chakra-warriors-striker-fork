# Chakra Warriors × Striker (CW-Striker)

> 🌐 **Read in English** · [Leer en español](README.es.md)

An **unofficial fan fork** of [Chakra Warriors](https://github.com/Sokucushindo/Chakra-Warriors) (by **Sokucushindo**) that swaps its combat feel for one inspired by *Naruto to Boruto: Shinobi Striker*: fast, vertical, cancel-driven — and designed **gamepad-first**, with radial wheels for jutsu, tools and modes.

It comes in two flavors: a **Full version** (a complete game build, `.exe`) and a **Lite version** (a mod for the original game). Same controller scheme, different depth — [why, below](#why-is-one-an-exe-and-the-other-a-mod).

![Controller scheme](scheme-controller.png)

## Screenshots

<!-- TODO (maintainer): drop real captures into a `capturas/` folder and link them here. Suggested set: jutsu wheel open, modes wheel with "Turn off" and "Mindscape", the View layer hint bar, the wire kunai mid-air, a combo mid-juggle. -->

*(Coming soon — gameplay captures will go here.)*

## Full version (.exe)

The whole game, rebuilt with the Striker layer inside its code.

**What it adds**

- **Agility pass** — faster run, dash, jump, wall-run and air dash, with a snappier jump arc.
- **Striker layout** — X light attack, **Y heavy attack** (launcher branch; Y + back = ground slam), B tools, LT guard, RT chakra jump / wire / deflect.
- **Cancels (the "weave")** — after a hit connects, cancel into guard or a guard-dodge; floatier juggle, longer combo lunge.
- **Guard dodge** on a stick flick, **recovery roll** when knocked down, **deflect** on RT while guarding, **Substitution** on LT while in hitstun or knocked down.
- **Wire kunai** — RT mid-air throws a spinning kunai to a wall and zips you to it.
- **Three jutsu wheels** (LB / RB / LB+RB) — each wheel is one of your builds; tap casts the loaded jutsu, hold opens the wheel (slow motion, right-stick aim with memory). Plus a **tool wheel** (hold B) and a **modes wheel** (hold D-pad ↑) where **Turn off** and **Mindscape** are always available when they apply.
- **CW layer on held View** — interact, draw/sheathe, dōjutsu, weapon stances and map, with an on-screen hint bar while View is held. Tapping View does nothing.
- **Gamepad everywhere** — menus and dialogs navigate with the D-pad (B really closes dialogs), the HUD shows your 3 loaded jutsu with real Xbox button icons, and no keyboard hints remain while you play on a pad.

**Install**

1. Download the **Full** ZIP from the [latest Release](../../releases/latest) and unzip it wherever you like.
2. Run `ChakraWarriors.exe`. No launcher, no install.
3. It **shares saves with the original game** — back up your save folder first if that worries you.
4. The Mod Menu manager comes pre-installed next to the .exe (with the *Kage Retirement* mod included): enable mods in **Settings → Mods**.

## Lite version (mod)

One script file for the **original, unmodified game** — no new executable.

**What it adds**: the three jutsu wheels, the tool wheel, the modes wheel (Turn off and Mindscape included), the full controller layout (analog movement, right-stick camera, LT substitution in hitstun, the View layer with its hint bar) and gamepad-friendly dialogs (focus + B to close). Full detail — including exactly what it *can't* do — in [lite/README.md](lite/README.md).

**Install**

1. You need the original game **and the Mod Menu manager** installed (its `override.cfg`, `ModMenu` and `Mods` folders next to the game's .exe).
2. Download `50-CWStrikerLite.gd` from the [latest Release](../../releases/latest) and copy it into that **`Mods`** folder.
3. In the game: **Settings → Mods → turn on "CW Striker Lite"**. To remove it, turn it off and delete the file.

## Why is one an .exe and the other a mod?

Because of where the changes have to live. The wheels and the button layout only need to *talk* to the game — send it its own actions, call its public functions (`begin_cast`, the Modes API), draw an overlay — so a mod can do them, running on top of the original game.

The rest is **inside the player's compiled code**: movement constants, combo cancel windows, the juggle physics, the wire, the heavy-attack branch the base game had retired, even the sustained ninja run (the base game checks for a *physical* Shift key). No external script can rewrite any of that — the game has to be **rebuilt with the changes inside**, and a rebuilt game is an .exe. That's the whole difference: **Lite = what fits on top; Full = what had to go inside.**

## Saves

Both versions share the original game's save folder and are save-compatible with it. The only extra file either writes is the wheels' loaded-jutsu memory (`striker_wheels.json`), shared by both. **Back up before you try either** — this is a fan build, not an official release.

## Requirements

- Windows PC.
- An Xbox-style gamepad (the scheme is built around it; keyboard/mouse still work in the Full version, and are untouched by Lite).

## Credits

- **Chakra Warriors** — game, world and systems by **Sokucushindo** and contributors. This fork exists because the game is open source; all credit for the game itself is theirs.
- **Button icons** — Kenney Input Prompts (CC0).
- **Mod Menu** and the **Kage Retirement** mod — by their respective community authors; included with the Full build for convenience.
- CW-Striker's combat layer, wheels and layout — built with help from Claude (Muse).

*Unofficial, non-profit fan work. Not affiliated with Sokucushindo, Bandai Namco or the Naruto IP holders.*
