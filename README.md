# Elden Ring Mods

A collection of Elden Ring mods, loaded with [me3](https://github.com/garyttierney/me3) (offline, Easy Anti-Cheat off).

| Mod | Description |
| --- | --- |
| [HearthOfAsh](mods/HearthOfAsh) | Restores the Dragon-Burnt Ruins in Limgrave into a player home that grows as you progress. *(in development)* |
| [BossMusicOnly](mods/BossMusicOnly) | Fight music only in fights with a boss health bar; ordinary fights stay quiet. |
| [ShoulderCam](mods/ShoulderCam) | Optional over-the-shoulder camera with live zoom and a shoulder-swap key (native plugin, based on CameraOffset). *(in development)* |
| [PeacefulFauna](mods/PeacefulFauna) | Dogs, rats, wolves and other animals ignore you until attacked. |
| [Combined](mods/Combined) | All of the above at once, on its own save: `./play.sh` |
| [CombinedConvergence](mods/CombinedConvergence) | Convergence with BossMusicOnly, PeacefulFauna and ShoulderCam: `./play-convergence.sh` |

## Layout

```
mods/<ModName>/
  <mod>.me3  # me3 profile: the package, natives and its own save file
  dist/      # the me3 package: files that override the game's (map/, event/, regulation.bin…)
  scripts/   # EMEVD event script sources and other hand-written sources
  README.md
```

Game files and unpacked game data are never committed: only the files a mod adds or changes.

## Running

```
./launch.sh <ModName>
```

Runs me3 under `umu-run` with the mod's profile. Each mod keeps its own save file.
Add `--dev` to load the practice tool as well.

## Editing

```
./smithbox.sh
```

Opens Smithbox under umu. It shares the game's prefix, so only one of the two can run at a time.
