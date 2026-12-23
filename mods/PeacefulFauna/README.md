# PeacefulFauna

Stray dogs, rats, wolves, crabs, birds, lizards, bats and bugs no longer come for you: they ignore you until you
attack them, then fight back as usual. Applies everywhere. Bosses built on these animals are untouched.

*(in development)*

## Plan

- [ ] Find the animals' NpcParam rows and their NpcThinkParam (AI) rows
- [ ] Blind their senses (sight and hearing) so they never notice the player; damage still alerts them
- [ ] Give the animals their own copy of any AI row shared with a boss, so the boss keeps its senses
- [ ] Check in-game: dogs and rats in Limgrave, wolves, crabs on the coast, bats in a cave

## Running

```
./launch.sh PeacefulFauna          # the mod
./launch.sh PeacefulFauna --dev    # with the practice tool
```

Its own save file is `ER0000.pfa`.
