# Elden Ring Mods

A collection of Elden Ring mods, loaded with Mod Engine 2 (offline, Easy Anti-Cheat off).

| Mod | Description |
| --- | --- |
| [HearthOfAsh](mods/HearthOfAsh) | Restores the Dragon-Burnt Ruins in Limgrave into a player home that grows as you progress. *(in development)* |

## Layout

```
mods/<ModName>/
  dist/      # files copied as-is into the Mod Engine 2 mod folder (map/, event/, regulation.bin…)
  scripts/   # EMEVD event script sources and other hand-written sources
  README.md
```

Game files and unpacked game data are never committed: only the files a mod adds or changes.
