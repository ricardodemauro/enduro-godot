# Game Design Knowledge — Enduro Rebuild on Godot 4

## Concept

Faithful pixel-art remake of Enduro (Atari 2600, 1983). Player drives a car down an endless road, passing Enemy Cars to meet a daily Quota. Difficulty increases each Day. No new mechanics — faithful to original.

---

## Levels & World

- No discrete levels. Game is endless Days, each harder.
- Road: sprite-sheet strip, scrolling vertically downward.
- Curves: road texture shifts horizontally each frame via a `curve_offset` float.
- Scroll Speed driven by Player Car speed.

---

## Player

- Movement: left/right + throttle (accelerate/brake).
- Position: fixed near bottom of screen. No vertical movement.
- Speed: clamped between `min_speed` and `max_speed`. Controls Scroll Speed.
- Collision: `CharacterBody2D` + `CollisionShape2D`.
- Crash → Spinout: brief animation, speed reset to `min_speed`, short invincibility frames. No lives.

---

## Enemy Cars

- Spawn at top of screen, move downward at Scroll Speed.
- Screen-space only — no world coordinates.
- Pool of ~10 sprites max.
- Each car: `Area2D` + `CollisionShape2D`. Signals `body_entered` for crash detection.
- Passing an Enemy Car increments pass counter.

---

## Day & Condition System

- Each Day cycles through 5 Conditions in order: Dawn → Day → Dusk → Night → Snow.
- Condition affects: road color palette, sky color, visibility overlay.
- Implemented as enum. Swapping condition = swap Color values + sprite frame.

---

## Scoring & Quota

- Quota: Day 1 = 200 passes, +100 per Day (200, 300, 400…). Faithful to original.
- Fail quota before Day ends → Game Over.
- Score tracked: Days survived + total cars passed.
- High Score persisted locally via `ConfigFile`.

---

## Audio

- One Strudel-generated music track per Condition (5 tracks total).
- SFX: engine hum (pitch scales with player speed), crash sound, pass sound.
- Engine hum: `AudioStreamPlayer`, `pitch_scale` mapped from `player_speed`.

---

## UI & Screens

- Title Screen → Gameplay Screen → Game Over Screen.
- No pause screen, no leaderboard.
- Game Over shows: Days survived, total cars passed, High Score.

---

## Visual Style

- Pixel-art retro. Faithful to Atari 2600 original palette per Condition.
- Font: HeavyData Nerd Font.

---
