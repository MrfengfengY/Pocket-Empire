---
name: pocket-empire-router
description: Route Pocket Empire development tasks across the private workflow repository, Houdini art/PCG workspace, Unity 2.5D project, documentation/config tables, and Git isolation rules. Use when a request mentions Pocket Empire, HoudiniTools, 2.5D_Scene, Unity-Houdini exchange, PCG, HDA, local project paths, or deciding which project-specific skill to use.
---

# Pocket Empire Router

Use this skill to choose the correct Pocket Empire workflow skill and protect repository boundaries.

## Routing

1. Read `references/project-map.md` for the current project map.
2. Use `$pocket-empire-director` for idea discussion, feasibility checks, plan freezing, multi-agent orchestration, execution task packets, review gates, or progress reports.
3. Use `$pocket-empire-houdini-pcg` for Houdini, HDA, PCG, terrain, river, tile-region, exports, generated geometry, or art asset tasks.
4. Use `$pocket-empire-unity-scene` for Unity, C#, scenes, board/gameplay systems, URP, Editor tools, or importing Houdini output.
5. Use `$pocket-empire-git-sync` for repository layout, private-vs-team Git boundaries, branch strategy, LFS, remotes, submodules, or syncing between machines.

## Guardrails

- Do not place private Skills, `.codex`, `.agents`, or personal workflow files into the Unity team repository unless the user explicitly asks.
- Do not move `F:\Art\HoudiniTools`; use the private repo workspace link or local path.
- Before editing HoudiniTools or Unity, inspect Git status and preserve unrelated user changes.
- Treat `local/*.local.toml` as machine-local and ignored by Git.
