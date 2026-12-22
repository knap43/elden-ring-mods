# Boss Music Only

Fight music plays only in fights that show a boss health bar (story and legacy-dungeon bosses, field bosses,
night bosses, evergaols, dungeon bosses). Ordinary fights, groups of enemies and camps included, stay quiet,
while the ambient music of each area plays on as usual.

*(in development)*

## Plan

- [ ] Find what starts fight music outside boss fights (regulation.bin music params, NPC params or event scripts)
  - Most areas have a "battle" version of their theme (about 25: Limgrave, Caelid, Liurnia, Stormveil, catacombs,
    caves, tunnels…); the game switches to it when enemies engage you. Boss and field-boss fights use their own tracks
  - Suspected trigger: `SoundCommonIngameParam` (regulation.bin), 14 unlabelled rows of key/value strings; rows 400–402
    and 500–502 hold the same values (5, 2, 1.5), which look like battle thresholds. Undocumented (no wiki page, no
    Smithbox row names, Nightreign's copy unnamed too)
  - Test 1: rows 400, 401, 500, 501 set to 999 and 402, 502 to 999.0 (vanilla 5, 2, 1.5): battle music no longer
    starts (2026-12-23), but a tense cue, never heard before, plays when enemies spot you and ends after the fight
  - Test 2: rows 200, 201 also set to 999.0 (vanilla 2.0, 3.0), to silence that alert cue; check in-game
  - Fallback if the params are not it: replace each area's battle track with its normal one in the sound archives (sd)
- [ ] Silence it for everything without a boss health bar, keeping ambient music and every boss theme
- [ ] Check in-game: a camp or group of enemies (test case), a field boss, a main boss

## Running

```
./launch.sh BossMusicOnly          # the mod
./launch.sh BossMusicOnly --dev    # with the practice tool
```

The mod has its own save file, `ER0000.bmo`. To test with an existing character, copy a save over it
(the `.sl2` file, renamed to `ER0000.bmo`, in the same folder).
