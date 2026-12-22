# Hearth of Ash

The Dragon-Burnt Ruins in Limgrave, cleared of rubble and hostiles and rebuilt
into a home that changes as your journey does.

## Planned features

1. **The house.** Rubble and nearby enemies removed from the ruin; furnished
   with objects borrowed from elsewhere in the game.
2. **Grace and bed.** A new Site of Grace inside the house; a bed as a second
   spot that opens the grace menu (and its *Pass Time*).
3. **Chest and displays.** A chest that opens storage; a hand-picked set of
   weapon racks that show items once you own them.
4. **Grows with progress.** An event script reads boss and questline flags and
   reveals trophies, books and banners (Margit, Sellen, Radahn, …). The patched roof is
   repaired along the way: the intact pieces of the same roof (`AEG270_351`, `AEG270_352`, about
   18 m wide, so scaled to ~75% across) replace the patched ones, for instance after Margit.
5. **Visitors.** NPCs who call at the house. Last, and the hardest.

## Status

- [x] Loader: me3 profile and `launch.sh` (own save file, `ER0000.hoa`)
- [x] Tooling: UXM Selective Unpack, Smithbox, WitchyBND and DarkScript3 under Wine
- [x] Test edit: the cleared ruins show in-game, so the mod loads (2026-12-21)
- [ ] The house: the centre building (great arch `AEG700_032_1000`, windowed wall `AEG700_031_1001`)
  - [x] Surface enemies, the trap chest and the dead growth inside the house removed (24 parts)
  - [x] Walls: a second windowed corner (`AEG700_031_1003`) closes the south-west, a stone wall (`AEG700_012_1004`) the north-east gap; the south-east gap is the back door
  - [x] Roof: a weathered timber roof borrowed from another map, in three pieces (`AEG270_359_9000` south end,
        `AEG270_360_9000` middle, `AEG270_359_9001` north end, turned 180°). Its patched boards leave holes on purpose.
        (A first try with the stone roof `AEG110_134` looked like a floating stone beam from the ground.)
  - [x] Check in-game: walls, arch and back door (2026-12-21)
  - [x] Check the timber roof in-game (2026-12-21)
  - [x] Boards under the roof, so it is closed from inside: six floor-board tiles `AEG030_737_9006`–`9011`, turned upside down
    and tilted to the roof's 24° pitch (rotation Z 155.89° on the door side, 204.11° on the bed side), 0.35 m below the
    roof's surface; the roof is one gable, ridge at x −29.65, height 73.6; checked (2026-12-22)
  - [x] Level floor over the patchy stone and dirt: six wooden board tiles `AEG030_737_9000`–`9005` at height 54.31 (2 × 3, z scaled to 0.8; the model's origin is 11.04 m below the boards' top); checked in-game (2026-12-21)
  - [x] Doorway: wall up most of the great arch, leaving a smaller door; checked in-game (2026-12-22)
  - [x] Doorway rebuilt as a plank-framed square opening, checked in-game (2026-12-22); the door experiment was dropped and the stone archway
    with its double door (`AEG270_768_9000`, 5.5 m wide) and the copied basement door were deleted by hand
    - Scaling an asset does not scale its collision, so every piece is placed so its unscaled collision stays out of the opening
    - Plank panels (`AEG030_918`, turned −90°) fill the rest of the old arch at full width: `9002` north of the opening
      (z −45.68, x −23.85, scale 1 × 1.1), `9003` south of it (z −50.82, x −23.85, 1 × 1.1); their edges meet the opening at
      z −47.25 and −49.25; `9004` above it (z −48.25, y 68.1, 0.76 × 0.57; its collision is above head height)
    - Frame from single boards `AEG030_715` (2.5 × 0.43 × 0.1 m, origin at one end): upright posts `9000`/`9001` at
      (−23.73, 65.3, −47.2) and (−23.73, 65.3, −49.3), rotation Z 90°, unscaled; lintel `9002`/`9003` at (−23.9, 67.8, −48.25),
      turned −90° and +90° so the two halves run out from the centre, scale (0.52, 1, 4.3); opening about 1.9 × 2.5 m
    - A first frame of scaled-down `AEG030_918` panels blocked the doorway completely with their full-size collision
    - Earlier, now gone:
      - Stone archway with an open wooden double door `AEG270_768_9000` set into the arch at (−23.81, 65.3, −48.25), turned −90°
    - Hand-patched planks: a plank wall `AEG030_735_9000` (scaled 1.1 × 0.6) fills the arch above the door at (−23.9, 70.9, −48.31);
      a plank panel `AEG030_918_9000` (height × 1.15) closes the gap north of the door at (−23.9, 65.3, −44.6)
  - [x] Wall repair: holes and broken wall tops, patched with planks; checked (2026-12-22)
    - `AEG030_735_9005` at (−34.3, 65.3, −53.55), scale (0.6, 0.9, 1): the gap in the south wall behind the anvil
    - Plank wall `AEG030_735_9001` (scaled 0.65 × 0.9) over the crumbled end of the shelves' wall, near the door corner, at (−25.7, 65.3, −39.7);
      a second, shorter one `AEG030_735_9002` (scaled 0.65 × 0.5) on top of it, up to the roof, at (−25.7, 69.5, −39.75);
      a third `AEG030_735_9003` (scaled 0.65 × 0.8) to its left, under the roof's peak, at (−29.9, 69.3, −39.7)
    - Plank panel `AEG030_918_9001` over the seam where the two corner pieces meet in the bed's wall, at (−35.6, 65.3, −46.7), turned 90°
    - South wall (Smithbox's "west"): plank wall `AEG030_735_9004` (scaled 0.7 × 0.75) over the crumbled top under the roof at
      (−30.3, 68.8, −53.45); small nailed-plank patch `AEG270_236_9000` (scaled 0.6) over the two low holes at (−31.2, 65.8, −53.4)
    - Note: Smithbox's compass treats +z as east and −x as north; these notes call the bed's wall "west" and the shelves' wall "north"
  - [x] Lights: candles `AEG020_992_9000` on top of the chest at (−33.9, 66.15, −43.55); checked (2026-12-22)
    - Placed effect assets need `AssetSfxParamRelativeID` 0 to show their built-in flame (copies of non-effect assets carry −1)
    - Castle wall sconces `AEG217_001` were tried and removed: their flame (sfx 810202) is not in the open world's effect bank.
      Lights that do burn out here: coal pot `AEG099_304`/`309` (sfx 803450), candle with red flowers `AEG099_139`
      (sfx 800400), metal brazier `AEG099_047` (sfx 800023), candles `AEG020_992`
  - [ ] Furniture
- [ ] Grace and bed
  - [x] Site of Grace "Hearth of Ash" in the house: shows in-game (2026-12-21)
  - [x] Check in-game: resting, the map icon and travelling to it (2026-12-21)
  - [x] Bed (decorative): wooden bed `AEG228_130_9000` borrowed from another map, along the west wall in the north-west corner, at (−33.9, 65.2, −41.6), on the boards; checked in-game (2026-12-21)
- [ ] Chest and displays
  - [ ] Chest (decorative; storage stays at the grace's Sort Chest): wooden chest `AEG260_031_9000` across the foot of the bed at (−33.9, 65.2, −43.55); checked in-game (2026-12-21)
  - [ ] Displays (static for now), at height 65.2; check in-game
    - Shelves `AEG217_084_9000` (books, scrolls, candles) against the north wall at (−29.6, −40.05), turned 180°
    - A weapon rack and armour stand were tried and removed (2026-12-22): Elden Ring cannot put the player's own
      gear on a display. Ideas for later: a mannequin character dressed via `CharaInitParam`; displays that appear
      once you own a chosen item; a "donate" talk menu for a curated list of items.
- [ ] Hub services, so the house can stand in for the Roundtable Hold
  - [ ] Anvil with uncapped upgrades; check in-game
    - Built as at the Church of Elleh: the anvil `AEG099_308_9000` at (−34.44, 65.21, −53.19), placed by hand in Smithbox, is scenery, and an invisible helper `c0100_9100`
      (entity 1043360710, NpcParam 500010000, ThinkParam 500000000) stands inside it and carries the talk script
    - Elleh's script `t602006000` opens `OpenEnhanceShop(1)`, the capped smithing table; Hewg's opens `OpenEnhanceShop(0)`.
      Ours, `t602096000`, is a byte-for-byte copy of Elleh's with that argument set to 0 (and its internal name changed),
      added to `script/talk/m60_00_00_00.talkesdbnd.dcx`. The game's own anvils are untouched.
      The menu's wait condition must name the menu that opens: 9 for the uncapped menu (Hewg), 25 for the capped one
      (Elleh). With 25 left in, the menu closed at once; ours now waits on 9 (byte 0x2065 of the .esd, 0x59 → 0x49).
      Note: this ships the whole open-world talk binder, so another mod that changes it would need merging.
    - Event 1043360710 turns off the helper's gravity and collision (as event 1042360750 does at Elleh)
    - Test with Elleh's own `t602006000`: the capped menu opens, so the helper is sound. The earlier failure: the
      wait patch never reached the game, because WitchyBND under umu-run can return before it has written the
      repacked binder. Always wait for the .dcx to change, then unpack it again and check the bytes before shipping
  - [ ] Nomadic merchant with the Twin Maiden Husks' stock, arriving once Margit is defeated; shop checked; Margit condition restored (compile in DarkScript3, then check he is absent before Margit)
    - `c3200_9100` (entity 1043360720): model c3200 (nomadic merchants, Kalé), NpcParam 32001110 (a generic
      "Nomadic Merchant"), ThinkParam 32000000 (Kalé's), at (−25.05, 64.80, −52.21), turned 180° to face in-game north
    - Talk `t600096000`: a copy of the Husks' own `t600001110` from `m11_10_00_00.talkesdbnd.dcx` (internal name changed),
      added to the open-world binder. It is voiceless, as the Husks are, and reads and sets the same Roundtable flags
      (11109xxx), so stock and Bell Bearings are shared with the Husks
    - Event 1043360720 keeps him disabled until Margit's defeat flag 10000850, then sets team Friendly NPC and plays the
      seated animation 930003, as Kalé's event 1042363720 does
- [ ] Progress decorations
- [ ] Visitors

## Notes

### Where the ruins are

- Map tile **m60_43_36_00** (Limgrave: Agheel Lake, Dragon-Burnt Ruins). Internal name: 遺跡1-5 ("ruins 1-5").
- Footprint, from the spirit-summon region `領域 バディ召喚範囲領域 遺跡1-5`: box centred at
  (-23.2, 49.7, -56.8), rotated -91° about Y, 80 × 105 m, 40 m tall. Roughly X -76…29, Z -97…-17.
- Surface at Y ≈ 65; the basement (under the trapdoor) at Y ≈ 52–53, holding the warp-trap chest
  `AEG099_290_9001` (entity 1043361510) that sends the player to Sellia Crystal Tunnel.

### What stands in it (341 parts)

- Enemies: 10 Wandering Nobles (`c4300`), 4 Strays and 1 large Stray (`c4161`, `c4160`), 6 Rats
  (`c4080`, five of them in the basement), plus ambient wildlife (`c6080` dragonfly, `c6090` turtle).
- Building shells (crumbled stone walls, `AEG700_0xx`). The largest:
  - south: two doorway corners `AEG700_030_1000/1002` and a windowed multi-storey wall `AEG700_031_1002`, around (-15, 65, -78)
  - centre: a great arched doorway `AEG700_032_1000` and a windowed wall `AEG700_031_1001`, around (-30, 65, -43)
- Foliage and dead trees (`AEG001_290`, `AEG801_2xx`), and many unnamed `AEG004_*` pieces, most of them basement
  walls and debris.

### Reading a map outside Smithbox

Smithbox's MCP server reads one object per call. To see a whole map at once, unpack it with
WitchyBND (Windows build, under umu in its own prefix so it doesn't wait on Smithbox's), with
`"Dcx": true` in its `appsettings.json` and the game's `oo2core_6_win64.dll` beside it. Run it through `cmd`
so its console output lands in a file:

```
WINEPREFIX=~/Games/umu/tools umu-run cmd /c 'Z:\…\WitchyBND.exe Z:\…\m60_43_36_00.msb.dcx > Z:\…\out.txt 2>&1'
```

It writes one XML file per map object, which plain Python can read.

### How the grace is built

A Site of Grace needs all five of these; without the asset the grace stays invisible.

| Piece | Where | ID |
|---|---|---|
| Grace character `c1000_9010` (NpcParam 10000000, TalkID 1000, SpEffect 10000020) | map m60_43_36_00 | entity 1043360950 |
| Grace asset `AEG099_060_9000`, in the same spot | map | entity 1043361950 (character + 1000) |
| Spawn point `c0000_9010` | map | entity 1043360980 (character + 30) |
| `RegisterBonfire(1043360000, 1043361950, 0, 0, 0, 5);` first line of event 0 | `dist/event/m60_43_36_00.emevd.dcx.js`, compiled in DarkScript3 | flag 1043360000 |
| BonfireWarpParam row, copied from Seaside Ruins (61433500) | `regulation.bin` | row 61433600, same flag and asset ID |
| PlaceName "Hearth of Ash" | `msg/engus/item.msgbnd.dcx`, `item_dlc02.msgbnd.dcx` | text 619000 |

Recipe: [Creating a New Gracesite](https://soulsmodding.com/doku.php?id=tutorial%3Acreating-a-new-gracesite) (Souls Modding wiki).

### Unbreakable furniture

Whether an asset shatters is set per model, in `AssetEnvironmentGeometryParam` (`hp`: −1 cannot break).
The bed (`228130`) and the chest (`260031`) had `hp` 1; both are now −1, which also makes every other
copy of those two models in the game unbreakable. The shelves (`217084`) were −1 already. Check `hp` for any new furniture model before placing it.
