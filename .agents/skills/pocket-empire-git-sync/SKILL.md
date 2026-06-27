---
name: pocket-empire-git-sync
description: Manage Pocket Empire Git boundaries and sync strategy across the private Agent Skills repository, HoudiniTools art/PCG workspace, and Unity team repository. Use for private repo setup, remotes, branches, LFS, submodules, machine sync, ignored local paths, workspace links, and preventing private workflow leakage.
---

# Pocket Empire Git Sync

Use this skill for Git layout, sync, and privacy boundaries.

## Repository Roles

1. Private workflow repo: `F:\Art\Pocket Empire`
2. Houdini art/PCG workspace: `F:\Art\HoudiniTools`
3. Unity team repo: `F:\unity\2.5D_Scene`

Read `references/repo-boundaries.md` before changing repository layout.

## Rules

- Keep private Agent Skills in the private workflow repo or user-level skills directory.
- Do not commit private workflow files into the Unity team repo.
- Do not move or vendor HoudiniTools into the private workflow repo without explicit approval.
- Use `workspaces/` as ignored local links only.
- Use `local/*.local.toml` for machine-specific paths.
- For asset-heavy repositories, prefer Git LFS after confirming it is installed and accepted by the team.

## Sync Setup

- Initialize the private repo locally.
- Add a private remote only when the user provides or approves the URL.
- Push the private workflow repo separately from the Unity team repo.
- On a second machine, clone the private repo, update `local/paths.local.toml`, recreate workspace links, and restart Codex if skills are not visible.

