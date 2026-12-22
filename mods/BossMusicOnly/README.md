# Boss Music Only

Fight music plays only in fights that show a boss health bar (story and legacy-dungeon bosses, field bosses,
night bosses, evergaols, dungeon bosses). Ordinary fights, groups of enemies and camps included, stay quiet,
while the ambient music of each area plays on as usual.

*(in development)*

## Plan

- [ ] Find what starts fight music outside boss fights (regulation.bin music params, NPC params or event scripts)
- [ ] Silence it for everything without a boss health bar, keeping ambient music and every boss theme
- [ ] Check in-game: a camp or group of enemies (test case), a field boss, a main boss

## Running

```
./launch.sh BossMusicOnly          # the mod
./launch.sh BossMusicOnly --dev    # with the practice tool
```

The mod has its own save file, `ER0000.bmo`. To test with an existing character, copy a save over it
(the `.sl2` file, renamed to `ER0000.bmo`, in the same folder).
