# Technical Knowledge — Enduro Godot

## Engine & Platform
- Engine: Godot 4.6.3.stable.official.7d41c59c4
- Language: GDScript (no C#, no GDExtension)
- Binary: `~/.local/bin/godot` (also on PATH as `godot`)
- Target platform: Desktop — Windows, Linux, macOS (Steam distribution)
- Rendering: 2D only

## Autoloads

| Name | Script | Responsibility |
|------|--------|----------------|
| `GameManager` | `autoload/game_manager.gd` | Game state (day, pass counter, condition), screen transitions, high score persistence |
| `AudioManager` | `autoload/audio_manager.gd` | Music playback (per Condition), SFX (crash, pass, engine hum) |

## Scene Architecture

```
Autoloads
├── GameManager          # state, transitions, high score persistence
└── AudioManager         # music (per Condition) + SFX

Scenes
├── title.tscn           # Title Screen
│   └── Control
│       └── (logo, press-start label)
│
├── main.tscn            # Gameplay Screen
│   └── Node2D           (main.gd)
│       ├── Road         (road.tscn)
│       ├── CarSpawner   (car_spawner.tscn)
│       ├── Player       (player.tscn — CharacterBody2D)
│       └── HUD          (hud.tscn — CanvasLayer)
│
├── game_over.tscn       # Game Over Screen
│   └── Control
│       └── (days, cars passed, high score labels)
│
└── enemy_car.tscn       # pooled by CarSpawner
    └── Area2D
        └── CollisionShape2D
```

## Signal Flows

- `Player` → `crashed` → `main.gd` → `AudioManager.play_sfx("crash")`
- `CarSpawner` → `car_passed` → `GameManager` (increments pass counter)
- `GameManager` → `condition_changed` → `Road`, `AudioManager`
- `GameManager` → `game_over` → loads `game_over.tscn`

## Physics Layers

TBD — assign when collision shapes are created.

## Player (player.tscn)

- Node: `CharacterBody2D` + `CollisionShape2D`
- Script: `player.gd`
- Movement: left/right + throttle. Speed clamped `min_speed`–`max_speed`.
- Crash → emits `crashed` signal → `is_crashed = true` + invincibility timer.

## Road (road.tscn)

- Node: `Node2D`
- Script: `road.gd`
- Scrolls sprite-sheet strip vertically. `curve_offset` float shifts texture horizontally each frame.
- `set_condition(condition)` swaps Color palette + sprite frame.

## CarSpawner (car_spawner.tscn)

- Node: `Node2D`
- Script: `car_spawner.gd`
- Pool of ~10 `enemy_car.tscn` instances. Recycles off-screen cars.
- `set_difficulty(day)` adjusts spawn rate and lane distribution.
- Emits `car_passed` when Player Car passes an Enemy Car.

## HUD (hud.tscn)

- Node: `CanvasLayer` (layer 1)
- Displays: pass counter, Quota, current Day, current Condition.
- Updated by `main.gd` via direct node reference.

## Audio Architecture

- `AudioManager` owns all `AudioStreamPlayer` nodes.
- Music: 5 tracks (one per Condition). Swapped on `condition_changed`.
- Engine hum: `AudioStreamPlayer`, `pitch_scale` mapped from `player_speed`.
- SFX: crash, pass — called via `AudioManager.play_sfx(name)`.

### Audio Assets
| File | Type | Loop | Usage |
|------|------|------|-------|
| `audio/music_dawn.ogg` | OGG | yes | Dawn condition |
| `audio/music_day.ogg` | OGG | yes | Day condition |
| `audio/music_dusk.ogg` | OGG | yes | Dusk condition |
| `audio/music_night.ogg` | OGG | yes | Night condition |
| `audio/music_snow.ogg` | OGG | yes | Snow condition |
| `audio/sfx_crash.ogg` | OGG | no | Crash/Spinout |
| `audio/sfx_pass.ogg` | OGG | no | Enemy Car passed |
| `audio/sfx_engine.ogg` | OGG | yes | Engine hum (pitch scaled) |

## Font & Theme
- Font: HeavyData Nerd Font (`assets/fonts/HeavyDataNerdFont-Regular.ttf`)
- Theme resource: `assets/fonts/theme.tres` — applied to root Control of every UI scene

## Coding Conventions

TBD.

## Godot Documentation
- Fetch: `gh api repos/godotengine/godot-docs/contents/classes/class_{name}.rst --jq '.content' | base64 -d`
- Save to: `.kiro/knowledge-godot/class_{name}.rst`
- Cached: `class_area2d`, `class_camera2d`, `class_characterbody2d`, `class_canvaslayer`, `class_label`, `class_tilemap`, `class_tilemaplayer`, `class_node`, `class_audiostreamplayer`, `class_audiostreamplayer2d`
