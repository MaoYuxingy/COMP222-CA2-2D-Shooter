# 2D Top‑Down Survival Shooter (Godot 4)

A 2D top‑down survival shooter built with **Godot 4**. Survive as long as possible against continuously increasing enemy pressure in an urban alley / indoor–outdoor map.

## Highlights
- Top‑down movement + mouse aiming + shooting
- Limited ammunition system
- Enemies continuously pursue the player
- Score increases with kills
- **Dynamic Difficulty System (DDS)**: enemy spawn rate ramps up based on kill count (reduced spawn interval)
- Complete game loop: start → play → game over → restart

## Tech
- Engine: Godot 4
- Language: GDScript
- Platform tested: Windows 11

## Quick Start
1. Install Godot 4.
2. Open Godot → **Import** → select `project.godot`.
3. Press **Play** (F5).

## Controls
- Move: Arrow keys
- Aim: Mouse cursor
- Shoot: Left mouse button
- Restart after death: Click **RESTART** on the Game Over screen

## Code Tour (Key Scripts)
If you want to quickly review the core logic, start here:

- `player.gd` — player movement, aiming/shooting, ammo/health handling
- `bullet.gd` — projectile movement and collision behaviour
- `enemy.gd` — enemy behaviour (pursuit), damage interactions
- `enemy_spawner.gd` — spawning logic + dynamic difficulty scaling
- `main_map.gd` — game state wiring (HUD/score/spawn setup) and main loop integration
- `camera_2d.gd` — camera follow / camera behaviour (if enabled)
- `explosion.gd` — hit/explosion visual feedback (if enabled)

## Gameplay Summary
- Player spawns with limited ammunition.
- Enemies spawn and pursue continuously.
- Kills increase score and ramp difficulty via DDS.
- Run ends on player death and shows a Game Over screen with restart.

## Assets & Credits
- Pixel-art tileset & sprites: Zombie Apocalypse Tileset — https://ittaimanero.itch.io/zombie-apocalypse-tileset
- UI assets/fonts: self-made
- Sound effects/music: not used
- Tutorials followed: not used

## AI Assistance
A large language model was used to help debug GDScript issues and improve/clarify logic structure. All final implementation decisions, integration, and testing were completed by me.