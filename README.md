# Chakra Warriors × Striker (CW-Striker)

> 🌐 **Read in English** · [Leer en español](README.es.md)

An **unofficial fan fork** of [Chakra Warriors](https://github.com/Sokucushindo/Chakra-Warriors) (by **Sokucushindo**) that swaps its combat feel for one inspired by *Naruto to Boruto: Shinobi Striker*: fast, vertical, cancel-driven — and designed **gamepad-first**, with radial wheels for jutsu, tools and modes.

**v1.1** grows it from a combat overhaul into new content: canon puppets, shadow clones that cast your jutsu, a scripted Akatsuki war saga, village war fronts, and the option to be born a jinchūriki.

It comes in two flavors: a **Full version** (a complete game build, `.exe`) and a **Lite version** (a mod for the original game). Same controller scheme, different depth — [why, below](#why-is-one-an-exe-and-the-other-a-mod).

![Controller scheme](scheme-controller.png)

## Screenshots

<!-- TODO (maintainer): drop real captures into a `capturas/` folder and link them here. Suggested set: jutsu wheel open, modes wheel with "Turn off" and "Mindscape", the View layer hint bar, the wire kunai mid-air, a combo mid-juggle. -->

*(Coming soon — gameplay captures will go here.)*

## Full version (.exe)

The whole game, rebuilt with the Striker layer inside its code.

**The combat layer (from v1.0)**

- **Agility pass** — faster run, dash, jump, wall-run and air dash, with a snappier jump arc.
- **Striker layout** — X light attack, **Y heavy attack** (launcher branch; Y + back = ground slam), B tools, LT guard, RT chakra jump / wire / deflect.
- **Cancels (the "weave")** — after a hit connects, cancel into guard or a guard-dodge; floatier juggle, longer combo lunge.
- **Guard dodge** on a stick flick, **recovery roll** when knocked down, **deflect** on RT while guarding, **Substitution** on LT while in hitstun or knocked down.
- **Wire kunai** — RT mid-air throws a spinning kunai to a wall and zips you to it.
- **Three jutsu wheels** (LB / RB / LB+RB) — each wheel is one of your builds; tap casts the loaded jutsu, hold opens the wheel (slow motion, right-stick aim with memory). Plus a **tool wheel** (hold B) and a **modes wheel** (hold D-pad ↑) where **Turn off** and **Mindscape** are always available when they apply.
- **CW layer on held View** — interact, draw/sheathe, dōjutsu, weapon stances and map, with an on-screen hint bar while View is held. Tapping View does nothing.
- **Gamepad everywhere** — menus and dialogs navigate with the D-pad (B really closes dialogs), the HUD shows your 3 loaded jutsu with real Xbox button icons, and no keyboard hints remain while you play on a pad.

**New in v1.1**

- **Canon puppets** — human puppets are built from the fallen ninja's full record: their look (wooden skin), level, clan and real jutsu, at **60% power for 60 s**. The **Sandaime Kazekage** fights as himself: his four signature Satetsu techniques, his chakra strings and his iron-sand ring, at 890 HP. Every puppet in the family lasts **twice as long** as in the base game. *(Verified in live play, and rebalanced after it — the first tuning was too strong.)*
- **Shadow clones that cast** — **every** clone from Kage Bunshin and Tajū Kage Bunshin casts the jutsu from your active build: Kage Bunshin clones at 50% of your stats, Tajū clones at 20%, still 1 HP and no timer — they stay until they fall, draining your chakra as they go. *(Verified in live play.)*
- **A mouse for your gamepad** — in the Map, the Bingo book, Shops and the Gear screens, the **right stick moves a cursor** and **A clicks** (X = right click). A focus/cursor arbitration means the D-pad and the cursor never fight over the same button again.
- **Pad Mode Toggle** — play on keyboard + mouse and the game falls back to **vanilla controls and UI** (9-slot bar included), with one gift: a contextual **K key** (wire kunai mid-air, Jutsu menu on the ground). Pick up the gamepad and the full Striker scheme takes over. The Striker combat and agility stay on in both. Setting in Settings → Controls: **Automatic / Always / Never**.
- **Born a jinchūriki — your choice** — the character creator gains a **JINCHŪRIKI selector**, village-locked the canon way: Kurama only for Konoha, Shukaku only for Suna, Matatabi and Gyūki for Kumo, Isobu and Saiken for Kiri, Son Gokū and Kokuō for Iwa, Chōmei for Taki. You are born sealed **without control** — the mental world still has to be earned. The base game's 1% birth roll is untouched. *(Verified in live play.)*
- **Village Fronts** — when your village is at war with another great village, you can be called to the **front**: **8 vs 8** battles (7 ninja + a captain per side), every fighter scaled to **your Power** (troops ±3, captains +12), fighting each other from the first second. Win and you earn **1,200 + 45 × your Power** in ryō; if your side falls and you survive, retreat and the event closes with no bonus. It hooks into the game's real war system.
- **The Akatsuki War** — a scripted saga in phases, like the Chūnin Exams, with its own trigger (a messenger finds you once the organization exists in your world and you hold at least one tailed beast):
  1. **Declaration of war.**
  2. **The Leader vs the Five Kage**, with you fighting alongside them. If he kills **2 or more Kage**, he vanishes victorious, the war ends there, and their deaths stay on the record — each village chooses a successor. Beat him and he does **not** die: he disappears, and the war goes on.
  3. **2–3 battles against Akatsuki duos** drawn from the living organization in your world.
  4. **The Six Paths** come for your village.
  5. **The final clash**: every remaining Akatsuki member plus two Edo Tensei revivals (Hashirama and Tobirama) against the Shinobi Alliance.

  *(The Village Fronts and the Akatsuki War are brand new in this version — built and code-reviewed; their first full live playthroughs are just starting.)*

**Install**

1. Download the **Full** ZIP from the [latest Release](../../releases/latest) and unzip it wherever you like.
2. Run `ChakraWarriors.exe`. No launcher, no install.
3. It **shares saves with the original game** — back up your save folder first if that worries you.
4. The Mod Menu manager comes pre-installed next to the .exe (with the *Kage Retirement* mod included): enable mods in **Settings → Mods**.

## Lite version (mod)

One script file for the **original, unmodified game** — no new executable.

**What it adds**: the three jutsu wheels, the tool wheel, the modes wheel (Turn off and Mindscape included), the full controller layout (analog movement, right-stick camera, LT substitution in hitstun, the View layer with its hint bar), gamepad-friendly dialogs (focus + B to close), doubled puppet durations, the virtual mouse with focus/cursor arbitration, and a replacement Sandaime Kazekage with his Satetsu set. **Lite v1.2** adds the core of the Pad Mode Toggle (the device hysteresis and gating, with its Auto/Always/Never row in the Mods tab). Full detail — including exactly what it *can't* do — in [lite/README.md](lite/README.md).

**Companion mods** — the rest of the new content also reaches the vanilla game as standalone Mod Menu files, each one independent (copy into the `Mods` folder, enable in Settings → Mods):

- `60-SandaimeSatetsu.gd` — the Sandaime with his own mod-drawn chakra strings and iron-sand ring, plus puppet physics (stray beyond 30 m and he collapses).
- `70-HitokugutsuCanon.gd` — canon human puppets: full copies of the ninja you killed, at 60%, with the mod's own strings.
- `80-JinchurikiNacimiento.gd` — be born a jinchūriki on a new save, chosen in a dialog on first launch (village-locked, free beasts only).
- `85-ClonesCasteadores.gd` — shadow clones that cast your jutsu. **Experimental.**
- `90-FrenteDeAldeas.gd` — the Village Fronts event.
- `95-GuerraAkatsuki.gd` — the Akatsuki War saga.

> ⚠️ **Honest note:** the whole Lite line (Lite v1.2 and every companion) is built and code-reviewed but has **never been run on a clean vanilla save yet**. If you try it, reports are gold. The **Full** version is the live-tested one.

**Install**

1. You need the original game **and the Mod Menu manager** installed (its `override.cfg`, `ModMenu` and `Mods` folders next to the game's .exe).
2. Download `50-CWStrikerLite.gd` — and any companions you want — from the [latest Release](../../releases/latest) and copy them into that **`Mods`** folder.
3. In the game: **Settings → Mods → turn on "CW Striker Lite"** (and each companion). To remove one, turn it off and delete its file.

## Why is one an .exe and the other a mod?

Because of where the changes have to live. The wheels and the button layout only need to *talk* to the game — send it its own actions, call its public functions (`begin_cast`, the Modes API), draw an overlay — so a mod can do them, running on top of the original game.

The rest is **inside the player's compiled code**: movement constants, combo cancel windows, the juggle physics, the wire, the heavy-attack branch the base game had retired, even the sustained ninja run (the base game checks for a *physical* Shift key). No external script can rewrite any of that — the game has to be **rebuilt with the changes inside**, and a rebuilt game is an .exe. That's the whole difference: **Lite = what fits on top; Full = what had to go inside.** The companions sit in between: they watch the game from outside and swap in their own creations, which is why a few of them are labeled experimental.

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
