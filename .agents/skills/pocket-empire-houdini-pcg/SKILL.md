---
name: pocket-empire-houdini-pcg
description: Work with Pocket Empire HoudiniTools art and PCG workflows, including Houdini HDAs, HDA builder scripts, terrain/river/tile-region generation, validation scripts, exported Unity exchange files, and Houdini-to-Unity asset handoff. Use when editing or inspecting F:\Art\HoudiniTools or related Houdini PCG content.
---

# Pocket Empire Houdini PCG

Use this skill for HoudiniTools work.

## Start

1. Resolve the workspace path from `F:\Art\Pocket Empire\local\paths.local.toml`; fall back to `F:\Art\HoudiniTools`.
2. Read `references/houdini-repo-map.md`.
3. If the task touches Unity exchange data, also read `references/houdini-unity-contract.md`.
4. Run `scripts/inspect-houdini-workspace.ps1` when orientation is needed.

## Editing Rules

- Preserve existing HDA versions unless the user explicitly asks to overwrite one.
- Prefer creating a new versioned builder or HDA when behavior changes materially.
- Keep generated validation artifacts separate from source scripts.
- Do not modify `chi_sim.traineddata` or `eng.traineddata` unless the task is OCR-related.
- Treat the current `.git` directory as suspect unless `git status` succeeds.

## Validation

- Prefer existing validation scripts in `tools/validate_*.py` for HDA behavior checks.
- If Houdini or `hython` is unavailable, perform static checks and report that runtime validation was not run.
- When changing exchange contracts, verify the Unity skill's expectations before finalizing.

