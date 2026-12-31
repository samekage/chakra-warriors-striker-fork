# Changelog

## v2.1 — Port to game v0.703.0, new distribution (2026-12-31)

The whole fork, rebuilt on the author's **v0.703.0**. All 16 replaced scripts were re-merged against the new version and verified live (the B2 test install). The vanilla combat stays untouched, exactly as in v2.0. What changes is how you get it:

### Distribution — completely new
- **One small ZIP (~742 KB), one route.** `CW-Striker-CorePatch-v0.703.0.zip` is a CorePatch package for Demon's **Integrated Mod Manager v2.1 "OpenCreator"**: drop it in `Mods/CorePatchPackages`, tick it (with the trust box), Build, and launch with `CorePatches-v703/Launch Core Patches.cmd`. No approval or registration step. The 19 **PadIcons** ship inside the package as declared assets and install automatically next to the edition's .exe.
- **Saves:** the Manager edition runs on a **separate save profile** (your official saves can be copied over by hand, one way only — see the release notes).
- The v2.0 downloads (Full in 3 × 7z parts, Lite) remain on the v2.0 release for game v0.702.0; they do not work on 0.703.

### Fix
- **Modes wheel:** the wheel (hold D-Pad ↑) now lists **every mode available to the current character** — the old list was silently capped and could hide modes you owned. The contents now change per character, matching exactly what that character can use. Turn off, Mental world and the Susanoo stage cycler are still there.

### Carried over from v2.0 (unchanged content)
The full Striker pad scheme (3 wheels of 10, wire kunai, Storm substitution, guard dodge, dialogue gate, eyes radial, agility pass), canon puppets with the Kuchiyose selector card, the Sandaime Kazekage, casting shadow clones, the jinchūriki selector, family choice and character presets in the creator, Relations filters, organization invitations, Village Fronts and the Akatsuki War saga. All added menus and texts are in English by default.

## v2.0 — Port to game v0.702.0 (2026-12-31)

The whole fork, rebuilt on the author's new version. The vanilla 0.702 combat (combo timing, Balance) is untouched — CW-Striker replaces the controller layer and adds content. Saves from 0.635 load unchanged. All added menus and texts are in English by default.

### Complete list of what CW-Striker adds

