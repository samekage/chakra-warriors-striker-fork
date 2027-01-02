# Changelog

> 🌐 **English** · [Español](CHANGELOG.es.md)

## v2.2.1 — Hotfix: Auto run (2027-01-01)

- **Auto run (gamepad)**: double-push the left stick forward to toggle the ninja run on — no more holding the stick click. Double-push again to turn it off. The toggle stays armed when you release the stick, the 5-second turbo works as before, and the hold-the-click method still works alongside it. On-screen feedback: "Auto run: ON/OFF".

## v2.2 — Port to game v0.707.0, the systems build (2027-01-01)

The whole fork, rebuilt on the author's **v0.707.0**, plus a second layer of systems that did not exist in v2.1. Distribution is unchanged in shape: one small ZIP (~1.1 MB, 26 scripts) for Demon's Integrated Mod Manager (extended build for 0.707), dropped in `Mods/CorePatchPackages`, built from Settings → Mods → Core Script Patches, launched from `CorePatches-v707`. Everything from v2.1 is carried over (Striker pad scheme, canon puppets, casting clones of the old line, creator, Relations, Fronts, the Akatsuki War saga).

### New systems

- **Enemy AI, three layers.** **A — rank profiles**: reaction time and skill floor scale by rank tier, genin to Kage; Akatsuki members sit high, their leader and his Paths at the top. **B — in-fight adaptation**: mid/high-tier enemies adjust to what you repeat inside a fight (no memory between fights). **C — rival memory & fleeing**: named world NPCs remember you; outmatched enemies may flee at 30% / 20% / 10% health by tier and survivors return slightly sharper. Boss-type and story-locked fighters never flee.
- **The Bunshin system.** Clone techniques leave the jutsu list and become a system of their own, with its own mastery — **Bunshinjutsu** (0–300, combat-only growth: +0.05 per clone created, +0.05 per clone lost). One clone type equipped on the Bunshin card; cast with Z / D-Pad → and a count radial. Kage Bunshin: up to 10 on a 45% budget. Taijū: up to 30 on an 88% budget (a full cast at mastery 300 costs 88% of your maximum chakra). Casting requires Bunshinjutsu only, never Ninjutsu.
- **Bunshin cost model.** Pay only on creation — no per-second drain. While clones live, their share of your **maximum chakra is frozen** and **chakra does not regenerate**; each clone that dies returns its share and unfreezes that much of the maximum. **Recasting only dispels** the active set (chakra returned); new clones only when none are alive. **No clone timers** inside the system — clones last until killed or dismissed.
- **Training clones join the Bunshin system** as their own family (equippable, scalable, real combat XP) — and training **ends at 30% player health**: every Training clone vanishes there.
- **Dual Clan.** Born of two clans of your village: a one-time, fixed random 50% of each clan's techniques **and** passives (kekkei-genkai natures roll as units). Dōjutsu stay out of the roll — two dōjutsu clans give one eye of each; one gives both eyes or one eye at 50/50. Children inherit a single clan at random.
- **Ironman, the choice.** On top of vanilla 0.707's own Ironman toggle: an Ironman death **with an heir** opens a popup — live on as your heir, or die for real (the slot is deleted). No heir, no popup; losing to your master never triggers it.
- **"Special" selector (Life mode).** Three combinable pre-roll options: **Jinchūriki** (a sealed beast guaranteed), **Rinnegan** (the exact Nagato package — Amegakure orphan, the founder's parameters) and **Hybrid Clan** (dual-clan status; pair drawn 80% same village / 20% cross-village; with Rinnegan, the Rinnegan wins the eyes).
- **The Akatsuki leader's Six Paths.** The NPC leader claims corpses — a dead extraction host, elite bounties (rank ≥ 3) — one body per event, in path order, up to six. Bodies keep the fallen ninja's world identity, are embodied with the vanilla path kit, the leader's reflected Rinnegan and tier-4 AI, live in the cave, and stand with him in the statue defence and the leader duel. Destroyed frees the slot; fallen means 120 s down.
- **Debug console & CW Debug tab** (opt-in, behind a `cw_debug.flag` file next to the .exe): a command console on **`** / **F9** on any screen that **truly freezes the world**, plus a Settings tab with the same console and per-system state. Spawns, time, world events, missions, ranks, tailed beasts, and a generic `cw get/set/keys` layer over the game's state — with one test hook per CW system (AI tier, Bunshinjutsu mastery, dual apply/reroll/clear, the Ironman popup without dying, leader's paths claim/list/destroy…).
- **Soft aim assist (player only).** With a locked target, taijutsu turns your facing — and your step — toward it during the strike (capped ≈ 240°/s; fast sidesteps and dodges still beat it), and thrown tools curve slightly toward it inside a 25° cone (the target's dodge still cuts the guidance). No target, pure vanilla. Enemies gain nothing.

### Controls

- **Modes wheel, rebuilt as a two-ring radial.** One menu, **no pages**: inner ring = mode families, outer ring = the pointed family's modes. On gamepad (hold D-Pad ↑) **LT / RT jump between rings** and the stick picks by angle; on keyboard, **hold B** opens the same wheel and the ring follows the mouse's distance from the centre (a tap of B keeps the vanilla mode/grade tap). Turn off, Mental world and the Susanoo cycler remain in the wheel.
- **Keyboard Bunshin wheel**: hold **Z**, pick type and count with the mouse — the twin of the D-Pad → radial.
- **Build-mirror wheels confirmed as the rule**: wheel 1 = build 1, 2 = 2, 3 = 3 — the wheels are the builds, with no separate wheel list.
- D-Pad → alone is Bunshin only; pill on View + →, salve on View + ← (the earlier D-Pad layering mix-up is reverted).

### Fixes found in live testing (0.707)

- **Console freeze**: the HUD's anti-stuck watchdog was force-resuming the game under the debug console; the console is now registered as a legitimate UI layer and the freeze holds.
- **Real clone counts**: Kage Bunshin and Taijū were silently spawning the vanilla 2 / 16 while the animation showed the system's numbers — the radial's number now reaches the real spawner and the animation matches the spawn.
- **Cost model enforced**: the first 0.707 build undercharged Taijū and let chakra regenerate under live clones (part of the crowd-spawned clones escaped the system's registry); the registry now covers every spawn route.
- Clone mastery renamed to **Bunshinjutsu** across the UI; the Bunshin card's row now reads "Equipped Bunshin".
- **Ghost clones**: the ~1-second ghost crowd during a Taijū cast (vanilla's decorative crowd) no longer appears on system casts.
- **Modes wheel triggers**: LT/RT used to fire their normal actions (leap / guard) while switching rings with the modes wheel open — with the wheel open, the triggers now only switch rings.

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
