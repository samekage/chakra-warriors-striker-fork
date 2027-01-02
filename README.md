# CW-Striker — for Chakra Warriors v0.707.0

> 🌐 **Read in English** · [Leer en español](README.es.md)

**CW-Striker** rebuilds Chakra Warriors around a Shinobi Striker-style gamepad scheme — and adds the content the base game never had: canon puppets, shadow clones that cast your jutsu, an expanded character creator, and a scripted Akatsuki war. The port to game **v0.707.0** keeps all of it and adds a whole second layer of systems: a rank-aware enemy AI, a full Bunshin system with its own mastery, dual-clan births, an Ironman heir-or-die choice, a Life-mode "Special" selector, Six Paths bodies for the NPC Akatsuki leader, a debug console, and a soft aim assist. The vanilla combat is **100% untouched** — CW-Striker replaces the controller layer and adds content.

**New on 0.707:** one small ZIP applied over your own official game with the Integrated Mod Manager — and everything listed under "The 0.707 systems" below.

![Controls](controls-0707.png)

## Controls — the full scheme

### Gamepad (Xbox-style)

- **3 jutsu wheels of 10 slots** on LB / RB / LB+RB — they **are** your 3 builds (wheel 1 = build 1, 2 = 2, 3 = 3; there is no separate wheel list). Tap a bumper to cast the loaded jutsu, hold to open the wheel. Jutsu Illustrations art appears inside the wheels and the HUD when that mod is installed.
- **X** light attack · **Y** strong attack · **A** jump · **B** tool / hold for the tools wheel · **Start** map.
- **Wire kunai**: tap RT for the parkour leap, **hold RT in the air for the wire**, hold it on the ground for the charged super jump.
- **Storm-style substitution** on LT in hitstun, **guard dodge** on a stick flick, tech assist on a flick while knocked down.
- **Dialogue gate**: with a dialogue open, A only confirms (never jumps) and B closes it.
- **Eyes radial** (hold D-Pad ←): Open / Mangekyō / Close. A plain tap of D-Pad ← draws the sword.
- **Bunshin**: D-Pad → alone casts the equipped clone — tap casts the remembered count, hold opens the count radial (right stick selects).
- **View layer**: View + → = soldier pill · View + ← = salve (ointment).
- **Modes wheel** (hold D-Pad ↑; a quick tap keeps the vanilla mode/grade tap): a **single radial with two rings and no pages, ever** — the inner ring holds the mode **families** (Gates, Sage, Bijū cloaks, Dōjutsu, …) and the outer ring shows the modes of the family you are pointing at. **LT / RT jump between rings**; the stick only picks by angle inside the active ring. Turn off and Mental world live in the wheel too, and the Susanoo stage cycler appears when you can use it. The wheel lists **only the modes the current character actually has available** — 1, 10 or 400, all in the one menu.
- **Ninja run**: click and **hold the left stick pressed in** (as a button) while you move; after ~5 s it shifts into the turbo run. The double forward push is only the short dash.
- **Pad Mode Toggle** (Auto / Always / Never): on keyboard+mouse the game falls back to vanilla controls and UI.

### Keyboard & mouse

- **Z (hold)** — the **Bunshin wheel**: keep Z held and pick the clone type and count with the **mouse** (the pointer's angle selects); release to cast. This is the keyboard twin of the D-Pad → radial.
- **B (hold)** — the **modes wheel**: a quick tap of B keeps its vanilla behaviour (mode/grade); **hold B (~220 ms)** and the same two-ring modes wheel opens, selected with the **mouse** — here the **ring follows the pointer's distance from the centre** (near = families, far = that family's modes). No pages here either.
- **Shift (hold)** — ninja run, same as the pad's stick-click hold.
- The rest of the keyboard scheme follows the game, with the Striker layer's dialogue gate and wheels mirrored as above.

### Debug (optional, off unless you opt in)

