# ShoulderCam

An optional over-the-shoulder camera with live zoom, in the manner of Bethesda's games: a key switches between the
game's own camera and a shoulder view, another swaps shoulders, and two more pull the camera closer or farther while
you play. Lock-on uses the game's own camera, then returns to the shoulder view.

*(in development)*

Based on [CameraOffset](https://github.com/huutaiii/elden-ring-mods/tree/master/CameraOffset) by huutaiii
(Trương Quốc Tài), MIT licence: see [LICENSE](LICENSE). ShoulderCam keeps its camera hooks, offset maths and collision
handling, and adds the swap key, live zoom, a vanilla lock-on option and the ability to build with mingw for me3.

## Controls (defaults, set in `dist/config.ini`)

| Key | Action |
| --- | --- |
| F5 | Shoulder view on / off (smooth) |
| F6 | Swap shoulder |
| Page Up / Page Down | Zoom in / out while held |

Key codes are Windows virtual-key codes; `config.ini` explains each setting. The zoom range, speed and starting
distance are in its `[zoom]` section.

## Plan

- [x] Check that CameraOffset's twelve byte patterns still match the current game: each matches exactly once in
      eldenring.exe 2.6.0.0
- [x] Port to mingw-w64: MASM stubs rewritten for GNU as (`src/data.S`, `src/offset.S`), lowercase Windows headers,
      `fopen` for `fopen_s`; config and log in the DLL's own folder (the original used `<game>\mods\<name>`)
- [x] Add: swap-shoulder key, live zoom (along the camera line, inside the collision trace), `lockon-vanilla`,
      `start-enabled`; the hotkey loop now sleeps between polls (the original kept a CPU core busy)
- [x] Build with mingw-w64 (`./build.sh`): GLM swizzles as functions, explicit hook-target casts
- [ ] Load through me3
- [ ] Check alongside Better Camera: a large enemy (Tree Sentinel, a troll) with and without lock-on
- [ ] Check in-game: toggle, shoulder swap, zoom with walls behind you, lock-on, resting and talking to NPCs

## Works with Better Camera

[Better Camera](https://www.nexusmods.com/eldenring/mods/10664) by Aporiuss pulls the camera back for large enemies.
It does this by rewriting the enemy's `LockCamParam` row (distance and height) in memory, and patches no game code;
ShoulderCam hooks the camera code and reads the resulting distance each frame. So the two stack: Better Camera decides
how far back the game wants the camera, ShoulderCam shifts it to the shoulder and adds its zoom on top (up to Better
Camera's 13 m cap plus `[zoom] max`). Locked on, ShoulderCam steps aside (`lockon-vanilla`) and Better Camera applies
untouched. Its optional mouse-wheel control is off by default and doesn't clash with Page Up / Page Down.

Both profiles load it as an optional native from `tools/bettercamera/`, a local, gitignored link to its folder
(it isn't redistributed here). To set it up, extract its `BetterCamera` folder somewhere and link it:

```
ln -s ~/Games/Windows/Tools/BetterCamera tools/bettercamera
```

## Building

```
./build.sh      # needs mingw-w64-gcc; fetches glm 1.0.1 into build/ on first run
```

Produces `dist/ShoulderCam.dll` and copies `src/config.ini` next to it.

## Running

```
./launch.sh ShoulderCam          # the mod
./launch.sh ShoulderCam --dev    # with the practice tool
```

Its own save file is `ER0000.scam`.
