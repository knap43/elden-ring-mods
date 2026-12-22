# Boss Music Only

Fight music plays only in fights that show a boss health bar (story and legacy-dungeon bosses, field bosses,
night bosses, evergaols, dungeon bosses). Ordinary fights, groups of enemies and camps included, stay quiet,
while the ambient music of each area plays on as usual.

*(working; checked in-game 2026-12-23)*

## Plan

- [x] Find what starts fight music outside boss fights
  - Most areas have a "battle" version of their theme (about 25: Limgrave, Caelid, Liurnia, Stormveil, catacombs,
    caves, tunnels…). Every enemy has a threat level (`NpcParam.threatLv`); the game adds up the threat of the enemies
    fighting you and starts the fight music once it reaches a threshold (`SoundCommonIngameParam` row 400 = 5, rows
    400–402 and 500–502 = 5, 2, 1.5; rows 200, 201 = 2.0, 3.0 govern a short alert cue)
  - Ordinary enemies have threat 1 (5,941 rows) or 0 (990); the 108 rows above 1 are all bosses and field bosses
    (5 to 28: Tree Sentinel 12, Night's Cavalry 10, dragons up to 25–28). So five ordinary enemies start the area's battle
    music, and a field boss starts his music on his own
  - Field bosses show their health bar only while their fight music runs: common_func 90005870/90005871 wait for
    `IF Field Battle BGM Active` with the boss's own threat level (passed in by each map), and 90005872 heats it up
  - Tried and dropped: raising the thresholds to 999 silenced groups (and, with rows 200/201, the alert cue), but also
    stopped field bosses from reaching them: the Tree Sentinel then had no health bar
- [x] Silence it for ordinary enemies: every `threatLv` of 1 set to 0 (5,941 rows), bosses and field bosses untouched,
  sound table back to vanilla. Side effect: no "about to be spotted" stealth eye over ordinary enemies (threat 0 hides it)
- [x] Check in-game: a camp or group of enemies (test case), the Tree Sentinel (music and health bar), a main boss; works (2026-12-23)

## Running

```
./launch.sh BossMusicOnly          # the mod
./launch.sh BossMusicOnly --dev    # with the practice tool
```

The mod has its own save file, `ER0000.bmo`. To test with an existing character, copy a save over it
(the `.sl2` file, renamed to `ER0000.bmo`, in the same folder).
