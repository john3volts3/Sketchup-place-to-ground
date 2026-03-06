# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project

SketchUp 2021 extension (Ruby 2.7) that places selected groups/components on the ground plane (Z=0) by translating them so the bottom of their bounding box touches Z=0.

## Architecture

Standard SketchUp extension structure for .rbz distribution:

- `src/place_to_ground.rb` — Extension loader/registrar. Registers the extension with SketchUp via `SketchupExtension` and `Sketchup.register_extension`. This file ends up in SketchUp's `Plugins/` folder alongside other installed extensions.
- `src/place_to_ground/main.rb` — Plugin logic inside `DM_PlaceToGround` module. Contains the placement algorithm and menu registration (`Extensions > Place to Ground`).

The .rbz file is a zip of the contents of `src/` (not the `src/` folder itself).

## Build

```bash
bash build.sh
```

Produces `dist/place_to_ground.rbz`. Install in SketchUp via `Window > Extension Manager > Install Extension`.

## Key conventions

- Module namespace: `DM_PlaceToGround`
- SketchUp API: use `model.start_operation` / `model.commit_operation` for undo support
- Use `file_loaded?` / `file_loaded` guards to prevent duplicate menu entries on reload
- Target: SketchUp 2021 (Ruby 2.7) — no features from Ruby 3+
