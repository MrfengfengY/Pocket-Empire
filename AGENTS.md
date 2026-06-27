# Pocket Empire Private Agent Workflow

## Scope

- Treat this repository as the private Codex and Agent Skills workspace for Pocket Empire.
- Keep private workflow files here or in the user-level skills directory; do not copy them into team repositories.
- Use `.agents/skills` for reusable workflow skills.
- Use `local/*.local.toml` for machine-specific paths and secrets; those files are ignored by Git.

## Project Boundaries

- `F:\Art\HoudiniTools` is the Houdini art, HDA, and PCG workspace.
- `F:\unity\2.5D_Scene` is the Unity team project.
- Do not add `.agents`, `.codex`, private `AGENTS.override.md`, or personal workflow files to the Unity project unless the user explicitly asks.
- Before editing either project, inspect `git status --short --branch` and preserve unrelated user changes.

## Working Rules

- Prefer project-specific skills: `$pocket-empire-router`, `$pocket-empire-houdini-pcg`, `$pocket-empire-unity-scene`, and `$pocket-empire-git-sync`.
- Keep Houdini, Unity, and private workflow Git histories separate unless the user explicitly requests a migration.
- Use workspace junctions under `workspaces/` only as local convenience entry points; they are ignored by Git.

