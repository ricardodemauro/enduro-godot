---
name: design-doc
description: Generates feature design documents for the Pacman Godot project. Use this skill when the user asks to create, write, or generate a design doc or feature spec.
---

# Design Doc Skill

When asked to create a design document, follow this procedure:

## Steps

1. Determine the feature name and gather enough context from the user's request.

2. Scaffold the file by running:
   ```bash
   bash .kiro/skills/design-doc/new-feature-doc.sh "<Feature Name>"
   ```
   This creates `docs/features/{sequence}-{feature}.md` with the next auto-incremented sequence number.

3. Fill in all sections of the generated file based on the feature being described.

## Template

```markdown
---
name: <Feature Name>
description: <One-sentence summary of the feature>
tags: [<tag1>, <tag2>, ...]
---

# <Feature Name>

## Overview

<What this feature is and why it exists.>

## Goals

- <Goal 1>
- <Goal 2>

## Non-Goals

- <What this feature explicitly does NOT cover>

## Design

<Detailed description of how the feature works: mechanics, data flow, scene structure, node hierarchy, signals, etc.>

## Implementation Notes

<GDScript patterns, relevant Godot APIs, edge cases, or constraints to keep in mind.>

## Open Questions

- <Any unresolved decisions or unknowns>
```

## Notes

- Tags should reflect the area of the game (e.g. `gameplay`, `ui`, `ai`, `physics`, `audio`, `rendering`).
- Keep the Overview and Goals sections concise; put detail in the Design section.
- If the user provides partial information, infer reasonable defaults and note assumptions in Open Questions.
