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
   reveals trophies, books and banners (Margit, Sellen, Radahn, …).
5. **Visitors.** NPCs who call at the house. Last, and the hardest.

## Status

- [x] Loader: me3 profile and `launch.sh` (own save file, `ER0000.hoa`)
- [ ] Tooling: UXM Selective Unpack and Smithbox under Wine
- [x] Test edit: the cleared ruins show in-game, so the mod loads (2026-12-21)
- [ ] The house: the centre building (great arch `AEG700_032_1000`, windowed wall `AEG700_031_1001`)
  - [x] Surface enemies, the trap chest and the dead growth inside the house removed (24 parts)
  - [x] Walls: a second windowed corner (`AEG700_031_1003`) closes the south-west, a stone wall (`AEG700_012_1004`) the north-east gap; the south-east gap is the back door
  - [x] Roof: `AEG110_134_9000`, a gabled roof borrowed from another map, scaled 1.35 × 1 × 0.8
  - [ ] Check in-game
  - [ ] Furniture
- [ ] Grace and bed
- [ ] Chest and displays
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
