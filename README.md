# CW-Striker v2.1 — ported to Chakra Warriors v0.703.0

> 🌐 **Read in English** · [Leer en español](README.es.md)

**CW-Striker** rebuilds Chakra Warriors around a Shinobi Striker-style gamepad scheme — and adds the content the base game never had: canon puppets, shadow clones that cast your jutsu, an expanded character creator, and a scripted Akatsuki war. The port to game **v0.703.0** keeps all of it, rebuilt on the author's new version. The vanilla combat is **100% untouched** — CW-Striker replaces the controller layer and adds content.

**New in v2.1:** the install is now **one small ZIP (~742 KB)** applied over your own official game — no more multi-GB downloads. And the **modes wheel** now lists **every mode your character actually has available**, with no cap: it changes from character to character.

![Controls](controls-0702.png)

## The Striker pad scheme
- **3 jutsu wheels of 10 slots** on LB / RB / LB+RB — your 3 builds, with Jutsu Illustrations art inside the wheels and the HUD (if that mod is installed).
- **Wire kunai**: tap RT for the parkour leap, **hold RT in the air for the wire**, hold it on the ground for the charged super jump.
- **Storm-style substitution** on LT in hitstun, **guard dodge** on a stick flick, a dialogue gate (A confirms, never jumps; B closes), a 3-state eye radial (Open / Mangekyō / Close), gamepad button icons everywhere, and an agility pass (run 13, ninja run 21, gravity 40, jump 17, wall 16, air dash 32).
- **Modes wheel** (hold D-Pad ↑): **all** the modes the current character has available — plus Turn off, Mental world and a Susanoo stage cycler.

## Puppets & clones, canon
- Human puppets keep the original's DNA — look, level, clan and jutsu at 60% power — with a **selector card in the Kuchiyose menu**: choose which 2 bodies come out.
- The **Sandaime Kazekage** fights with his four real Satetsu signatures (890 HP, 50 s).
- **Every** Kage Bunshin / Tajū clone casts your jutsu (50% / 20% stats, 1 HP, a closed chakra pool — when it runs dry, they brawl).

## A bigger character creator
- **Born a jinchūriki — your choice**, village-locked the canon way, sealed without control (the 1% birth roll is still there if you leave it to fate).
- **Choose your family**: both parents, mother only, father only, orphan with a caretaker, up to 3 siblings.
- **Character presets**: save your creation choices and reload them on a new run.

## Social
- **Relations, searchable**: name search + filters by village (Rogue gets its own section), rank and state.
- **Invite a friend to your organization, face to face** — they may join, refuse… or report you to their Kage. Joining caps at 70%, betrayal never drops below 1%.

## Events
- **Village Fronts**: when your village is at war, get called to an 8 vs 8 front scaled to your Power.
- **The Akatsuki War saga**: the Leader vs the Five Kage (if two Kage fall, he wins and vanishes), duo hunts, the Six Paths at your village, and a final clash with Edo Tensei revivals against the Shinobi Alliance.

## How to install

One route, one small download — on the official game **v0.703.0**:

- **Download:** `CW-Striker-CorePatch-v0.703.0.zip` (~742 KB) from the latest release.
- **Needs:** the official game updated to **v0.703.0** and the **Integrated Mod Manager v2.1 "OpenCreator"** installed on it.
- **Steps:** drop the ZIP in `Mods/CorePatchPackages` → Settings → Mods → Core Script Patches → tick CW-Striker + the trust box → **Build** → close the game and launch with `CorePatches-v703/Launch Core Patches.cmd`.
- **Saves:** the Manager edition uses a **separate profile** — your official saves can be copied over by hand (one way only, see the release notes).
- **PadIcons:** included in the package, installed automatically.

## Linux / SteamOS (Proton)

The game and the Mod Manager are Windows builds: on Linux / SteamOS everything runs through **Proton, in the same prefix**. Install the official game first (author's launcher, under Proton), then the Mod Manager into the game folder, drop the ZIP in `Mods/CorePatchPackages` and **Build from the in-game Mods panel**, exactly as on Windows. The `.cmd` doesn't run on Linux — to launch the edition, add `CorePatches-v703/Launch Core Patches.exe` as a **non-Steam game** with Proton, or launch the edition's `.exe` from the same prefix once the helper has prepared it. Saves live inside the Proton prefix (the `AppData/Roaming` equivalent), so the manual copy tip from the release notes applies there too. **Not tested on Steam Deck yet — reports welcome.**

**Legacy:** the v2.0 downloads (the pre-patched Full in 7z parts, and the Lite mod line) remain on the v2.0 release for game **v0.702.0** only — they do not work on 0.703.

## Notes
- All added menus and texts are in **English by default**.
- Back up your saves first.
- An Xbox-style gamepad is strongly recommended.
- Fan project; not affiliated with the original author.
