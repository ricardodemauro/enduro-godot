---
name: Phase 1 Core Game Loop
description: Implement the complete playable Enduro game loop — road, player, enemy cars, collision, day/condition system, HUD, scoring, and screens.
tags: [gameplay, rendering, audio, ui, physics]
---

# Phase 1 Core Game Loop

## Overview

Build the full vertical slice of Enduro: a playable game from Title Screen through Gameplay to Game Over. All core mechanics implemented faithfully to the 1983 Atari 2600 original. No new mechanics, no polish features — just a complete, shippable game loop.

## Goals

- Player can start a game from the Title Screen
- Road scrolls vertically, shifts horizontally for curves
- Player car moves left/right, accelerates/brakes
- Enemy Cars spawn, scroll down, and can be passed or crashed into
- Crash triggers Spinout (speed reset, brief invincibility)
- Day cycles through 5 Conditions (Dawn → Day → Dusk → Night → Snow)
- Each Condition changes road palette and music track
- Pass counter tracks progress toward daily Quota
- Failing Quota triggers Game Over
- Game Over screen shows Days survived, total passes, High Score
- High Score persisted locally across sessions
- Music plays per Condition; SFX on crash and pass

## Non-Goals

- Pause screen
- Steam leaderboard
- Ice patches or fog visibility overlay (original had these — deferred)
- Any mechanic not in the original Enduro

## Design

### Screens & Transitions

`GameManager` (autoload) owns all state and drives transitions:

```
Title Screen → [press start] → Gameplay Screen → [quota failed] → Game Over Screen → [press start] → Gameplay Screen
```

`GameManager` exposes:
- `current_day: int`
- `pass_count: int`
- `quota: int` — computed as `200 + (current_day - 1) * 100`
- `current_condition: Condition`
- `high_score: int` — persisted via `ConfigFile`
- Signal `condition_changed(condition)`
- Signal `game_over()`

### Condition System

Enum `Condition` with values: `DAWN, DAY, DUSK, NIGHT, SNOW`.

Each Day cycles through all 5 in order. `GameManager` advances the condition on a timer and emits `condition_changed`. `Road` and `AudioManager` both listen to swap palette/music.

### Road (road.tscn)

`Node2D` + `road.gd`. Two tiling `Sprite2D` nodes stacked vertically — when the top one scrolls off-screen it jumps to below the bottom one (seamless loop). `curve_offset` float added to `texture_offset.x` each frame. `set_condition(c)` swaps `modulate` color.

### Player (player.tscn)

`CharacterBody2D` + `CollisionShape2D` + `player.gd`.

- Left/right: `ui_left` / `ui_right` move player horizontally, clamped to road bounds.
- Throttle: `ui_up` accelerates, `ui_down` brakes. Speed clamped `[min_speed, max_speed]`.
- Speed drives `GameManager`'s scroll speed.
- On `Area2D.body_entered` from Enemy Car → emits `crashed` signal → `is_crashed = true`, speed = `min_speed`, starts invincibility `Timer`.

### Enemy Car (enemy_car.tscn)

`Area2D` + `CollisionShape2D` + `Sprite2D`. No script — driven entirely by `CarSpawner`.

### CarSpawner (car_spawner.tscn)

`Node2D` + `car_spawner.gd`. Pool of 10 `enemy_car` instances. Each frame moves active cars downward at current scroll speed. Car recycled when `position.y > screen_height`. 

Pass detection: when a car's `position.y` exceeds player's `position.y` (car scrolled past player without crash) → emit `car_passed` → `GameManager.pass_count += 1`.

`set_difficulty(day)` increases spawn rate and narrows safe gaps between cars.

### HUD (hud.tscn)

`CanvasLayer` (layer 1) + `Control`. Labels for:
- Pass counter: `{pass_count} / {quota}`
- Current Day
- Current Condition name

`main.gd` updates HUD labels directly each frame (or on signal).

### AudioManager (autoload)

Owns 6 `AudioStreamPlayer` nodes:
- 5 music players (one pre-loaded per Condition, only one playing at a time)
- 1 SFX player (shared, plays crash + pass sounds)
- 1 engine hum player (looping, `pitch_scale` mapped from player speed)

Listens to `GameManager.condition_changed` → crossfades (or hard-cuts) to new track.

Public API: `play_sfx(name: String)`, `set_engine_speed(speed: float)`.

### Scoring

- `pass_count` resets each Day.
- `total_passes` accumulates across all Days (used for Game Over display).
- End of Day (quota met): `current_day += 1`, reset condition to DAWN, increase quota.
- Quota timer expires before quota met: emit `game_over`.
- On game over: compare `current_day` to `high_score`, persist if higher.

## Implementation Notes

- Road seamless loop: two `Sprite2D` nodes each `screen_height` tall. When top node's `position.y >= screen_height`, reset to `position.y = other_node.position.y - screen_height`.
- `curve_offset` drives a sine wave or keyframed float — keep it simple, just a `sin(Time.get_ticks_msec() * curve_speed)` scaled to max horizontal shift.
- Enemy Car pass detection: compare `car.position.y > player.position.y + player_height` and `car.active` — flip `car.passed` bool to avoid double-counting.
- Physics layers: Player on layer 1, Enemy Cars on layer 2. Player's `CollisionShape2D` monitors layer 2.
- `ConfigFile` path: `user://highscore.cfg`.

## Open Questions

- Exact pixel dimensions of road sprite sheet — TBD when art is created.
- Curve behaviour: continuous sine wave or discrete left/right segments per day? Start with sine, tune during playtesting.
- Condition timer duration (how many seconds per condition per day) — TBD, tune during playtesting.
- Spinout animation: placeholder colour flash or actual sprite animation? Start with colour flash.
