# Repository Boundaries

## Private Workflow Repository

- Path: `F:\Art\Pocket Empire`
- Contents: `.agents/skills`, private workflow guidance, path templates, machine-local config templates.
- Visibility: private only.
- Recommended remote: a private GitHub/GitLab repository, separate from the Unity team repository.

## Unity Team Repository

- Path: `F:\unity\2.5D_Scene`
- Remote: `https://github.com/MrfengfengY/2.5D_Scene.git`
- Contents to share: Unity source, assets, packages, project settings, project tools, and valid `.meta` files.
- Contents to avoid: `.agents`, `.codex`, private `AGENTS.override.md`, user-level configs, secrets, and private workflow notes.

## HoudiniTools Workspace

- Path: `F:\Art\HoudiniTools`
- Role: art asset and PCG workspace.
- Setup note: `.git` existed but was not valid during setup. Ask before initializing, repairing, or migrating its Git history.
- If this becomes a real shared asset repository, configure Git LFS for binary assets such as `.hip`, `.hda`, `.fbx`, textures, and caches.

## Local Links

- `F:\Art\Pocket Empire\workspaces\HoudiniTools` may point to `F:\Art\HoudiniTools`.
- `F:\Art\Pocket Empire\workspaces\UnityScene` may point to `F:\unity\2.5D_Scene`.
- `workspaces/` is ignored by Git and should be recreated per machine.