- With a file named `cw_debug.flag` placed next to the game executable, a **debug console** opens on **`** (backtick) or **F9** on any screen — and the game world **truly freezes** while it is open (Esc closes). A **CW Debug tab** also appears in Settings. Commands cover status, spawns, time, world events, ranks, tailed beasts, and one test hook per CW-Striker system (see the changelog). Without the flag file, none of this exists.

## The Striker layer (carried from v2.1)

- **Agility pass**: run 13, ninja run 21, gravity 40, jump 17, wall 16, air dash 32.
- **Virtual mouse**: right stick drives a big visible cursor in Map, Bingo book, Shops and Gear.
- HUD: 3-cell loaded-jutsu bar with cooldown sweep, real gamepad button icons on prompts and slots.
- Human puppets keep the original's DNA — look, level, clan and jutsu at 60% power — with a **selector card in the Kuchiyose menu**: choose which 2 bodies come out. The **Sandaime Kazekage** fights with his four real Satetsu signatures (890 HP, 50 s).
- **Character creator**: born a jinchūriki by choice (village-locked the canon way; the 1% birth roll is still there if you leave it to fate), **choose your family** (both parents, mother only, father only, orphan with a caretaker, up to 3 siblings), and **character presets** you can save and reload.
- **Relations, searchable**: name search + filters by village (Rogue gets its own section), rank and state. **Invite a friend to your organization, face to face** — they may join, refuse… or report you to their Kage. Joining caps at 70%, betrayal never drops below 1%.
- **Village Fronts** (8 vs 8, scaled to your Power) and the **Akatsuki War saga**: the Leader vs the Five Kage, duo hunts, the Six Paths at your village, and a final clash with Edo Tensei revivals.

## The 0.707 systems

### Enemy AI — three layers (A + B + C)

- **A — Rank profiles**: every enemy thinks and fights by rank tier (reaction time and skill floor scale from genin to Kage; Akatsuki members sit at the top tiers, their leader and his Paths at the very top).
- **B — In-fight adaptation**: mid- and high-tier enemies read what you repeat within a fight and adjust — no memory is kept between fights.
- **C — Rival memory & fleeing**: named world NPCs remember you across encounters. Outmatched enemies can break and flee at 30% / 20% / 10% health depending on tier, and survivors come back slightly sharper. Boss-type and story-locked fighters (Paths, Edo, beast hosts, Kage, bingo targets, duel and war participants) never flee.

### The Bunshin system

Shadow clones stop being ordinary jutsu and become their own system:

- Its own mastery, **Bunshinjutsu** (0–300), shown on the mastery screen and on the Bunshin card above the slot bar. It grows **only in combat**: +0.05 per clone you create and +0.05 per clone of yours that falls. Casting asks for **Bunshinjutsu only — never Ninjutsu**.
- One clone type **equipped** on the card ("Equipped Bunshin"); cast with Z / D-Pad →, count picked on the radial. Clone techniques **leave the jutsu list** entirely.
- **Kage Bunshin**: numeric radial, up to **10** clones on a **45%** budget. **Taijū Kage Bunshin**: up to **30** clones on an **88%** budget — at Bunshinjutsu 300 a full Taijū cast costs **88% of your maximum chakra**. The elemental/rest family pays its base cost per clone, with a discount of up to −50% as mastery grows. **The number you pick is the number that spawns** — cast and animation agree.
- **The cost model**: you pay **only when the clones are created** — there is no per-second drain. While clones live, that share of your **maximum chakra stays frozen** and your **chakra does not regenerate**. When a clone dies, **its share comes back** to your current chakra and the maximum unfreezes by the same amount, clone by clone — exactly like the series.
- **Recasting only dispels**: press the cast again with clones alive and they are all dismissed (with their chakra returned); new clones can only be created once none are left alive — the vanilla toggle, kept.
- **One lifetime for every clone**: no timers inside the system (the Raiton clone included) — a clone lasts until it is killed or you dismiss the set.
- **Training clones join the system** as their own family: equippable, scalable from the radial, still hostile only to you, still real combat XP — and the training **ends when you drop to 30% health**: all Training clones vanish there.

### Dual Clan

At character creation you may be born of **two clans of your village**. You receive a **random 50% of each clan's abilities — techniques and passives alike** (kekkei-genkai natures roll as single units), rolled **once** and fixed for that character. Dōjutsu stay out of the roll: two dōjutsu clans give you **one eye of each**; a single dōjutsu clan gives both eyes (50%) or one eye (50%). Children of a dual-clan character inherit **one single clan**, at random.

### Ironman (Life mode)

Vanilla 0.707 brought its own Ironman toggle; CW-Striker adds the moment that matters: when an Ironman character dies **with an heir**, a popup asks — **live on as your heir, or die** and end the story (real permadeath: the slot is deleted). No heir, no popup. Losing to your master never triggers it.

### "Special" selector (Life mode)

Three combinable options on the Life screen, set before the life roll:

- **Jinchūriki** — a sealed beast is guaranteed (if the roll already gave you one, it is kept).
- **Rinnegan** — the exact Nagato package: an Amegakure orphan with the founder's own parameters.
- **Hybrid Clan** — dual-clan status from Life mode; the clan pair is drawn **80% from your own village / 20% cross-village**. Combined with Rinnegan, the Rinnegan wins the eyes.

### The Akatsuki leader's Six Paths

The **NPC** Akatsuki leader now builds his own Six Paths, the canon way: he **claims corpses** — the dead host after an extraction, and elite bounties (rank ≥ 3) — **one body per event**, in path order, up to six. Each body keeps the dead ninja's identity as a world record and is embodied with the vanilla path kit, the leader's reflected Rinnegan and **top-tier (tier 4) AI**. The bodies reside in the Akatsuki cave and stand with him in the statue defence and the leader duel. A destroyed body frees its slot for the next claim; a fallen one stays down for 120 s. If the leader is the player, dies, or the organization dissolves, the module stands down.

### Soft aim assist (player only)

No lock-on is added and nothing changes without a locked target — but with one:

- **Taijutsu** gently turns your facing (and with it your step) toward the locked target during the strike, capped at ~240°/s: a defender who sidesteps fast enough still makes you miss, and dodges still dodge.
- **Thrown tools** (kunai, shuriken, senbon, tags…) curve slightly toward the locked target — only when the throw starts within a 25° cone of it, and the target's own dodge still breaks the guidance mid-flight.

Enemies gain nothing from any of this.

## How to install

One route, one small download — on the official game **v0.707.0**:

- **Download:** `CW-Striker-CorePatch-v0.707.0.zip` from the latest release.
- **Needs:** the official game updated to **v0.707.0** and Demon's **Integrated Mod Manager (extended build for 0.707)** installed on it.
- **Steps:** drop the ZIP in `Mods/CorePatchPackages` → open the game → Settings → Mods → Core Script Patches → **Refresh dropped patch ZIPs** → tick the CW-Striker package **and** the trust box (the counter must read "1 selected") → **Build selected core patches for next start** → "Built and verified" → close the game completely and launch the edition from `CorePatches-v707`.
- **Saves:** the Manager edition uses a **separate profile** — your official saves can be copied over by hand (one way only, see the release notes).
- **PadIcons:** included in the package, installed automatically.

## Linux / SteamOS (Proton)

The game and the Mod Manager are Windows builds: on Linux / SteamOS everything runs through **Proton, in the same prefix**. Install the official game first (author's launcher, under Proton), then the Mod Manager into the game folder, drop the ZIP in `Mods/CorePatchPackages` and **Build from the in-game Mods panel**, exactly as on Windows. Launch the edition's `.exe` from the same prefix once the helper has prepared it. Saves live inside the Proton prefix (the `AppData/Roaming` equivalent), so the manual copy tip from the release notes applies there too. **Not tested on Steam Deck yet — reports welcome.**

**Legacy:** the v2.1 downloads remain on the v2.1 release for game **v0.703.0** only, and the v2.0 downloads for **v0.702.0** only — they do not work on 0.707.

## Notes
- All added menus and texts are in **English by default**.
- Back up your saves first.
- An Xbox-style gamepad is strongly recommended.
- Fan project; not affiliated with the original author.
