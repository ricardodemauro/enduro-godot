---
name: fetch-godot-docs
description: Downloads Godot 4 documentation pages from docs.godotengine.org and saves them as markdown files into .kiro/knowledge-godot/{document-name}.md. Use this skill when the user asks to fetch, download, or save Godot documentation.
---

# Fetch Godot Docs Skill

Fetch raw RST source files from the godot-docs GitHub repo using `gh`. This is preferred over scraping HTML.

## Steps

1. Identify the file path in the repo. Class references are under `classes/class_{name}.rst` (lowercase).
   - Repo: `godotengine/godot-docs`
   - Example: `classes/class_tilemaplayer.rst`

2. Download using `gh api`:
   ```bash
   gh api repos/godotengine/godot-docs/contents/classes/class_{name}.rst --jq '.content' | base64 -d > .kiro/knowledge-godot/class_{name}.rst
   ```

3. Create the output directory if needed:
   ```bash
   mkdir -p .kiro/knowledge-godot
   ```

## Common File Paths

- TileMapLayer: `classes/class_tilemaplayer.rst`
- TileMap (deprecated): `classes/class_tilemap.rst`
- Camera2D: `classes/class_camera2d.rst`
- Area2D: `classes/class_area2d.rst`
- CharacterBody2D: `classes/class_characterbody2d.rst`
- CollisionShape2D: `classes/class_collisionshape2d.rst`
- Node2D: `classes/class_node2d.rst`
- AnimationPlayer: `classes/class_animationplayer.rst`
- AudioStreamPlayer: `classes/class_audiostreamplayer.rst`

## Notes

- RST files are the authoritative source — generated directly from Godot engine XML.
- No frontmatter needed; the RST files include `:github_url:` and source references.
- Requires `gh auth login` to be completed first.
