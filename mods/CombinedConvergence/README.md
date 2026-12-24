# CombinedConvergence

Convergence with [BossMusicOnly](../BossMusicOnly),
[PeacefulFauna](../PeacefulFauna), [ShoulderCam](../ShoulderCam) and Better Camera (if linked), on Convergence's own
save `ER0000.cnv`. HearthOfAsh is left out: Convergence ships its own versions of four of its files (two event
scripts, the grace talk script, the DLC item text), so the home would have to be merged into each.

```
./play-convergence.sh          # the mods
./play-convergence.sh --dev    # plus the practice tool
```

## How it is put together

Nothing derived from Convergence is committed; `setup.sh` builds it locally (and `play-convergence.sh` runs it):

- `tools/convergence`: a link to the Convergence install (found in `~/Games/nexus-convergence/ConvergenceER`).
- `dist/`: the profile's only package. It links to every part of Convergence's `mod` folder except its
  `regulation.bin`, and to `work/regulation.bin` instead, so exactly one regulation is loaded. (me3 doesn't document
  which of two packages wins when both ship the same file, so this avoids the question.)
- `work/`: a Smithbox project holding the merged regulation, Convergence's with our edits.
- The profile loads Convergence's six plugins from its own `dll` folder, then ShoulderCam and Better Camera.

## Building the merged regulation

`setup.sh` copies Convergence's regulation into `work/` the first time. Open `work/` as a Smithbox project and run
these mass edits one at a time (Smithbox applies only the last line of a multi-line script), then save:

```
param NpcParam: prop threatLv 1: threatLv: = 0;
param NpcThinkParam: id ^(416[0-7]|552[0-7]|4080|4090|5760|5761|4070|4071|5540|5541|622[013]|227[0-7]|5640|5641|4210|4200|4201|5530|419[0-2]|620[0-2])\d{4}$ && !id ^(40700005|42100005)$: battleEye_updateDist: max field eye_dist;
param NpcThinkParam: id ^(416[0-7]|552[0-7]|4080|4090|5760|5761|4070|4071|5540|5541|622[013]|227[0-7]|5640|5641|4210|4200|4201|5530|419[0-2]|620[0-2])\d{4}$ && !id ^(40700005|42100005)$: ^(eye_dist|searchEye_dist|ear_dist|nose_dist)$: = 0;
```

Counts on Convergence 3.0.4.0: 6672 cells; 127 cells; 447 cells in 144 rows. Convergence adds 16 AI rows within
these animal models (Starved Dogs, extra rats, a Giant Crystal Crab, a Giant Bat and Bat Harpy, wolves, warhawks),
which the pattern covers. Two are excluded on purpose: 40700005 "Wolf (caimar)" and 42100005 "Warhawk (caimar)", the
animals Convergence's Spiritshaper Caimar boss summons. On an update, check `added` rows in NpcThinkParam for new
ones like these.

When Convergence updates, `setup.sh` says so: delete `work/regulation.bin`, run it again, and redo the edits.
