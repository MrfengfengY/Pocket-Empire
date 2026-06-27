---
name: pocket-empire-unity-scene
description: Work with the Pocket Empire Unity project at F:\unity\2.5D_Scene, including Unity 2022.3.14f1c1, URP 14, C# gameplay systems, board/run/state/UI code, Editor tools, scenes, ProjectSettings, and imports from HoudiniTools. Use when editing, inspecting, validating, or explaining the Unity project.
---

# Pocket Empire Unity Scene

Use this skill for the Unity project.

## Start

1. Resolve the project path from `F:\Art\Pocket Empire\local\paths.local.toml`; fall back to `F:\unity\2.5D_Scene`.
2. Read `references/unity-project-map.md`.
3. If the task touches Houdini data or procedural tiles, also read `references/houdini-unity-contract.md`.
4. Run `scripts/inspect-unity-workspace.ps1` when orientation is needed.

## Editing Rules

- Preserve `.meta` files for every Unity asset.
- Do not edit `Library`, `Temp`, `Obj`, `Logs`, or `UserSettings`.
- Treat `ProjectSettings` and package changes as high-impact; ask or explain before changing them.
- Inspect `git status --short --branch` before editing because the team repo may contain user changes.
- Do not add private Agent Skills, `.agents`, `.codex`, or personal workflow files to this team repository.

## Validation

- Prefer `Tools/compile_check.ps1` for a fast C# compile-oriented check when available.
- Use Unity batchmode tests only when the user asks or when the task requires runtime validation.
- If Unity is not available from the shell, report that editor validation was not run.

