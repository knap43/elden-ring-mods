# Combined

Every mod in this repo at once: [HearthOfAsh](../HearthOfAsh), [BossMusicOnly](../BossMusicOnly),
[PeacefulFauna](../PeacefulFauna) and [ShoulderCam](../ShoulderCam) (with Better Camera, if linked), on its own save
file `ER0000.all`.

```
./play.sh          # all mods
./play.sh --dev    # all mods plus the practice tool
```

## How it is put together

me3 loads a single `regulation.bin`, and three of the mods ship one, so `dist/regulation.bin` is merged:
HearthOfAsh's regulation with the other two mods' edits applied on top. They touch different params, so nothing
overlaps. The rest of `dist/` is links to HearthOfAsh's `event`, `map`, `msg` and `script` folders, so changes to the
home show up here by themselves. ShoulderCam and Better Camera load as natives from their own folders.

## Rebuilding the regulation

After any mod's params change, rebuild it: copy `../HearthOfAsh/dist/regulation.bin` here, open this folder as a
Smithbox project, run these mass edits one at a time (Smithbox applies only the last line of a multi-line script),
then save:

```
param NpcParam: prop threatLv 1: threatLv: = 0;
param NpcThinkParam: id ^(416[0-7]|552[0-7]|4080|4090|5760|5761|4070|4071|5540|5541|622[013]|227[0-7]|5640|5641|4210|4200|4201|5530|419[0-2]|620[0-2])\d{4}$: battleEye_updateDist: max field eye_dist;
param NpcThinkParam: id ^(416[0-7]|552[0-7]|4080|4090|5760|5761|4070|4071|5540|5541|622[013]|227[0-7]|5640|5641|4210|4200|4201|5530|419[0-2]|620[0-2])\d{4}$: ^(eye_dist|searchEye_dist|ear_dist|nose_dist)$: = 0;
```

Expected counts: 5941 cells; 114 cells; 400 cells in 130 rows. (The first is BossMusicOnly, the other two
PeacefulFauna.)
