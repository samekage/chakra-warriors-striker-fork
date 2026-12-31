# Lite vs the official game — what changes, what doesn't

The **Lite** is CW-Striker as mods for the **unmodified** Chakra Warriors v0.702.0 (community Mod Manager 2.0). This page is the honest split: what the Lite adds over the stock game, what stays exactly as the author made it, and what remains exclusive to the **Full** (the pre-patched build).

## What the Lite adds over the official game

**Controls (the big one)** — the official gamepad layer is switched off (reversibly) and replaced by the Striker scheme:
- X light · Y strong · A jump · B tool (hold = tools wheel) · Start = map
- **3 jutsu wheels of 10 slots** (LB / RB / LB+RB) instead of the official 4-build wheel — your builds, with slow-motion and per-wheel memory, stored per character
- **Modes wheel** with Susanoo stage cycler · **eyes radial** (Open / Mangekyō / Close) · stealth/meditation radial
- **Dialogue gate** (A never jumps in dialogue) · View layer with hint bar · **virtual mouse** for menus · **Pad Mode Toggle** (turn it off and the game is 100% stock again)

**Movement & combat feel**
- **Wire kunai**: tap RT = parkour leap, hold RT in the air = wire, hold on the ground = charged super jump
- **Guard dodge** (stick flick) · **Storm substitution** (LT in hitstun) · tech assist

**Content (companion mods)**
- **Sandaime Kazekage** puppet with his real Satetsu (890 HP) — `60-SandaimeSatetsu`
- **Canon human puppets** with full DNA at 60%/60 s and a dialogue-based selector (F6) — `70-HitokugutsuCanon`
- **Born a jinchūriki** of your village's beast, chosen by dialogue after birth — `80-JinchurikiNacimiento`
- **Casting shadow clones** (experimental) — `85-ClonesCasteadores`
- **Village Fronts** — identical to the Full — `90-FrenteDeAldeas`
- **The Akatsuki War saga** — the full scripted war — `95-GuerraAkatsuki`
- **Choose your family** at birth (dialogue chain) — `96-FamiliaElegible`
- **Look presets** via the Barber (F7) — `97-PresetsApariencia`
- **Relations panel** with search and filters (F12, read-only) — `98-RelacionesFiltros`
- **Organization invitation** with the full probability table (F10) — `99-InvitacionOrganizacion`

## What stays exactly as the official game
- The **combat system**: combo timing, the Balance system, damage, AI — untouched in both Lite and Full.
- Progression, missions, world, story, prices, drop rates — untouched.
- Your saves: the Lite reads and writes the same save format; companion data lives in its own profile keys and files.

## What remains Full-only (and why)
Only two things, both proven impossible for a mod file — they live inside the game's own scripts, with no API a mod can call:
- **The agility pass** (run 13 / ninja run 21 / gravity 40 / jump 17 / wall 16 / air dash 32) — movement constants inside the player script.
- **The 3-cell HUD with button-icon images** — drawn by the game's HUD script. The Lite keeps its own text dock in the wheels and its hint bar instead.

## Small print (approximations in the Lite)
- Puppets: the selector is a dialogue chain (F6) instead of the Full's in-menu card; the puppet archive is the mod's own, so bodies captured in the Lite don't mix with the Full's.
- Creator: jinchūriki and family are chosen by dialogue right after birth instead of inside the creator screen; presets cover your look, applied at the Barber.
- Relations filters live in their own read-only panel (F12) instead of inside the game's Relations screen.
- The invitation is triggered with F10 next to your friend instead of a button in their interaction menu.

Everything else is the same CW-Striker.
