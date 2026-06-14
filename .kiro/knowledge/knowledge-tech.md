# Technical Knowledge — Pacman Godot

## Engine & Platform
- Engine: Godot 4.6.3.stable.official.7d41c59c4
- Language: GDScript (no C#, no GDExtension)
- Binary: `~/.local/bin/godot` (also on PATH as `godot`)
- Target platform: Desktop — Windows, Linux, macOS (Steam distribution)
- Rendering: 2D only

## Godot API Choices

## Physics Layers

## Scene Architecture

### Gameplay (main.tscn)

### Player (player.gd)

## Audio Architecture

### Audio Assets
| File | Type | Loop | Usage |
|------|------|------|-------|

## Font & Theme
- Font: HeavyData Nerd Font (`assets/fonts/HeavyDataNerdFont-Regular.ttf`)
- Theme resource: `assets/fonts/theme.tres` — applied to root Control of every UI scene

## Coding Conventions

## Godot Documentation
- Fetch: `gh api repos/godotengine/godot-docs/contents/classes/class_{name}.rst --jq '.content' | base64 -d`
- Save to: `.kiro/knowledge-godot/class_{name}.rst`
- Cached: `class_area2d`, `class_camera2d`, `class_characterbody2d`, `class_canvaslayer`, `class_label`, `class_tilemap`, `class_tilemaplayer`, `class_node`, `class_audiostreamplayer`, `class_audiostreamplayer2d`

