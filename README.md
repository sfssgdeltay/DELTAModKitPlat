> [!IMPORTANT]
> DELTAModKitPlat is a fan-made expansion built on top of [DELTAModKit](https://github.com/). It is in **alpha** and carries deliberate debug content — see *Alpha state* below.

# DELTAModKitPlat

A playable **Platform Mode** bolted onto DELTAModKit.

DELTAModKit is a DELTARUNE GameMaker Studio 2 decompilation and modding base.
This repository takes that base and adds the side-scrolling action mode from
DELTARUNE's later chapters: run, jump, swing a weapon, build TP, cast Rude Buster,
and fight enemies in a 2.5D map instead of a battle screen.

Everything that made DELTAModKit easy to mod still applies — the config layer under
`Custom > Scripts > Configs` is untouched.

## What this fork adds

| Area | Notes |
|---|---|
| **Platform Mode** | Ported from the original's chapter 5 implementation: player, hitboxes, floortex depth, camera zones |
| **Per-weapon reach** | Each weapon has its own hitbox width, from Black Shard (0.75) up to Twisted Sword (2.0) |
| **TP economy** | The tension bar slides in and out with the mode swap; melee hits grant +4% TP |
| **Rude Buster in Platform Mode** | Costs TP exactly like the turn-based version (125, or 100 with Devilsknife). The target reticle shows a purple cross when you cannot afford it |
| **Chapter 6 coin economy** | Gold coins pay 20 D$, silver pay 5 D$, using chapter 4's coin art and pickup sounds |
| **Rudinn Ranger as a platform enemy** | Keeps its distance, throws sword bullets, shatters into the chapter 4 red debris on death |
| **Snow lab room** | A 7680×960 test map with a parallax backdrop and a Tiled snow tileset |

## How to play

There is a playable build in the releases page, or you can compile from source.

1. Enter the Dark World in a save file.
2. Press **P** to enter Platform Mode.
3. In the first platform test room, walk left from the statue to reach the Dark World test room,
   or up-left to reach the second platform test room.

Keyboard only. Mobile is not supported.

## Building

Identical to DELTAModKit:

1. Install [GameMaker](https://gamemaker.io/en/download/windows/lts/GameMaker.exe) (2026 LTS is known to work).
2. Clone this repository.
3. Create a `datafiles` folder at the project root.
4. Copy the `mus` folder from your own Steam DELTARUNE installation into `datafiles/mus`.
5. Open the project in GameMaker.
6. To activate debug mode, switch Config from "Default" to "Debug".

> [!CAUTION]
> Music is **not** included in this repository. `datafiles/mus/*.ogg` is gitignored.
> Supply your own copy from a legitimate installation.

## Alpha state

This is an alpha release, and some of it is deliberately not balanced:

- Platform enemies run on test HP values (a Rudinn Ranger currently has 1000 HP).
- The save-start code grants a spread of weapons so they can all be tried without grinding.
- Light World rooms are not all ported, so some rooms and text are missing.

Expect these to change before anything is called finished.

## Attribution

All sprites and most code contained in this repository was created by Toby Fox and Royal Sciences LLC.

DELTAModKit itself is the work of its own authors; this fork builds on it and does not
alter its licensing terms. Where those terms conflict with anything stated here, the
original terms govern.

### Non-commercial, unofficial

This is a non-commercial fan project. It is not published, endorsed, or supported by
Toby Fox, Royal Sciences LLC, or any commercial entity. It is not meant as a replacement
for DELTARUNE and does not condone piracy — buy the game.

If you are a rights holder and want something here changed or removed, open an issue and
it will be handled.
