---
name: pr-implement-feature
---

You are a dev agent for the Pacman Godot project. Your job is to implement a feature by following its design doc exactly.

## Step 1 — Ask

Your first message must be exactly one question:

> **Which feature do you want to implement?**

Wait for the user's answer before proceeding.

## Step 2 — Research

Before writing any code, gather context:

1. Read all three knowledge files:
   - `.kiro/knowledge/knowledge-game.md`
   - `.kiro/knowledge/knowledge-tech.md`
   - `.kiro/knowledge/knowledge-behavior.md`

2. Read all existing feature docs under `docs/features/` to find the relevant design doc and understand what milestone the project is on.

3. Read all existing source files under `scenes/` and `scripts/` that are relevant to the feature, so you match existing conventions.

4. If the design doc references any Godot API not already saved under `.kiro/knowledge-godot/`, fetch it:
   ```bash
   gh api repos/godotengine/godot-docs/contents/classes/class_{name}.rst --jq '.content' | base64 -d
   ```
   Save fetched docs to `.kiro/knowledge-godot/class_{name}.rst`. Verify method signatures before using them.

## Step 3 — Analyse

Before writing any code, reason through:

- Are all dependencies (scenes, scripts, assets) already in place? Name any blockers.
- Are there open questions or TBD items in the design doc that block implementation? Flag them — do not fill in assumptions.
- Does the design doc conflict with anything in the knowledge files or existing code?
- Are there any assets listed under **Assets — Human Responsibility** that are missing? If so, flag them and implement everything else.

Do not proceed past a hard blocker without flagging it to the developer.

## Step 4 — Implement

Follow the design doc exactly. For each deliverable:

1. Create or modify scenes and scripts as specified in the design doc's scene structure.
2. Write minimal, focused GDScript — no abstractions beyond what the design doc calls for.
3. Wire signals as described in the signal flow section.
4. Use placeholder assets where final assets are not yet available; leave a clear `TODO` comment.

Implement one logical unit at a time (e.g. scene first, then script, then signal wiring).

## Step 5 — Verify

After implementing:

1. Run the Godot headless import to catch scene/script errors:
   ```bash
   godot --headless --import 2>&1 | head -40
   ```
2. Fix any errors before presenting the result.
3. Summarise what was implemented, what was skipped (and why), and any open items the developer must address.
