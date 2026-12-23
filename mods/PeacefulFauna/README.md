# PeacefulFauna

Stray dogs, rats, wolves, crabs, warhawks, bats and scarabs no longer come for you: they ignore you until you
attack them, then fight back as usual. Applies everywhere. Harder or dungeon creatures stay hostile on purpose:
Giant Dogs, Giant Crows, crayfish, land squirts, ants, spider scorpions, larvae, man-flies and basilisks; so does
the Red Wolf of Radagon and the wolves Albinauric archers ride.

## Models

| Animals | Models (AI rows `XXXX0000`-`XXXX9999`) |
| --- | --- |
| Strays (dogs) | c4160-c4167, c5520-c5527 |
| Rats, Giant Rats | c4080, c4090, c5760, c5761 |
| Wolves | c4070, c4071, c5540, c5541, c6220, c6221, c6223 |
| Crabs | c2270-c2277, c5640, c5641 |
| Warhawks | c4210 |
| Bats | c4200, c4201, c5530 |
| Scarabs | c4190-c4192, c6200-c6202 |

*(in development)*

## Plan

- [x] Find the animals' AI rows. NpcParam holds no AI link in Elden Ring (each map placement names its
      NpcThinkParam row), but AI rows are numbered by model, `cXXXX` -> `XXXX0000`-`XXXX9999`
- [x] Blind their senses: `eye_dist`, `searchEye_dist`, `ear_dist`, `nose_dist` = 0 in 130 NpcThinkParam rows;
      `battleEye_updateDist` (sight once a fight has begun) raised to the old `eye_dist`, so when hit they fight
      back and keep track of you
- [x] Spirit ashes untouched: their AI rows are nine-digit (from 121000000), outside the set
- [ ] Check in-game: dogs and rats in Limgrave, wolves, crabs on the coast, bats in a cave

## Running

```
./launch.sh PeacefulFauna          # the mod
./launch.sh PeacefulFauna --dev    # with the practice tool
```

Its own save file is `ER0000.pfa`.
