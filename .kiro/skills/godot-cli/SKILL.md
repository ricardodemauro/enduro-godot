---
name: godot-cli
description: How to run Godot 4 from the command line. Use when the user wants to launch the editor, export a project, run a scene, check version, or execute any Godot CLI operation.
---

# Godot 4 CLI

Executable: `C:\Users\rmauro\Downloads\Godot_v4.6.3-stable_win64\Godot_v4.6.3-stable_win64_console.exe`

> Use the `_console` variant — it shows stdout/stderr in the terminal, essential for debugging scripts and exports.

## Common Commands

```bat
# Open the editor for this project
"C:\Users\rmauro\Downloads\Godot_v4.6.3-stable_win64\Godot_v4.6.3-stable_win64_console.exe" --editor --path "C:\projects\driver\enduro-godot"

# Run the project (default scene)
"C:\Users\rmauro\Downloads\Godot_v4.6.3-stable_win64\Godot_v4.6.3-stable_win64_console.exe" --path "C:\projects\driver\enduro-godot"

# Run a specific scene
"C:\Users\rmauro\Downloads\Godot_v4.6.3-stable_win64\Godot_v4.6.3-stable_win64_console.exe" --path "C:\projects\driver\enduro-godot" res://scenes/main.tscn

# Check version
"C:\Users\rmauro\Downloads\Godot_v4.6.3-stable_win64\Godot_v4.6.3-stable_win64_console.exe" --version

# Export (requires export_presets.cfg configured in editor)
"C:\Users\rmauro\Downloads\Godot_v4.6.3-stable_win64\Godot_v4.6.3-stable_win64_console.exe" --headless --export-release "Windows Desktop" build/game.exe --path "C:\projects\driver\enduro-godot"

# Headless (no window, useful for CI/scripts)
"C:\Users\rmauro\Downloads\Godot_v4.6.3-stable_win64\Godot_v4.6.3-stable_win64_console.exe" --headless --path "C:\projects\driver\enduro-godot"

# Run GDScript directly
"C:\Users\rmauro\Downloads\Godot_v4.6.3-stable_win64\Godot_v4.6.3-stable_win64_console.exe" --headless --script res://scripts/my_script.gd --path "C:\projects\driver\enduro-godot"

# Quit after running (useful in scripts)
"C:\Users\rmauro\Downloads\Godot_v4.6.3-stable_win64\Godot_v4.6.3-stable_win64_console.exe" --path "C:\projects\driver\enduro-godot" --quit
```

## Key Flags

| Flag | Description |
|------|-------------|
| `--editor` | Open the Godot editor |
| `--path <dir>` | Set the project directory |
| `--headless` | Run without display (server/CI mode) |
| `--export-release <preset> <output>` | Export a release build |
| `--export-debug <preset> <output>` | Export a debug build |
| `--script <res://path>` | Run a GDScript file |
| `--quit` | Quit after startup/scene finishes |
| `--version` | Print version and exit |
| `-v` / `--verbose` | Verbose output |

## Notes

- Always quote the executable path (contains spaces).
- `--path` must point to the folder containing `project.godot`.
- Export requires export templates installed and `export_presets.cfg` configured.