**Controls (the Striker scheme, replacing the official gamepad layer)**
- Full Xbox-style mapping: X light attack, Y strong attack (the game's own heavy branch), A jump, B tool / hold for the tools wheel, Start = map.
- **3 jutsu wheels of 10 slots** (LB, RB, LB+RB) — they ARE your 3 builds; tap a bumper to cast the loaded jutsu, hold to open the wheel; slow-motion 0.25 while a wheel is open; selection memory per wheel.
- Wheels are stored **per character** (in the save), never shared between characters.
- **Modes wheel** (hold D-Pad ↑): every mode you own, plus Turn off, Mental world and a Susanoo stage cycler.
- **Eyes radial** (hold D-Pad ←): Open eyes / Mangekyō / Close — no more tap-cycling.
- **Stealth / Meditation radial** (hold D-Pad ↓); tap ↓ = interact. D-Pad ← tap = salve, → = pill.
- **Dialogue gate**: with a dialogue open, A only confirms (never jumps) and B closes the dialogue.
- **View layer** (hold View): draw sword, stances, map — with an on-screen hint bar above the HUD.
- **Virtual mouse**: right stick drives a big visible cursor in Map, Bingo book, Shops and Gear; A = click, X = right click; focus and cursor hand over to each other cleanly.
- **Pad Mode Toggle**: Auto / Always / Never — on keyboard+mouse the game falls back to vanilla controls and UI.
- HUD: 3-cell loaded-jutsu bar with cooldown sweep, gamepad button icons (real images) on prompts and slots, and **Jutsu Illustrations art inside the wheels and the HUD cells** when that community mod is installed.

**Movement & combat feel (the combat system itself stays vanilla)**
- Agility pass: run 13, ninja run 21, gravity 40, jump 17, wall run 16, air dash 32.
- **Wire kunai**: tap RT = parkour leap to the marked point; **hold RT in the air = wire kunai** (13-ray anchor fan, 42 m/s zip, 50 m range); hold RT on the ground = charged super jump.
- **Guard dodge**: flick the stick while guarding for a ground dash (shared evade economy with the vanilla air/wall evades).
- **Storm-style substitution**: press LT while in hitstun to substitute (re-fires the game's own substitution, with its Balance lockout).
- Tech assist: flick while knocked down to feed the vanilla ukemi window.

**Puppets (canon)**
- Human puppets capture the **full record** of the fallen (look, level, clan, eyes, jutsu), not just a name: they fight as complete enemies at **60% power for 60 s**, mortal, with chakra threads and orders (J).
- **Selector card in the Kuchiyose menu**: a visible body archive (up to 6) with delete, and 2 slots to choose which bodies come out.
- **Sandaime Kazekage** as a fixed canon puppet: his four Satetsu signatures only, Kazekage look, **890 HP, 50 s**.
- All puppet durations doubled vs the base game's generics.
- Bonus fix: the Six Paths archive gets its missing **delete button** (the function existed in vanilla with no UI).

**Shadow clones that cast**
- **Every** Kage Bunshin (2) and Tajū Kage Bunshin (16) clone casts your jutsu: Kage Bunshin at 50% of your stats, Tajū at 20%.
- 1 HP, no timer, a **closed chakra pool** (no regeneration — when it runs out, the clone brawls), owner drain as vanilla.
- Excluded by design: clone techniques, summons, modes/transformations, revivals, Edo Tensei, Shōten, Izanagi/Izanami, Rinne Tensei. Doro Hōshi and Kisei stay classic.

**Character creator**
- **Jinchūriki selector**: be born the host of your village's beast (canon village lock), sealed and without control; the 1% birth roll still applies when you choose "None".
- **Choose your family**: both parents / mother only / father only / orphan with a caretaker (grandmother, grandfather, aunt, uncle), and up to 3 siblings (sex and older/younger each).
- **Character presets**: save and load your full creation choices (look, clan, village, family, jinchūriki) from the creator.

**Social**
- **Relations filters**: name search + chips for village (with **Rogue as its own section**), rank and state (available / in team / injured / away / in prison / dead / jinchūriki), sorting by bond, name or rank.
- **Invite a friend to your organization, face to face**: a probability table by bond — ≥60: 70% join / 1% betray; 30–59: 50% / 6%; 0–29: 25% / 15%; <0: 5% / 40% — with loyalty and renegade modifiers, the 70% cap and 1% floor always reapplied. Betrayal reports you to their Kage (−15 village reputation, bond drops, heat only if you already have some).

**Events (scripted)**
- **Village Fronts**: when your village is at war with another great village, you can be called to the front — 7 + a captain per side (captains at +12), everyone scaled to your Power, 1,200 + 45 × Power ryō on victory, journal entry included.
- **The Akatsuki War saga**: a messenger declares war once Akatsuki exists and you hold a sealed beast. Phase 1: the Leader (cannot die) vs the Five Kage, with you at their side — if 2+ Kage fall, he vanishes victorious and the war ends, deaths and successions on the record. Phase 2: 2–3 duos from the living organization. Phase 3: the Six Paths attack your village. Phase 4: the remaining Akatsuki + Edo Hashirama and Tobirama vs the Shinobi Alliance (+30,000 ryō, +30 relations with all five villages).

**Distribution**
- Full: the pre-patched game in 3 × 7z parts (GitHub's 2 GB file limit).
- Lite: the pad scheme as a single Mod Manager 2.0 mod for the unmodified game.

## v1.1 — "Vanilla+" content update (game v0.635.0, 2026-12-31)
Canon human puppets and the Sandaime with real Satetsu; casting shadow clones; the virtual mouse for gamepad menus; the Pad Mode Toggle (Auto/Always/Never, contextual K wire on keyboard); the jinchūriki selector in the creator; Village Fronts; the Akatsuki War saga. Lite v1.2 (toggle core) + companion mods 60–95.

## v1.0 — First release (game v0.635.0, 2026-12-30)
The Striker gamepad conversion: the full pad scheme, the 3 build wheels, the modes wheel with Susanoo stage, wire kunai, guard dodge and deflect, recovery roll, cancellations (weave, juggle, slam), the agility pass, the 3-cell HUD with button icons, and the Lite mod (wheels + scheme for the unmodified game).
